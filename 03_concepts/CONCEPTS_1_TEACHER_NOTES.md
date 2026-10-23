# GDScript Concepts 1 — Teacher Notes

**Game Dev ECA · Godot 4.7 · Primary 5–6 · sessions 2 and 3 onwards**

Variables, scope and functions. One Godot project, `concepts_1`. Return values and loops
are in **Concepts 2** — a separate project, later.

Every segment runs the same way: **I do** (you, on the projector, they watch), **we do**
(you type a line, they type the same line, everyone presses F5), **you do** (three tasks on
the card, five minutes, you circulate). Say which part you are in.

| Scene | Idea | Used in | Minutes | Students follow on their machines? |
|---|---|---|---|---|
| First Steps | open a script, change a number, run, read the red text | session 2 | 30 | yes — this is the whole point |
| Variables | a variable has a name and a value | optional | 10 | yes — they change the values |
| Assignment & Scope | `=` replaces, `+=` updates; a local variable forgets | session 3 | 10 | no — predict-then-press on the projector |
| Functions (the robot) | call, define, if, arguments, parameters | session 3 onwards | as long as it takes | yes — a puzzle race |
| Puppet | build with nodes; many small functions | any time after robot level 9 | 30–60 | yes — play time |

---

## What's in this folder

| File | What it is |
|---|---|
| `concepts_1_teacher/` | Complete, with the robot solutions. Yours. |
| `concepts_1_student/` + `.zip` | Same project. Robot levels empty, no solutions. Copy to the lab machines. |
| `FIRST_STEPS_CARD` | **Print one per student** (session 2). |
| `FUNCTIONS_CARD` | Optional half-page for the robot. Everything on it is also on screen. |

Open it: Godot → Import → the folder. **F5 opens the robot**; ESC gives the menu. Each scene also runs on its own
with F6 while it is open. **ESC** returns to the menu from any scene. Every key in these
notes works with or without Shift, so `+` and `=` are the same key.

---

## 1. First Steps  *(session 2, 30 minutes — assume they know nothing)*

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

## 2. Variables  *(optional, 10 minutes)*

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

## 3. Assignment & Scope  *(session 3, 10 minutes, projector only)*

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

## 4. Functions — the robot  *(session 3 onwards, as long as it takes)*

**The whole routine:** open Concepts 1 → double-click **`my_robot.gd`** (top of the
FileSystem panel) → write inside `run()` → press **F5**. That's it. F5 always opens the
robot on the level they were last on.

Everything else is on screen — no card needed:

- **The bar** shows the level, the goal, what the robot can do
  (`forward()  turn_left() …`) and the keys.
- **The first level of each new idea** opens with a code example (press **H** to show or
  hide it). It's an example of the idea, not the answer.
- **N** next level · **P** previous · **L** all levels (✓ = done, yellow = where you are) ·
  **SPACE** run again · **+ / −** speed · **ESC** menu.
- When a level is done the bar goes green and says *press N for the next level*.

**Levels with several maps** (16–18, 25–27, 29–30) show every map side by side. F5 runs the
*same* code on all of them at once, and the level only counts when **every** map works
(✓ on each). A route learned by heart can't pass — they have to ask with `if`. The robot
shows its answer in a bubble: *Wall? yes* / *Wall? no*.

**One file for everything.** Their functions stay in `my_robot.gd` from level to level, so
`step_up()` from level 7 is still there at level 9. Only the lines inside `run()` are
counted — their own functions are free. Say it: *"A function is a word you only have to
teach the robot once."*

`extends Robot` at the top: Cmd-click **Robot** to see `robot.gd` — six short functions,
`forward`, `turn_left`… *"Someone already wrote these. You call them. Now you write your own."*

### The levels

Each idea has **one new level and two practice levels** with nearly the same code. Teach at
the new level, then let them do the practice levels alone.

