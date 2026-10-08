# The Robot — Functions Card

Name: ______________________

Open `functions/level_XX/level_XX.tscn`. **Look at the level.** Plan the route. Click the
script icon next to **Robot**. Write inside `run()`. Press **F6**.

```gdscript
func run():
	forward()
	forward()
	forward()
```

In the game: **SPACE** run again · **R** reset · **+ / -** speed · **ESC** menu

---

## The robot's functions

Your file starts with `extends Robot`. That means your robot can use every function in
`functions/robot.gd`. Open it and look — they are ordinary functions, written the same way
you will write your own. Hold **Ctrl** (Mac: **Cmd**) and click `Robot` to jump there.

Some **do** something. Some **give back** an answer — those have `return` in them.

| Function | You give it | It gives back | What it does |
|---|---|---|---|
| `forward()` | nothing, or a number: `forward(3)` | nothing | move one cell (or that many) the way it is facing |
| `turn_left()` | — | nothing | turn 90° left |
| `turn_right()` | — | nothing | turn 90° right |
| `paint()` | — | nothing | paint the cell it is on |
| `pick_up()` | — | nothing | pick up the coin it is standing on |
| `say(words)` | text in quotes, or a number | nothing | speech bubble: `say("hi")`, `say(4)` |
| `is_wall_ahead()` | — | **true / false** | is there a wall in front? |
| `is_on_coin()` | — | **true / false** | is it standing on a coin? |
| `is_on_star()` | — | **true / false** | is it standing on the star? |
| `coins_collected()` | — | **a number** | how many coins so far |
| `steps_taken()` | — | **a number** | how many cells it has moved |

**Crash into a wall and the program stops.** The bar goes red and tells you after how many
steps. Fix it, F6 again.

---

## Making your own function

```gdscript
func run():
	step_up()
	step_up()
	step_up()


func step_up():
	turn_left()
	forward()
	turn_right()
	forward()
```

`func step_up():` **defines** it — a new word the robot understands. Writing `step_up()`
**calls** it. Define once, call as many times as you like.

A function can take a value:

```gdscript
func zig(width):
	forward(width)
	turn_right()
	forward()
	turn_left()
```

`width` is the **parameter**. `zig(4)` — the 4 is the **argument**.

---

## The levels

The bar counts your **lines**. Fewest lines wins. Legend: `#` wall · `.` floor · `S` start (facing →) · `*` star · `o` coin · `@` start and star

**1 · Sequence** — reach the star. `forward()`, three times.
```
#S..*......#
```

**2 · Turning** — reach the star. Three east, turn, two south.

**3 · Defining a function** — three identical steps, up and right. `step_up()` is
started for you. Finish it, then call it three times.
```
###.*#######
##..########
#..#########
#S##########
```

**4 · Painting** — paint a letter (an L, or your initial) with `paint()`, then walk to the
star in the far corner. Put the painting in its own function.

**5 · Arguments** — a corridor five east, then two south. `forward(5)` is one line.
```
#S.....#####
######.#####
######*#####
```

**6 · Parameters** — three zigzags: 2 wide, 4 wide, 3 wide. `zig(width)` is started
for you. Finish it, then call it three times.
```
#S..########
###.....####
#######....#
##########*#
```

**7 · Return values** — four coins in a row, star at the end. Pick them all up, then
`say(coins_collected())`.
```
#Soooo*#####
```

**8 · Return values in a condition** — the map changes every time you run it. Sometimes
the star is straight ahead; sometimes there is a wall and the star is up. The only program
that always works **asks**: `if is_wall_ahead():`

**9 · For loops** — coins all the way round a square, four steps a side. Write `side()`,
then `for i in range(4): side()`.

**10 · While loops** — the corridor is 4, 7 or 10 long. `while not is_wall_ahead():`
*(next term)*

---

## ★ Bonus levels — only if you are ahead

**11 ★ Spiral** — legs of 9, 3, 8 and 2, then 6 to the star. Write `leg(length)`. Teacher: 7 lines.
```
#S.........#
##......*#.#
##.#######.#
##.........#
```

**12 ★ Your initial** — paint your initial (at least 8 cells), then get to the star. There
is a wall in the way. Put the letter in its own function, named after it.
```
#S....#....#
#.....#....#
#..........#
#.....#...*#
```

**13 ★ Comb** — five teeth, two cells apart, a coin at the tip of each. Write `tooth()`
and call it five times. Teacher: 12 lines. Five calls, or one loop?
```
##o#o#o#o#o#
##.#.#.#.#.#
##.#.#.#.#.#
S.........*#
```

## Golf rules

- A line is a line with code on it. The bar counts them for you.
- Beat the teacher's count on any level and it goes on the board with your name.
- A function you define counts. A function you *call twice* is how you win.

---

## If it breaks

| The bar or the red text says | Do this |
|---|---|
| `Crashed into a wall after N steps.` | Look at the robot's nose. Count the cells again |
| `Nonexistent function 'foward'` | Spelling — the message quotes what you typed |
| `Too few arguments for "zig()"` | `zig()` needs a number: `zig(4)` |
| `Only write run() and your own functions in this file.` | Delete `_process` or `_ready` |
| `Write your program inside run(), then press SPACE.` | `run()` still says `pass` |

My best line counts:  L1 ___  L2 ___  L3 ___  L4 ___  L5 ___  L6 ___  L7 ___  L8 ___  L9 ___
