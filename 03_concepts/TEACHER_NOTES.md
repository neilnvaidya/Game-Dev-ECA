# GDScript Concepts — Teacher Notes

**Game Dev ECA · Godot 4.7 · Primary 5–6 · used in sessions 2 to 7**

One Godot project, six scenes, one idea each. None of these is a game. Each is a
10-to-30-minute segment that runs right before the game that needs the idea, on the
projector, with students following on their own machines where the table says so.

Every segment runs the same way: **I do** (you, on the projector, they watch), **we do**
(you type a line, they type the same line, everyone presses F5), **you do** (three tasks on
the card, five minutes, you circulate). Say which part you are in.

| Scene | Idea | Used in | Minutes | Students follow on their machines? |
|---|---|---|---|---|
| First Steps | open a script, change a number, run, read the red text | session 2 | 30 | yes — this is the whole point |
| Variables & Types | a variable has a name and a value | session 3 | 10 | yes — they change the six values |
| Assignment & Scope | `=` replaces, `+=` updates; a local variable forgets | session 3 | 15 | no — predict-then-press on the projector |
| Functions (the robot) | define, call, parameters, return values, loops | sessions 4, 5, 6, 7 | 25 / 20 / 15 / 5 | yes — a puzzle race |
| Return Values | a function hands an answer back | session 6 | 15 | yes — make the table go green |
| Loops & Arrays | a loop repeats, an array is a list | session 7 | 20 | no, then yes for the last five minutes |

---

## What's in this folder

| File | What it is |
|---|---|
| `concepts_teacher/` | Complete, with the robot solutions. Yours. |
| `concepts_student/` + `.zip` | Same project. Robot levels empty, `my_functions.gd` reduced to stubs, no solutions. On the lab machines from session 3. |
| `FUNCTIONS_CARD.md` | **Print one per student.** The robot's functions and the ten levels. |
| `RETURN_VALUES_CARD.md` | **Print one per student.** The six functions and their tests. |
| `preview.png` | *(Take a screenshot of the robot scene.)* |

Open it: Godot → Import → the folder. F5 gives the menu. Each scene also runs on its own
with F6 while it is open. **ESC** returns to the menu from any scene. Every key in these
notes works with or without Shift, so `+` and `=` are the same key.

---

## 0. First Steps  *(session 2, 30 minutes — assume they know nothing)*

`first_steps/first_steps.gd`. An orange square slides across the screen and wraps. Twelve
lines of code that matter, all on one screen. The aim of the half hour is not the square;
it is that every student has opened a script, typed a line, pressed F5, read an error and
fixed it, on their own machine, before anything else happens this term.

### Before they touch anything (5 minutes, I do)

Project already unzipped and imported on every machine if you can get to them; if not,
this is the first thing they do while you talk, and it is the only copy of the term.
On the projector, in this order, and nothing else in the editor gets a name today:

1. **The Scene panel** (top left): *"a list of the things in the scene. This one has a
   square and some text."*
2. **The scroll icon** next to `FirstSteps`: *"click it and the code appears."*
3. **The code editor**: *"this is where we type."*
4. **F5** runs the game. **F8**, or the stop button, stops it. *"Run after every change."*
5. **The Output panel** (bottom): *"where `print` talks to you, and where red text appears
   when something is wrong."*

Have them do 1 to 4 now. Everyone sees the square move before you say another word.

### Running order

| Part | You | Them | Say |
|---|---|---|---|
| **I do** | change `100.0` to `400.0`, F5 | watch | *"`speed` is a variable: a name with a value in it. The code says move by speed every frame. I changed the value; nothing else changed."* |
| **We do** | delete the `#` in front of `print("hello")` (step 3 in the file), F5, point at Output | same, together, one keystroke at a time | *"`print` writes to the Output panel. The brackets hold what you give it. The quotes make it text."* |
| **We do** | type `print(hello)` without quotes, F5 | same | **Read the red text together** — see the table below. *"It tells you the line. Look at the line."* Fix it. |
| **You do** | circulate | the three tasks on the card | change the colour · change the speed · make it go the other way and come back on the left (step 4 in the file) |

Step 4 is the first `if` they write, by copying the two lines above it and changing two
things. Most will get it. The ones who don't have still typed, run, broken and fixed.

