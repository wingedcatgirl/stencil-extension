### Stencil Extension
Adds an 'empty' attribute (aliases 'hollow' and 'stencil') to Joker Stencil, and excludes Jokers with that attribute from its calculation instead of only exactly Joker Stencil itself. This is so that if you make another Joker with that gimmick, you can have them operate smoothly together.

`STENCILX.stencil_count(area) -> integer`: Utility function to count empty Joker slots Stencil-style. Provide an area to count that area in particular, otherwise defaults to G.jokers.