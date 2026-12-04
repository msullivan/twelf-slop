structure Gelf =
struct
  exception Error of string

  fun fail location message = raise Error (location ^ ": " ^ message)

  fun fields line = String.tokens Char.isSpace line
  fun starts prefix line = String.isPrefix prefix line

  fun read path =
    let
      val input = TextIO.openIn path
      val contents = TextIO.inputAll input
        handle ex => (TextIO.closeIn input; raise ex)
    in
      TextIO.closeIn input;
      String.fields (fn c => c = #"\n") contents
    end

  fun numbered lines = ListPair.zip (List.tabulate (length lines, fn i => i + 1), lines)
  fun at path line = path ^ ":" ^ Int.toString line

  fun lower c = c >= #"a" andalso c <= #"z"

  fun identifier extra value =
    case String.explode value of
        first :: rest =>
          lower first andalso
          List.all (fn c => lower c orelse Char.isDigit c orelse
                            c = #"-" orelse extra c) rest
      | [] => false

  val parameterName = identifier (fn _ => false)
  val constantName = identifier (fn c => c = #"/" orelse c = #"'")

  fun lookup (name : string) bindings =
    case List.find (fn (key, _) => key = name) bindings of
        SOME (_, value) => SOME value
      | NONE => NONE

  fun template path =
    let
      val lines = numbered (read path)
      fun header [] parameters = rev parameters
        | header ((lineNo, line) :: rest) parameters =
            case fields line of
                "%%" :: "param" :: key :: ":" :: lfType =>
                  if not (parameterName key) orelse null lfType then
                    fail (at path lineNo) "expected %% param name : LF-type"
                  else if List.exists (fn existing => existing = key) parameters then
                    fail (at path lineNo) ("duplicate parameter " ^ key)
                  else
                    header rest (key :: parameters)
              | "%%" :: "param" :: _ =>
                  fail (at path lineNo) "expected %% param name : LF-type"
              | "%%" :: "requires" :: key :: ":" :: requirement =>
                  if null requirement orelse not (List.exists (fn p => p = key) parameters)
                  then fail (at path lineNo) "expected %% requires declared-name : requirement"
                  else header rest parameters
              | "%%" :: "requires" :: _ =>
                  fail (at path lineNo) "expected %% requires declared-name : requirement"
              | _ =>
                  if starts "%%" line orelse null (fields line) then
                    header rest parameters
                  else
                    rev parameters
      val parameters = header lines []
    in
      if null parameters then fail path "expected a header with %% param declarations"
      else (parameters, lines)
    end

  fun substitute location bindings line =
    let
      val size = String.size line
      fun closing i =
        if i = size then fail location "unclosed placeholder"
        else if String.sub (line, i) = #"}" then i
        else closing (i + 1)
      fun loop start i pieces =
        if i + 1 >= size then
          String.concat (rev (String.extract (line, start, NONE) :: pieces))
        else if String.sub (line, i) = #"$" andalso String.sub (line, i + 1) = #"{" then
          let
            val stop = closing (i + 2)
            val key = String.substring (line, i + 2, stop - i - 2)
            val replacement =
              case lookup key bindings of
                  SOME value => value
                | NONE => fail location ("unknown placeholder " ^ key)
            val prefix = String.substring (line, start, i - start)
          in
            loop (stop + 1) (stop + 1) (replacement :: prefix :: pieces)
          end
        else
          loop start (i + 1) pieces
    in
      loop 0 0 []
    end

  fun instantiate source lineNo path arguments =
    let
      val location = at source lineNo
      val templatePath = OS.Path.mkAbsolute {path = path, relativeTo =
        OS.Path.mkAbsolute {path = OS.Path.dir source, relativeTo = OS.FileSys.getDir ()}}
      val (parameters, body) = template templatePath
      fun bind (argument, bindings) =
        case String.fields (fn c => c = #"=") argument of
            [key, value] =>
              if not (List.exists (fn parameter => parameter = key) parameters) then
                fail location ("unknown parameter " ^ key)
              else if Option.isSome (lookup key bindings) then
                fail location ("duplicate argument " ^ key)
              else if not (constantName value) then
                fail location ("expected an LF constant name for " ^ key)
              else
                (key, value) :: bindings
          | _ => fail location ("expected name=constant, got " ^ argument)
      val bindings = List.foldl bind [] arguments
      val () = List.app (fn key =>
        if Option.isSome (lookup key bindings) then ()
        else fail location ("missing argument " ^ key)) parameters
    in
      ("%% Instance of " ^ path) ::
      map (fn (n, line) => substitute (at templatePath n) bindings line) body
    end

  fun commentDepth line initial =
    let
      val size = String.size line
      fun matches i c = i < size andalso String.sub (line, i) = c
      fun scan i depth quoted =
        if i >= size then depth
        else if depth > 0 then
          if matches i #"%" andalso matches (i + 1) #"{" then scan (i + 2) (depth + 1) false
          else if matches i #"}" andalso matches (i + 1) #"%" then scan (i + 2) (depth - 1) false
          else scan (i + 1) depth false
        else if matches i #"\"" then scan (i + 1) depth (not quoted)
        else if not quoted andalso matches i #"%" then
          if matches (i + 1) #"{" then scan (i + 2) 1 false
          else if matches (i + 1) #"%" orelse
            (i + 1 < size andalso Char.isSpace (String.sub (line, i + 1))) then depth
          else scan (i + 1) depth false
        else scan (i + 1) depth quoted
    in
      scan 0 initial false
    end

  fun render source =
    let
      fun collect lineNo tokens remaining previous =
        case rev tokens of
            "\\" :: current =>
              (case remaining of
                   [] => fail (at source lineNo) "unfinished invocation continuation"
                 | (_, next) :: rest =>
                     if null (fields next) then
                       fail (at source lineNo) "expected invocation arguments after backslash"
                     else collect lineNo (fields next) rest (current @ previous))
          | current => (rev (current @ previous), remaining)

      fun expand lineNo tokens =
        case tokens of
            path :: args =>
              (case rev args of
                   "." :: bindings =>
                     if OS.Path.ext path = SOME "gelf" then
                       instantiate source lineNo path (rev bindings)
                     else fail (at source lineNo) "expected a .gelf template"
                 | _ => fail (at source lineNo) "expected a final standalone dot")
          | [] => fail (at source lineNo) "missing template path"

      fun renderLines [] _ chunks = String.concatWith "\n" (List.concat (rev chunks))
        | renderLines ((lineNo, line) :: rest) depth chunks =
            case (depth, fields line) of
                (0, "%gelf" :: args) =>
                  let
                    val (tokens, remaining) = collect lineNo args rest []
                  in
                    renderLines remaining depth (expand lineNo tokens :: chunks)
                  end
              | _ => renderLines rest (commentDepth line depth) ([line] :: chunks)
    in
      renderLines (numbered (read source)) 0 []
    end

  fun main (_, [source]) =
        ((TextIO.output (TextIO.stdOut, render source);
         OS.Process.success)
        handle Error message =>
                 (TextIO.output (TextIO.stdErr, message ^ "\n"); OS.Process.failure)
             | IO.Io {name, function, cause} =>
                 (TextIO.output (TextIO.stdErr,
                    name ^ ": " ^ function ^ ": " ^ General.exnMessage cause ^ "\n");
                  OS.Process.failure))
    | main (program, _) =
        (TextIO.output (TextIO.stdErr, "usage: " ^ program ^ " INPUT.elf.in\n");
         OS.Process.failure)
end
