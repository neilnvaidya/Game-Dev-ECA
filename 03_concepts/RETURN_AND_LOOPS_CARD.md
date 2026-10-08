# The Robot 2 — Return Values and Loops Card

Name: ______________________

Open **GDScript Concepts 2**, then **functions/level_01/level_01.tscn**. **Look at the level.**
Click the script icon next to **Robot**. Write inside `run()`. Press **F6**.

In the game: **SPACE** run again · **R** reset · **+ / −** speed · **ESC** menu

---

## The robot's functions

New since Concepts 1: `say()`, and two functions that **give back** a number.

| Function | What it does |
|---|---|
| `forward()` `forward(3)` | move |
| `turn_left()` `turn_right()` | turn |
| `pick_up()` | pick up a coin |
| `is_wall_ahead()` | gives back **true** or **false** |
| `say("hi")` | speech bubble |
| `coins_collected()` | gives back **a number** |
| `steps_taken()` | gives back **a number** |

---

## Giving back an answer

```gdscript
func run():
	forward(triple(2))


func triple(n):
	return n * 3
```

`return` gives an answer back. `triple(2)` **is** 6, so the robot moves 6.

## A for loop

```gdscript
	for i in range(4):
		turn_left()
```

The lines inside run 4 times.

## A list

```gdscript
	for steps in [1, 2, 3]:
		forward(steps)
```

The lines inside run once for each number in the list.

## A while loop

```gdscript
	while not is_wall_ahead():
		forward()
```

The lines inside keep running until there is a wall.

---

## The levels

Each idea has one new level, then two practice levels. Tick each one you finish.
Fewest lines wins — the bar at the bottom counts them.

| Levels | Idea | What's new |
|---|---|---|
| ☐ 1  ☐ 2  ☐ 3 | Return values | `say(coins_collected())` |
| ☐ 4  ☐ 5  ☐ 6 | Your own return | `return n * 2` |
| ☐ 7  ☐ 8  ☐ 9 | For loops | `for i in range(8):` |
| ☐ 10  ☐ 11  ☐ 12 | Lists | `for width in [2, 4, 3]:` |
| ☐ 13  ☐ 14  ☐ 15 | While loops | `while not is_wall_ahead():` |
| ☐ 16  ☐ 17 | ★ Bonus | Spiral and Comb from Concepts 1 — now with loops |

---

## If it breaks

| The bar or the red text says | Do this |
|---|---|
| `forward() was given nothing. Did your function return?` | Your function needs a `return` line |
| `Crashed into a wall after N steps.` | Look at the robot's nose. Count again |
| `Your program never stopped. Check your loop's condition.` | Your `while` never sees a wall |
| `Nonexistent function 'foward'` | Check the spelling |
| `Expected ":"` | `func`, `if`, `for` and `while` lines end with `:` |
| `Write your code in run(), then press SPACE.` | Delete `pass` and write your code |
