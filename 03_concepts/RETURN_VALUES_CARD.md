# Return Values — Card

Name: ______________________

Open `return_values/return_values.tscn` and press **F6**. Every row is red. Open
`my_functions.gd` (click **MyFunctions**, then the scroll icon). Make every row green.

**Run the tests:** press **SPACE**, or click the button. No need to restart.

---

## `print` is not `return`

```gdscript
func double(x: int):
	print(x * 2)      # shows it to YOU. The game gets nothing.
```

```gdscript
func double(x: int):
	return x * 2      # hands it BACK. Now double(4) IS 8.
```

The table says *"returned nothing - did you print instead of return?"* when you do the
first one.

---

## The six functions and their tests

| Function | Called with | Must give back |
|---|---|---|
| `double(x)` | `4` · `0` · `-3` | `8` · `0` · `-6` |
| `add(a, b)` | `2, 3` · `10, -4` | `5` · `6` |
| `is_big(n)` | `150` · `100` · `3` | `true` · `false` · `false` |
| `greet(name)` | `"Amy"` | `"Hello, Amy!"` |
| `bigger(a, b)` | `3, 9` · `12, 5` · `7, 7` | `9` · `12` · `7` |
| `random_spot()` | nothing, 20 times | a `Vector2` with x from 40 to 980 and y from 120 to 480 — and not the same one every time |

`is_big(100)` is **false**. Bigger than 100 means 101 or more.

---

## The finished form

When a function promises what it gives back, you write the type after an arrow:

```gdscript
func double(x: int) -> int:
	return x * 2


func is_big(n: int) -> bool:
	return n > 100


func greet(name: String) -> String:
	return "Hello, " + name + "!"
```

`bigger` needs an `if`. A function can have more than one `return` — the first one it
reaches wins:

```gdscript
func bigger(a: int, b: int) -> int:
	if a > b:
		return a
	return b
```

`random_spot` is one line you have written before. Where?

---

## ★ Bonus — two more, if all six are green

At the bottom of your file, two functions are switched off with `#`. Remove the `#` signs
and make them pass:

| Function | Must return | Hint |
|---|---|---|
| `is_even(4)`, `is_even(7)` | `true`, `false` — a bool | `n % 2` is the remainder after dividing by 2 |
| `sign_of(5)`, `sign_of(-2)`, `sign_of(0)` | `"+"`, `"-"`, `"0"` — a String | `if` / `elif` / and a last `return` for zero |

The summary says *bonus 0 of 5* until you do. That is fine.

## Checklist ✅

- [ ] 13 of 13 passed
- [ ] I can say the difference between `print` and `return` in one sentence:

_________________________________________________________________

- [ ] I found the game that already used `random_spot`

---

## If it breaks

| Table says | It means |
|---|---|
| `returned nothing - did you print instead of return?` | no `return` line ran |
| `wrong type: a String, not int` | you returned text; drop the quotes or the `str()` |
| `wrong` | the maths is off — read the comment above the function |
| `not defined` | the function is missing or its name is spelt differently |
| `off the screen` | check the four numbers in `randi_range` |
| `the same spot every time` | you returned a fixed `Vector2` |
