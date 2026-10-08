# The Robot — Functions Card

Name: ______________________

Open **functions/level_01/level_01.tscn** (level 2 is **level_02**, and so on). **Look at the level.** Plan the route.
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
| `steps_taken()` | gives back **a number** |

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

Each idea has one new level, then two practice levels. Tick each one you finish.
Fewest lines wins — the bar at the bottom counts them.

| Levels | Idea | What's new |
|---|---|---|
| ☐ 1  ☐ 2  ☐ 3 | Sequence | `forward()` |
| ☐ 4  ☐ 5  ☐ 6 | Turning | `turn_left()` `turn_right()` |
| ☐ 7  ☐ 8  ☐ 9 | Your own function | `func step_up():` |
| ☐ 10  ☐ 11  ☐ 12 | Painting | `paint()` inside your function |
| ☐ 13  ☐ 14  ☐ 15 | Arguments | `forward(5)` |
| ☐ 16  ☐ 17  ☐ 18 | If | `if is_wall_ahead():` — press SPACE a few times |
| ☐ 19  ☐ 20  ☐ 21 | Parameters | `func zig(width):` |
| ☐ 22  ☐ 23  ☐ 24 | Return values | `say(coins_collected())` |
| ☐ 25  ☐ 26  ☐ 27 | For loops | `for i in range(8):` |
| ☐ 28  ☐ 29  ☐ 30 | While loops | `while not is_wall_ahead():` |
| ☐ 31  ☐ 32  ☐ 33 | ★ Bonus | Spiral · Your initial · Comb |

---

## If it breaks

| The bar or the red text says | Do this |
|---|---|
| `Crashed into a wall after N steps.` | Look at the robot's nose. Count the cells again |
| `Nonexistent function 'foward'` | Check the spelling |
| `Too few arguments for "zig()"` | `zig()` needs a number: `zig(4)` |
| `Expected ":"` | `func` and `if` lines end with `:` |
| `Write your code in run(), then press SPACE.` | Delete `pass` and write your code |
| `Only write run() and your own functions in this file.` | Delete `_process` or `_ready` |
