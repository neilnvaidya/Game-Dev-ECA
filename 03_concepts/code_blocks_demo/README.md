# Code Blocks Demo (teacher only)

A projector demo for the robot lessons. It draws a small robot program as
coloured boxes: every `func` is a box, every `if` is a box *inside* it, so the
indent you see IS the box. Step through it and an arrow shows which line runs
next; the "What happens" panel explains each step in plain words.
No real code runs - the six examples are hard-coded in `code_blocks.gd`.

## Keys
- SPACE or Right: next step        - Left: back one step
- R: restart this example          - B: colours on/off (plain code vs blocks)
- 1-6: choose an example

## Suggested order
- Teaching functions: 1 (top to bottom) -> 2 (make a function, use it twice)
- Teaching if: 3 (answer yes) -> 4 (answer no, line goes grey) -> 6 (indent mistake)
- If inside a function: 5 (same function, a different answer each call)

Tip: on 2 and 5, the faint "↳" outline in run() marks where the robot comes back to.