### Break-it moments, with the exact errors (Godot 4.7.2)

| What they typed | What Godot says | Say |
|---|---|---|
| `print(hello)` | `Parse Error: Identifier "hello" not declared in the current scope.` at line 17 | *"Without quotes, Godot thinks hello is the name of a variable. There isn't one."* |
| `Print("hello")` | `Parse Error: Function "Print()" not found in base self.` | *"Capital letters matter. `print` is a word Godot knows; `Print` is not."* |
| `print("hello)` or `print("hello"` | `Parse Error: Expected closing ")" after call arguments.` | *"Every open bracket needs a close. Every open quote too."* |
| spaces instead of a Tab | `Parse Error: Used tab character for indentation instead of space as used before in the file.` | *"The gap at the start of a line is a Tab. One Tab. Godot is strict about it."* |
| `$Sqaure` | no red text until you run: `Node not found: "Sqaure"` in the debugger, and the square stops | *"Spelt differently from the Scene panel. Names must match exactly."* |

Do the first one on purpose with everyone. The others you will see anyway.

### What breaks

| What they see | What happened | Fix |
|---|---|---|
| Nothing happens on F5 | The script has an error — look at the bottom | Read the line number |
| The square is gone | `speed` huge, or step 4 sends it off both sides | `speed = 100.0` and check the `<` and `>` |
| Typed in the wrong file | Opened a different script from the menu | Scene panel → `FirstSteps` → scroll icon |
| "Where's the Output?" | Panel collapsed | Click **Output** at the bottom of the editor |
| Edits vanish | Didn't save; a broken script can't auto-save on run | Ctrl/Cmd + S |

After this half hour, Variables & Types is the same routine with six values instead of
one, and Pong's paddle is eight lines they can now read.

---

## 1. Variables & Types  *(session 3, 10 minutes)*

`variables/variables_and_types.gd`. Seven member variables at the top drive seven visible
things (the seventh, `gravity`, is the stretch item below). The panel on the right shows each one's name, value and type, live.

```gdscript
var ball_speed = 500.0
var number_of_balls = 3
var ball_size = 1.0
var ball_colour = Color.RED
var player_name = "Neil"
var bouncy = true
var gravity = 0.0
```

No type annotations anywhere in student code this term (`=`, not `:=`; no `: int`, no
`-> int`). A variable is a name and a value. Types come later, when they are useful.

### Running order

1. Run it. Three red squares. Read the panel: *"a name, and the value inside it. Change
   the value, the game changes."* The panel also shows each value's kind (float, int,
   String, bool) — point at `"Neil"` in quotes being text, and leave the rest.
2. Change one value at a time, F5 each time, students do the same:
   `number_of_balls` → 30 → 300. `ball_speed` → 3000.0. `bouncy` → false (they wrap
   instead of bounce). `ball_colour` → `Color.GREEN`. `player_name` → their own name.
3. **Break it on purpose.** Say each time: *"Read the red text. Which line?"*

### You do (5 minutes, before the break-it moments)

Three tasks, on their machines: **your name in `player_name`** · **a colour nobody else
has** · **the smallest and largest `number_of_balls` that still looks good**. Then stop
them and do the break-it moments together.

### Break-it moments, with the exact errors

| Edit | What Godot says (Godot 4.7.2) | Say |
|---|---|---|
These now stop the game while it runs (the editor jumps to the line and shows the error
in the Debugger panel at the bottom), rather than refusing to start.

| Edit | What Godot says (Godot 4.7.2) | Say |
|---|---|---|
| `var ball_speed = "fast"` | `Invalid operands 'Vector2' and 'String' in operator '*'.` at line 53 | *"It tried to multiply a direction by a word. Text is not a number, even if it says fast."* |
| `"Hello, " + player_name + 5` (line 25) | `Invalid operands 'String' and 'int' in operator '+'.` | *"You can't add a number to text."* Fix: `str(5)`. *"`str` turns a number into text. You will type `str(score)` in every game this term."* |
| `var number_of_balls = "3"` | `Trying to assign value of type 'String' to a variable of type 'int'.` at line 43 | *"`"3"` in quotes is text. It looks like a number, it isn't one."* |
| `var number_of_balls = 2.5` | **No error.** Two balls appear. | *"Godot quietly chopped off the half. You can't have half a ball."* |

