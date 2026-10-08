# The Robot — Functions Card

Name: ______________________

Open **functions/level_01/level_01.tscn**. **Look at the level.** Plan the route.
Click the script icon next to **Robot**. Write inside `run()`. Press **F6**.

```gdscript
func run():
	forward()
	forward()
	forward()
```

In the game: **SPACE** run again · **R** reset · **+ / −** speed · **ESC** menu

---

## The robot's functions

Your file starts with `extends Robot`. Hold **Cmd** (Windows: **Ctrl**) and click **Robot**
to see where these functions are written.

| Function | What it does |
|---|---|
| `forward()` | move one cell |
| `forward(3)` | move three cells |
| `turn_left()` | turn left |
| `turn_right()` | turn right |
| `paint()` | paint the cell it is on |
| `pick_up()` | pick up a coin |
| `say("hi")` | speech bubble |
| `is_wall_ahead()` | gives back **true** or **false** |
| `coins_collected()` | gives back **a number** |

---

## Your own function

```gdscript
func run():
	spin()
	forward()
	spin()


func spin():
	turn_left()
	turn_left()
	turn_left()
	turn_left()
```

`func spin():` makes a new function. `spin()` uses it.

## An if

```gdscript
	if is_wall_ahead():
		turn_left()
```

The robot only turns if there is a wall.

---

## The levels

Fewest lines wins. The bar at the bottom counts them.

- [ ] **1 · Sequence** — reach the star.
- [ ] **2 · Turning** — reach the star. You need to turn.
- [ ] **3 · Your own function** — three steps up. Finish `step_up()`, then use it three times.
- [ ] **4 · Painting** — paint a letter L with `paint()`, then reach the star. Put the L in its own function.
- [ ] **5 · Arguments** — `forward(5)` is one line.
- [ ] **6 · If** — sometimes there is a wall, sometimes not. Press SPACE a few times. Use an `if`.
- [ ] **7 · Parameters** — three zigzags: 2 wide, 4 wide, 3 wide. Finish `zig(width)`.
- [ ] **8 · Return values** — pick up all four coins, then `say(coins_collected())`.
- [ ] **9 · For loops** — coins all round a square. `for i in range(4):`
- [ ] **10 · While loops** — you don't know how far the star is. `while not is_wall_ahead():`
- [ ] **11 ★ Spiral** — write `leg(length)`.
- [ ] **12 ★ Your initial** — paint your initial, then reach the star.
- [ ] **13 ★ Comb** — write `tooth()`, use it five times.

---

## If it breaks

| The bar or the red text says | Do this |
|---|---|
| `Crashed into a wall after N steps.` | Look at the robot's nose. Count the cells again |
| `Nonexistent function 'foward'` | Check the spelling |
| `Too few arguments for "zig()"` | `zig()` needs a number: `zig(4)` |
| `Expected ":"` | `func` and `if` lines end with `:` |
| `Write your program inside run(), then press SPACE.` | Delete `pass` and write your code |
| `Only write run() and your own functions in this file.` | Delete `_process` or `_ready` |