| Levels | Idea | Say / watch for |
|---|---|---|
| 1–3 | Sequence | `forward()` without brackets does nothing |
| 4–6 | Turning | look at the robot's nose; 5 turns **left**, 6 has two turns |
| 7–9 | Your own function | *"You just made a new word."* 8 goes **down**, 9 has wide steps |
| 10–12 | Painting | put the painting in its own function; 12 uses it twice |
| 13–15 | Arguments | *"the 5 is something you give the function"* |
| 16–18 | If | two maps side by side. Show the wrong answer first: a turn without `if` passes one map and fails the other |
| 19–21 | Parameters | *"`width` is the name for whatever comes in"* |
| 22–24 | Functions using functions | `mountain()` is made of `step_up()` and `step_down()` — functions can use your other functions |
| 25–27 | If inside a function | `careful_step()`: turn if there's a wall, then step. One function copes with a corner anywhere |
| 28–30 | Put it all together | functions + numbers + `if` + painting |
| 31–33 | ★ Bonus | Spiral · Your initial · Comb — nothing new |

**Answers:** `concepts_1_teacher/functions/solutions/level_XX.gd`. To demo one, paste it
into the teacher copy's `my_robot.gd`.

### What breaks

| The bar says | Fix |
|---|---|
| `Crashed into a wall after N steps.` | look at the robot's nose; count again |
| `Finished, but not on the star.` | one more `forward()` |
| `Nonexistent function 'foward'` (red, in the editor) | spelling |
| `Only write run() and your own functions in my_robot.gd.` | delete `_ready` / `_process` |
| `Write your code in run(), then press F5.` | `run()` is empty or still says `pass` |

### For you (not in class)

- Maps and goals live in `functions/levels.gd`. After changing one, run
  `make_robot_scene.gd` then `robot_selftest.gd` (headless) in the teacher project, and copy
  `functions/levels.gd` and `robot.tscn` to the student project.
- Progress is saved per machine in Godot's user folder (`robot.cfg`). Deleting the project
  folder does **not** reset it; pressing **P** or **L** lets anyone go back.

---

### Teaching blocks and flow: the Code Blocks Demo

`03_concepts/code_blocks_demo/` is a separate project, **for the projector only** (not
copied to students). It draws code as coloured boxes — each function a box, each `if` a box
inside it — and steps through the order the lines run. SPACE / → steps, ← goes back,
B turns the colours off, 1–6 pick an example. Suggested use: 1 → 2 when you teach making
functions (level 7), 3 → 4 → 6 for `if` (level 16), 5 for `if` inside a function (level 25).
See its `README.md`.

---

## 5. Puppet  *(play time — build with nodes, write lots of small functions)*

ESC from the robot → **Puppet**, or open `puppet/puppet.tscn` and press **F6**.

**Build (10 minutes):** the scene has a `Body` and a `Head`. Students add more ColorRects
in the editor: arms, legs, eyes, a hat. **Put the hat inside Head** (drag it onto Head in
the Scene panel) — then when the head spins, the hat goes with it. *"Children go where
their parent goes."*

**Play (the rest):** open `puppet/my_puppet.gd`. Every function they write appears as a
**button** on the right of the screen. Click it, it runs. Start:

```gdscript
func grow_head():
	$Head.scale += Vector2(0.1, 0.1)
```

The ideas list on screen gives them things to try. Every function is the same shape:
**a node, a dot, a value**: `$Head.rotation += 0.3`, `$Hat.visible = false`,
`$Body.color = Color.RED`, `position.y -= 40`.

A function that needs a number (`func move(steps):`) shows as a grey button — it can't be
clicked, but another function can use it: `move(50)`. That's parameters again.

**Start again** puts the puppet back. Nothing to finish, nothing to hand in.

Teacher copy has a finished puppet with ten functions for showing on the projector.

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

---

## Editor checklist (what headless testing cannot see)

- [ ] Menu: four buttons, each opens its scene; ESC returns from every scene
- [ ] Each scene also runs alone with F6
- [ ] Variables & Types: font and spacing of the right panel at projector distance
- [ ] Assignment & Scope: every key in the table does what it says; the pulse on change; long names shrink rather than clip
- [ ] Functions: level 1 replay is readable at default speed; a crash animates and stops; levels 16–18 vary on SPACE; the status bar text fits
- [ ] Robot: F5 opens the robot; N / P / L work; the example shows on levels 1, 4, 7, 10, 13, 16, 19
- [ ] Robot: on a lab machine, edit `my_robot.gd`, F5 — the new code runs
- [ ] Puppet: a new function in `my_puppet.gd` appears as a button (after F6 again if not straight away)
- [ ] Every scene at projector size: nothing important under 16 px