Do them in that order: three loud errors, then the quiet one.

Note the line numbers assume the file is unchanged. If you have edited it, the numbers move. **After testing, put the values back** (500.0, 3, 1.0, RED, "Neil", true, 0.0) or the student copy and these notes drift from what is on the projector.

### Stretch (for the ones who have changed all six in two minutes)

1. **A seventh variable is already there:** `var gravity = 0.0`. Set it to `300.0` and the
   balls fall; `-300.0` and they float up. With `bouncy` on they bounce on the floor.
2. **Balls change colour when they bounce.** Below the "don't change" line, in
   `bounce_off_edges`, add `ball.color = Color(randf(), randf(), randf())` inside any of the
   four `if`s. Only with `bouncy = true`, of course. First time they edit *our* code.

### What breaks

| What they see | What happened | Fix |
|---|---|---|
| Nothing changes after an edit | Didn't save before F5 (Godot saves on run by default, but a broken script won't) | Ctrl/Cmd + S, then F5 |
| `Unindent does not match` | Edited inside a function by accident | Only the lines at the top are for editing |
| Panel shows the old name | Edited the `Greeting` label in the scene instead of `player_name` | The code sets it every frame; code wins |

---

## 2. Assignment & Scope  *(session 3, 15 minutes, projector only)*

`variables/assignment_and_scope.gd`. Nothing to edit. Three values in big type, a key
table on screen, a history on the right, the statement that just ran along the bottom.

> The String variable is called `player_name`, not `name`, because a node already owns
> `name`: `var name` gives `Member "name" redefined (original in native class 'Node2D')`.
> Worth saying if someone asks.

### Routine

*"Before I press the key, write down what `score` will be."* Then press. Then the history
shows before → after. Every key, same routine. Fast.

| Key | Statement | Point |
|---|---|---|
| `1` | `score = 10` | `=` **replaces** the value. Whatever was there is gone. |
| `2` | `score += 1` | `+=` **updates**: take what is there, add one, put it back. |
| `3` `4` | `score -= 1`, `score *= 2` | same idea |
| `5` | `score = score + score` | *"The right side happens first, using the old value. Then it is stored."* Press it four times. |
| `0` | `score = 0` | |
| `Q` | `player_name = "Bob"` | assignment works on text too |
| `W` | `player_name += "!"` | `+` on text sticks them together |
| `E` | `player_name = player_name + " " + player_name` | press it three times; the label shrinks to fit |
| `A` | `alive = not alive` | `not` flips a bool |
| `R` | `count_locally()` | **the scope moment — see below** |
| `P` | `print(score)` | shows in the strip and in the editor's Output panel |

### You do (5 minutes)

They don't have this scene open — it is yours. Instead, on paper: *"`score` is 4. I press
`2`, `2`, `4`, then `1`. Write down the four values."* (`5`, `6`, `12`, `10`.) Then press
the keys and check. Three hands up with the right answer is enough; move on.

### The scope moment

Press `R`. It prints `1`. Press it again: `1`. Again: `1`. Show the function on the
projector:

```gdscript
func count_locally():
	var count = 0
	count += 1
	print(count)
```

*"`count` is born on the first line and dies when the function ends. Next time, a brand
new `count`. That is a **local** variable. `score` lives at the top of the script, outside
every function, so it remembers. That is a **member** variable. Last week `var score = 0`
had to go at the top of the file — this is why."*

---

## 3. Functions — the robot  *(sessions 4, 5, 6, 7)*

`functions/`. Ten levels. Each level is its own scene, `level_XX/level_XX.tscn`, with the
board laid out as real nodes so students can **see the level in the editor and plan
before they run**. The robot's script is `level_XX_robot.gd`, on the `Robot` node. They
write inside `run()`, press **F6**, and watch the replay.

A level file is just code, no comments:

```gdscript
extends Robot

var level = 1


func run():
	forward()
```

