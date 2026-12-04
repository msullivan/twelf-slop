# Splitting the final cell of a tape view

Load `computability/cook-levin-emit-tape-last.elf` after
`computability/cook-levin-emit-tape-schedule.elf`.

`ce-tape-view-last-build` takes a witnessed positive number of
three-column cells, a consecutively indexed tape view, and its exclusive
end. It produces `ce-tape-last-result/by` with the shorter rectangular
view at the same base, its exclusive end, the three consecutive
rightmost variables, and `ce-tape-view-snoc` showing exactly how they
extend the prefix. The marker is at the prefix end, three columns
before the original endpoint.

`ce-tape-view-last` provides the same information as separate outputs
when the full width and endpoint are already indexed as three
successors.
