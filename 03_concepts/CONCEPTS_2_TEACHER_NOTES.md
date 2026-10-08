# GDScript Concepts 2 — Teacher Notes

**Game Dev ECA · Godot 4.7 · Primary 5–6 · after Concepts 1**

Return values and loops. One Godot project, `concepts_2`. It assumes the robot levels from
**Concepts 1**.

Every segment runs the same way: **I do** (you, on the projector, they watch), **we do**
(you type a line, they type the same line, everyone presses F5), **you do** (three tasks on
the card, five minutes, you circulate). Say which part you are in.

| Scene | Idea | Minutes | Students follow on their machines? |
|---|---|---|---|
| Return Values | a function hands an answer back | 15 | yes — make the table go green |
| Loops & Arrays | a loop repeats, an array is a list | 20 | no, then yes for the last five minutes |

---

## What's in this folder

| File | What it is |
|---|---|
| `concepts_2_teacher/` | Complete. Yours. |
| `concepts_2_student/` + `.zip` | Same project, `my_functions.gd` reduced to stubs. Copy to the lab machines. |
| `RETURN_VALUES_CARD` | **Print one per student.** The six functions and their tests. |

Open it: Godot → Import → the folder. F5 gives the menu. Each scene also runs on its own
with F6 while it is open. **ESC** returns to the menu from any scene. Every key in these
notes works with or without Shift, so `+` and `=` are the same key.

---

## 1. Return Values  *(15 minutes)*

`return_values/`. Students edit `my_functions.gd` and press SPACE (or the button). The
table shows function call · expected · returned · result, and a diagram runs each row
through *arguments in → the function works → the return value comes out*.

The student copy ships every function as a stub, no comments, no types:

```gdscript
func double(x):
	pass
```

Every row starts red: *"returned nothing - did you print instead of return?"*. Fix one
together, `return x * 2`, SPACE, three rows go green. They do the rest. What each
function must give back is in the table on screen and on the card.

### Bonus rows

The last five rows are marked ★ and stay grey ("bonus - optional") until the function
returns something: `is_even(n)` (hint on the card: `n % 2`) and `sign_of(n)`
returning `"+"`, `"-"` or `"0"`. The summary counts them separately: *13 of 13 passed ·
bonus 0 of 5* is a finished session. Both are stubs at the bottom of the student file,
like the others. `sign_of` is the first function they
write with `if / elif` and *three* returns — worth a look over the shoulder.

### The mistakes the table is built to catch

| Student writes | Table says | Say |
|---|---|---|
| `print(x * 2)` | `returned nothing - did you print instead of return?` | *"`print` shows it to you. `return` hands it back to whoever asked. Only one of those is an answer."* |
| `return str(a + b)` | `wrong type: a String, not int` | *"`"5"` is text. The test wanted the number 5."* |
| `return n > 50` for `is_big` | `wrong` with the value | the card: bigger than 100 |
| forgets `random_spot` | `not defined` in grey | |
| `return Vector2(2000, 300)` | `off the screen (x 40-980, y 120-480)` | |
| `return Vector2(100, 200)` | `the same spot every time - not random` | |

`random_spot` is checked twenty times. Point out it is the exact line from Whack-a-Mole.

---

## 2. Loops & Arrays  *(20 minutes)*

`loops/loops_and_arrays.gd`. Three member variables at the top:

```gdscript
var how_many = 5
var names = ["Amy", "Ben", "Cho"]
var gap = 60
```

A row of numbered boxes from `for i in range(how_many)`, and the list of names from
`for name in names`, shown as `names[0] = "Amy"` so the index is next to the value.

### Running order

1. Run it. Read the loop header on screen: *"for each number in 0 up to how_many, draw a
   box. `i` is the number. Boxes are numbered from 0."*
2. Keys, predict-then-press as in Assignment & Scope:

| Key | Statement | Point |
|---|---|---|
| `1` | `names.append("Dan")` | add to the end |
| `2` | `names.pop_back()` | take from the end |
| `3` | `print(names.size())` | how many |
| `4` | `print(names[0])` | the first one is number 0 |
| `5` | `print(names[99])` | **the error.** In the editor's debugger: `Out of bounds get index '99' (on base: 'Array')`. *"There is no number 99. The list has three things, numbered 0, 1, 2. Read it: out of bounds, index 99, on an Array."* The scene keeps running. |
| `6` | `how_many += 1` | the loop draws one more; hold it down and watch them wrap |

3. Last five minutes on their machines: change the three values, add a fourth name, set
   `how_many` to 40.

This is enough to *read* every loop in the cookbook and in Space Invaders, which is the
next thing they build. Space Invaders is where they *write* them.

### Stretch (on their machines, below the "don't change" line)

1. **Index and value together.** In `_ready`, `for i in range(names.size()): print(i, " ", names[i])`.
   Two ways to loop over the same list; the second one knows *where* it is.
2. **A grid.** Two loops, one inside the other — Space Invaders' first step, ten minutes early:

```gdscript
	for row in range(3):
		for col in range(how_many):
			var box = ColorRect.new()
			box.size = Vector2(40, 40)
			box.position = Vector2(col * gap, 200 + row * 50)
			add_child(box)
```

   *"How many boxes? Three rows of `how_many`. The inside loop runs all the way through
   for every single turn of the outside one."*
3. **Backwards.** `for i in range(how_many - 1, -1, -1)` — start, stop, step. Print `i`.
4. **The sum.** `var total = 0`, then `for n in [3, 8, 4]: total += n`, then `print(total)`.
   The accumulator pattern; every score in every game is this.

---

---

## Editor checklist (what headless testing cannot see)

- [ ] Menu: two buttons, each opens its scene; ESC returns from every scene
- [ ] Each scene also runs alone with F6
- [ ] Return Values: green with the teacher file, all red with the student stub, `not defined` when a function is deleted
- [ ] Loops & Arrays: colours of the boxes distinct; wrapping when `how_many` is large
- [ ] Every scene at projector size: nothing important under 16 px