**Where `forward()` comes from.** `extends Robot` means *"this robot can do everything in
`robot.gd`"*. `functions/robot.gd` is a short file of plain function definitions —
`func forward(steps = 1):`, `func turn_left():`, `func is_wall_ahead():` and so on. Open
it on the projector at level 1 (Ctrl/Cmd-click `Robot` in `extends Robot`): *"Someone
already wrote these functions. You call them. At level 3 you write your own, the same
way."* That file is the whole robot vocabulary; the engine behind it is
`robot_engine.gd`, which they never need.

Levels 3 and 6 start with the new idea already in the file, half written — `step_up()`
defined with its first two lines and called once; `zig(width)` defined with `forward(width)`
and called once with `zig(2)`. They finish the function and add the other calls. Level 1
starts with one `forward()`; every other level starts with `pass`. Levels 4 and 12 also
have `var paint_colour = Color.SKY_BLUE` — a variable they can change.

From the menu, Functions opens a chooser page for projecting a level. In class the
students open the scene from the FileSystem panel, look at it, click the script icon next
to `Robot`, and write.

The engine runs the program instantly against a model and then replays it slowly. That
means an infinite loop that never asks the robot a question, like `while true: pass`,
really does hang Godot. `while` is cycle 2; if it comes up, the fix is Escape and a
loop whose condition asks the robot.

### Controls in the running scene

| Key | Does |
|---|---|
| SPACE / Enter | run again from the start |
| R | reset without running |
| `+` / `-` | replay faster / slower |
| ESC | menu |

### The status bar

Level name and goal on the left. Message on the right: green bar and
*"Level complete · 9 steps · 4 lines."* on success; red and *"Crashed into a wall after
7 steps."*; amber and *"Your program never stopped. Check your loop's condition."* for a
runaway; *"Write your program inside run(), then press SPACE."* for an empty `run()`.
Steps count moves. **Lines** count the non-blank, non-comment lines in `run()` and any
function the student defined — defining costs lines and calling costs lines, so the
fewest-lines race rewards a function only when it is really shorter.

Two file guards: writing `_ready()`, `_process()` or `_physics_process()` in the robot
script shows *"Only write run() and your own functions in this file."*; deleting `run()`
shows *"I can't find func run():"*.

### Session 4 — levels 1 to 4 as a race  *(25 minutes)*

Fewest lines wins each level. Board: a column per level, names and line counts.

| Level | Idea | Watch for | Solution shape |
|---|---|---|---|
| 1 Sequence | statements run in order | `forward` without brackets | `forward()` ×3 (4 lines with `func run():`) |
| 2 Turning | sequence plus turns | `turn_right` when they mean left — the robot's nose shows which way it faces | 6 lines |
| 3 Defining a function | **define once, call three times** | The file starts with `step_up()` half written and called once. Run it first: the robot does half a step. Finish the function (`turn_right()`, `forward()`), then call it three times. Ask: how many lines would it be without the function? (12 vs 10.) | `func step_up():` … then `step_up()` ×3 |
| 4 Painting | a function as a reusable procedure | anything they like; the L is a suggestion | `func letter_l():` with `paint()`, then walk |

*Worth saying at level 3:* *"You just made a new word. That is all a function is. Godot
has `forward()`. You have `step_up()`."*

### Sessions 5 and 6 — levels 5 to 8  *(20 min, then 15)*

Levels 5 and 6 (arguments, parameters) go with Catcher II in session 5; levels 7 and 8
(return values) with Catcher III in session 6.

| Level | Idea | Watch for | Solution shape |
|---|---|---|---|
| 5 Arguments | passing a value **to** a function | `forward(5)` — *"the 5 is an argument. The function takes it and uses it."* | 4 lines |
| 6 Parameters | **defining** a function that takes a value | `func zig(width):` is already in the file — *"`width` is the parameter: the name for whatever comes in."* The three widths are 2, 4, 3 and the walls only allow exactly those. | `zig(2) zig(4) zig(3)` |
| 7 Return values | a function that **gives back** a value | `coins_collected()` hands back a number; `say(...)` shows it. Open `robot.gd`: the functions that give something back are the ones with `return` in them. | `pick_up()` ×4, `say(coins_collected())` |
| 8 Return values in a condition | a `bool` return value inside an `if` | **Show the wrong answer first:** `forward(3)`, `turn_left()`, `forward(2)`. It works half the time. Press SPACE five times. Then `if is_wall_ahead(): turn_left()`. *"The only program that always works is one that asks."* | 5 lines |

