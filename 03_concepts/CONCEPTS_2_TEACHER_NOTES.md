# GDScript Concepts 2 — Teacher Notes

**Game Dev ECA · Godot 4.7 · Primary 5–6 · after Concepts 1**

Return values and loops, with the same robot as Concepts 1. One Godot project,
`concepts_2`. Same rules as before: write inside `run()`, press **F6**, watch the replay,
fewest lines wins. Everything they learned in Concepts 1 still works here.

---

## What's in this folder

| File | What it is |
|---|---|
| `concepts_2_teacher/` | Complete, with the solutions in `functions/solutions/`. Yours. |
| `concepts_2_student/` + `.zip` | Same project. Levels empty, no solutions. Copy to the lab machines. |
| `RETURN_AND_LOOPS_CARD` | **Print one per student.** The robot's functions, the four new ideas, the 17 levels. |

Open it: Godot → Import → the folder. F5 gives the menu; the robot button opens the level
chooser. Or open `functions/level_XX/level_XX.tscn` and press **F6**.

---

## What is new compared with Concepts 1

- **Three robot functions that give back an answer:** `coins_collected()`,
  `steps_taken()` (numbers) and `say()` to show them.
- **They write functions that `return`.** If a function forgets `return` and the robot is
  handed nothing, the bar goes red: *"forward() was given nothing. Did your function
  return?"* Say: *"`print` shows you. `return` hands it back. The robot needs it handed back."*
- **Loops.** A runaway `while` is caught: after 1000 moves the bar goes amber —
  *"Your program never stopped. Check your loop's condition."*

`functions/robot.gd` shows every function the robot has. Open it on the projector:
`coins_collected()` is just `return model.coins_collected()` — *"that's all a return is."*

---

## The levels

Every idea has **one new level and two practice levels** with almost the same code. Teach
at the new level, then let them do the practice levels alone.

| Levels | Idea | Starts with | Watch for / say | Answer shape |
|---|---|---|---|---|
| 1–3 | Return values | 1: `forward()`, `pick_up()`, `say(coins_collected())`. 2–3: `pass` | `coins_collected()` **is** a number. 2 uses `steps_taken()` | `pick_up()` per coin, then `say(coins_collected())` |
| 4–6 | Your own return | 4: `double(n)` with `pass` — run it first and read the red bar. 5–6: `pass` | 5 can be cheated with `forward(5)` — the point is `add(2, 3)`. 6 has two maps: `is_clear()` returns `not is_wall_ahead()` | `func double(n): return n * 2` |
| 7–9 | For loops | 7: `for i in range(8):` with `forward()` inside | *"The lines inside run 8 times."* 8 puts `step_up()` in the loop; 9 is the coin square with `side()` | `for i in range(n):` … |
| 10–12 | Lists | 10: `for width in [2, 4, 3]:` with `pass` | Same maps as the Concepts 1 parameter levels. *"Last time: `zig(2)`, `zig(4)`, `zig(3)`. Now one loop."* | `for width in [2, 4, 3]: zig(width)` |
| 13–15 | While loops | 13: `while not is_wall_ahead():` with `pass` | three maps each, random on SPACE — a counted loop only works sometimes. 14 needs two loops and a turn | `while not is_wall_ahead(): forward()` |
| 16–17 | ★ Bonus | `pass` | Spiral and Comb from Concepts 1, now with loops. Compare line counts with last time | Spiral 7 lines · Comb 12 |

All 17 answers are in `solutions/level_XX.gd`. `robot_selftest.gd` checks every one on
every map:

```
godot --headless --path concepts_2_teacher --script res://functions/robot_selftest.gd
```

---

## What breaks

| What they see | What happened | Fix |
|---|---|---|
| `forward() was given nothing. Did your function return?` | Their function has no `return`, or `print` instead of `return` | Add `return` |
| `say() was given nothing...` | Same, inside `say(...)` | Add `return` |
| `Your program never stopped.` | `while` condition never becomes false, or nothing moves inside the loop | The loop must move the robot and ask the robot |
| Loop body runs once | Lines not indented under `for` | Tab |
| `Expected ":"` | `for`, `while`, `func`, `if` lines end with `:` | Add `:` |
| A While level works, then doesn't | Hard-coded distance | Use `while not is_wall_ahead():` |

---

## Editor checklist (what headless testing cannot see)

- [ ] Menu: one button; it opens the level chooser; ESC returns
- [ ] Level 4 student file: the red "given nothing" message fits in the bar
- [ ] Levels 13–15 change map on SPACE
- [ ] A runaway `while true: pass` hangs Godot (it never asks the robot) — Escape out; worth knowing before class