### Bonus levels 11–13 and the golf rules  *(any session, for whoever is ahead)*

Three ★ levels sit after level 10 in the menu and in `functions/level_11..13/`. They
need nothing new — only functions, parameters and (if they want) the loop from level 9.

| Level | The trick | Teacher line count |
|---|---|---|
| 11 ★ Spiral | legs of 9, 3, 8, 2, then 6 to the star. A `leg(length)` function is the point. | 7 (with a `for length in [9, 3, 8, 2]:` loop) — 9 without |
| 12 ★ Your initial | open floor with a wall column in the way; paint at least 8 cells, then reach the star. Their letter in its own function. | 21 for a T — beatable |
| 13 ★ Comb | five teeth two cells apart, a coin at each tip. `tooth()` called five times. | 12 (loop) — 15 with five calls |

**Golf rules** (on the card): a *line* is a line with code on it; the bar counts them.
Beat the teacher's count on any level and it goes on the board. The counts above are
the ones to beat; there is room on 11 and 12.

Level 8's two maps and level 10's three are picked at random on every SPACE, so a
hard-coded solution "works sometimes" — that is deliberate.

### Session 7 — level 9  *(5 minutes)*

`for i in range(4): side()` where `side()` walks and picks up four coins then turns.
Fifteen coins around a square; the robot ends where it started, on the star. Level 10
(`while`) is there for cycle 2; show it if a student asks what the last one is.

### What breaks

| What they see | What happened | Fix |
|---|---|---|
| `Only write run() and your own functions in this file.` | They typed `_process` or `_ready` | Delete it |
| `I can't find func run():` | Deleted or renamed `run` | It must be exactly `func run():` |
| Robot crashes at once | Facing east at the start, wall in the way | Look at the nose. Turn first |
| Nothing happens, bar says write your program | `run()` still says `pass`, or code is not indented under it | Tab |
| `Nonexistent function 'foward'` | Spelling | Read the red text: it quotes the name. Compare with `robot.gd` |
| `Too few arguments for "zig()" call` | Defined `zig(width)` and called `zig()` | Give it a number |
| Level 8 works, then doesn't | Hard-coded turn | Ask the robot |
| Replay too slow / fast | | `-` / `+`, or set `DEFAULT_STEP_TIME` in `robot_engine.gd` |

The `solutions/` folder has a finished `run()` for every level. Paste one over
`level_XX_robot.gd` to demo. `robot_selftest.gd` proves every solution on every map
variant headlessly; you never need it in class.

---

## 4. Return Values  *(session 6, 15 minutes)*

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

## 5. Loops & Arrays  *(session 7, 20 minutes)*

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

## Fast finishers and the ones who already code

Assume two or three students arrive knowing how to program. The tiers on every card are
for them: say *"tier 3 only"* and they have real work. Two rules keep it healthy:

- **Try it before you ask.** A red error, a guess, a second guess, *then* a hand up. The
  line number is in the error.
- **Mentor role.** A student who has finished tier 3 may help one neighbour, by pointing
  and asking, never by typing. Same rule as yours. Say it out loud the first time.

Anything a student builds beyond the card goes on the board with their name and gets
thirty seconds on the projector at the end. That is the reward.

---

## Editor checklist (what headless testing cannot see)

- [ ] Menu: five buttons, each opens its scene; ESC returns from every scene
- [ ] Each scene also runs alone with F6
- [ ] Variables & Types: font and spacing of the right panel at projector distance
- [ ] Assignment & Scope: every key in the table does what it says; the pulse on change; long names shrink rather than clip
- [ ] Functions: level 1 replay is readable at default speed; a crash animates and stops; level 8 varies on SPACE; the status bar text fits
- [ ] Functions: each `level_XX.tscn` looks right in the 2D view; walls read darker than floor
- [ ] Return Values: green with the teacher file, all red with the student stub, `not defined` when a function is deleted
- [ ] Loops & Arrays: colours of the boxes distinct; wrapping when `how_many` is large
- [ ] Every scene at projector size: nothing important under 16 px
