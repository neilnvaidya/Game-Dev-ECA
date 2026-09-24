# Catcher — Teacher Notes (Catcher I, II and III)

> **Session numbers moved on 2026-09-18** when the First Steps lab became session 2.
> Catcher I, II and III are now **sessions 4, 5 and 6** (the files still say S3, S4, S5). The folder and file names keep their old suffixes on purpose — don't rename them.

**Game 3 of the Game Dev ECA · Godot 4.7 · Primary 5–6 · three sessions of ~90 min**

One game, built in three steps. Each step is playable inside the session. Each step
needs one new idea, and that idea gets its short segment in the Concepts project first,
then goes straight into the game.

| Session | New idea | What the game gains |
|---|---|---|
| 3 | variables, types, `delta`, a first function | a basket that moves and one apple that falls |
| 4 | functions, define and call, scenes and instancing | many things fall from a `Timer` |
| 5 | parameters, return values, `if / else` | bombs, lives, game over, restart, it gets faster |

---

## What's in this folder

| Folder / file | What it is |
|---|---|
| `catcher_teacher/` | The finished session-5 game. Your reference and your demo. Never hand it out. |
| `catcher_student_s3/` + `.zip` | Session 3 start: tree wired, one `Apple`, both scripts are instructions only. |
| `catcher_student_s4/` + `.zip` | Session 4 start: session 3 finished. `SpawnTimer` wired, `falling_thing.tscn` ready, its script is instructions only. |
| `catcher_student_s5/` + `.zip` | Session 5 start: session 4 finished. `LivesLabel` in the tree, blank. |
| `STUDENT_HANDOUT_S3.md`, `_S4.md`, `_S5.md` | One sheet per session. Print one per student. |
| `preview.png` | What the finished game looks like. *(Take this screenshot.)* |

Every stage contains the previous session's finished code. A student who missed a week
opens the right stage and is level with everyone else.

Everything is `ColorRect` placeholders: brown bar, red square, black square. Re-skin
with SVGs if you want to, before the session or as a fast-finisher task.

---

## Before each session

1. Copy the stage folder for that session onto each machine, or unzip the zip.
2. Godot → **Import** → the stage folder → **Import & Edit**.
3. F5 once. The game should run without red text. In s3 nothing moves yet; that is the
   students' job.

Controls: **A / D** or the arrow keys move the basket. **SPACE** restarts after game over
(session 5). The actions are already in the Input Map as `left` and `right`. Students
never touch that screen.

---

## Session 3 — Catcher I: move and catch

On the board: **variable · type · assignment · `+=` · `delta`**

| Time | What | Tool |
|---|---|---|
| 0–5 | Play the finished Catcher. *"By session 5 you will have built all of this."* | `catcher_teacher` |
| 5–15 | **Variables & Types.** Change six values, run, six things change. Break it on purpose, read the errors. | Concepts → Variables & Types |
| 15–30 | **Assignment & Scope.** Predict then press. `=` versus `+=`. `R` three times prints `1` three times. | Concepts → Assignment & Scope |
| 30–65 | Build, one step at a time, F5 after every step (below). | `catcher_student_s3` |
| 65–90 | Make it yours, from the handout. | handout |

### The code, step by step

**Step 1 — `basket.gd`: the basket moves.**

```gdscript
var speed := 400.0


func _process(delta: float):
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
	if Input.is_action_pressed("right"):
		position.x += speed * delta
```

Worth saying out loud:

- `var speed := 400.0` — *"a variable is a named box. 400.0 with a point is a float, a
  number with a decimal. You saw the types ten minutes ago."*
- `delta` — *"how long the last frame took, a tiny fraction of a second. Speed times delta
  is how far to move this frame, so the game runs at the same speed on a slow computer and
  a fast one."* Draw it: 400 pixels per second × 1/60 of a second ≈ 7 pixels.
- Try it without `* delta`. The basket teleports. That is the lesson.

**Step 2 — stay on the screen.** One line at the end of `_process`:

```gdscript
	position.x = clamp(position.x, 60, 1092)
```

*"clamp squeezes a number between a lowest and a highest."* Ask why 60 and 1092. The
basket is 120 wide and its position is its middle.

**Step 3 — `main.gd`: the apple falls.**

```gdscript
var fall_speed := 250.0
var score := 0


func _process(delta: float):
	$Apple.position.y += fall_speed * delta
```

Run it. The apple falls once and is gone. *"Where did it go?"* Below the screen, still
falling, forever. Good moment for the y-axis drawing from Pong: y grows downwards.

**Step 4 — the first function they define.**

```gdscript
func reset_apple():
	$Apple.position = Vector2(randi_range(40, 1112), -40)
```

and in `_process`:

```gdscript
	if $Apple.position.y > 700:
		reset_apple()
```

Worth saying out loud: *"We just made a new word. `func` defines it. Writing
`reset_apple()` anywhere runs those lines. We will use it again in a minute, and that is
why it is a function and not just two lines pasted twice."* Session 4 goes deep on this;
here they just do it.

**Step 5 — the signal.** The Basket's `area_entered` is already connected. Point at the
green icon next to `Basket` in the tree.

```gdscript
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	reset_apple()
```

*"The Basket shouts 'something touched me' and hands us the thing that did. That is the
same signal idea as the mole, with one extra: it comes with a parameter."*

Playable. Everyone plays for two minutes before the extensions.

### Mistakes you will see

| What they see | What happened | Fix |
|---|---|---|
| Basket doesn't move | `_process` misspelt, or the code is outside the function | Check the indentation and the underscore |
| Basket teleports across the screen | Forgot `* delta` | Add it |
| Basket leaves the screen | `clamp` line missing or above the movement lines | It must be the last line |
| `Node not found: "Apple"` | Typed `$apple` or `$Apples` | Names are exact |
| Apple falls once and never comes back | `reset_apple()` never called, or `> 700` typed as `< 700` | Read the `if` line aloud |
| Score never changes | Updated `score` but not the label, or the label path is wrong | `$UI/ScoreLabel`, with the `UI/` |
| `Invalid operands "String" and "int"` | `"Score: " + score` without `str()` | Wrap it: `str(score)` — you saw this error in Variables & Types |
| `Unindent does not match` | Mixed tabs and spaces | Select all → `Ctrl/Cmd + I` |

### Make it yours (session 3)

1. Faster basket, faster apple: change the two numbers.
2. A wider basket: `ColorRect` offsets *and* the `CollisionShape2D` size.
3. Apple speeds up on every catch: `fall_speed += 20` inside the signal function.
4. Ten points per catch instead of one.
5. Two apples: duplicate the `Apple` node in the tree (Ctrl/Cmd + D), name it `Apple2`,
   and make `_process` and `reset_apple()` handle both. Harder than it sounds. The
   confident ones will feel the pain that session 4 cures, which is the point.
6. **Misses.** `var misses := 0` at the top; where the apple passes `y = 700`,
   `misses += 1` and `$UI/Message.text = "Missed: " + str(misses)` before `reset_apple()`.
   Lives, a week early, under another name.
7. **Wrap around.** In `basket.gd`, instead of the `clamp` line:

```gdscript
	if position.x < 0:
		position.x = 1152
	if position.x > 1152:
		position.x = 0
```

---

## Session 4 — Catcher II: many things fall

On the board: **function · define · call · scene · instance**

| Time | What | Tool |
|---|---|---|
| 0–5 | Demo: type `forward()` three times in `level_01_robot.gd`, F6, the robot walks to the star. | Concepts → Functions, level 1 |
| 5–30 | **Functions levels 1–4** as a class puzzle race. Sequence, turning, *define a function and call it three times*, painting. Fewest-lines leaderboard on the board. | Concepts → Functions |
| 30–75 | Build (below). | `catcher_student_s4` |
| 75–90 | Make it yours. | handout |

### The big idea before the code

Hold up the problem from last week's extension 5: two apples meant every line twice. Ask:
*"What about a hundred?"* Then show **Save Branch as Scene** on the projector: right-click
`Apple` → Save Branch as Scene → `falling_thing.tscn`. *"A scene is a template. We can
make as many copies as we like, and each copy runs its own script."*

The student stage already has `falling_thing.tscn` saved, so nobody is stuck if they miss a
click. Still do the demo. Seeing the branch turn into a file is the idea.

### The code, step by step

**Step 1 — `falling_thing.gd`: a thing that falls on its own.**

```gdscript
var fall_speed := 250.0


func _process(delta: float):
	position.y += fall_speed * delta
	if position.y > 700:
		queue_free()
```

Worth saying: *"This is last week's falling code, moved into the thing itself. No
`$Apple.` because this script IS the apple. `queue_free()` deletes the node. Copies must
clean up after themselves or the game fills with invisible apples."*

**Step 2 — `main.gd`: load the template once.** At the top:

```gdscript
var thing_scene := preload("res://falling_thing.tscn")
```

**Step 3 — a function that makes one copy.**

```gdscript
func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	add_child(thing)
```

Three lines, three verbs: *instantiate* makes the copy, set where it goes, *add_child*
puts it in the tree. Run it now: nothing happens. *"Why?"* Because nobody calls it.
Defined, never called — the robot race made this exact point twenty minutes ago.

**Step 4 — the Timer calls it.** `SpawnTimer` is wired already.

```gdscript
func _on_spawn_timer_timeout():
	spawn_thing()
```

Run it. Things rain. Loud. Let it happen.

**Step 5 — clean up the old apple.** Delete the `Apple` node from the tree. Delete
`reset_apple()` and the two lines in `_process` that used it. Change the catch:

```gdscript
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	area.queue_free()
```

*"`area` is the parameter: the exact thing that touched us. We delete that one, not all of
them."*

### Mistakes you will see

| What they see | What happened | Fix |
|---|---|---|
| Nothing falls | `spawn_thing()` defined but never called | Call it inside `_on_spawn_timer_timeout()` |
| One thing appears and stops | Added `add_child` but the thing's own script has no `_process` | Step 1 is in `falling_thing.gd`, not `main.gd` |
| Things pile up at the bottom and the game slows | No `queue_free()` at `> 700` | Add it in `falling_thing.gd` |
| `Node not found: "Apple"` | Deleted the node but left `$Apple` code behind | Delete `reset_apple()` and its callers |
| Catching deletes nothing / deletes the basket | `queue_free()` without `area.` in front | It must be `area.queue_free()` |
| `Invalid call. Nonexistent function 'instantiate'` | `preload("res://falling_thing.gd")` — the script, not the scene | The path ends in `.tscn` |
| Things spawn behind the score | Spawned under `UI` | `add_child` on `Main`, which is what the script is on |

### Make it yours (session 4)

1. Faster rain: `SpawnTimer` **Wait Time** in the Inspector.
2. Rain that speeds up: in the catch function, `$SpawnTimer.wait_time *= 0.95`.
3. **`spawn_thing(size)` — a parameter in their own game.** Change the definition to
   `func spawn_thing(size: float):` and inside it `thing.scale = Vector2(size, size)`.
   Call it with `spawn_thing(randf_range(0.5, 2.0))`. This is the day's concept, landing
   in the game they built.
4. Random colours: in `falling_thing.gd` `_ready()`, `$ColorRect.color = Color(randf(), randf(), randf())`.
5. Things that drift sideways: give each one `var drift := randf_range(-100, 100)` and add
   `position.x += drift * delta` to its `_process`.
6. Spinning things: `rotation += 2.0 * delta` in `falling_thing.gd`'s `_process`. Rotation
   is in radians; 2 a second is a lazy tumble.
7. **A second scene** (`bomb.tscn`): Scene → Save As on `falling_thing.tscn`, change the
   colour, `var bomb_scene := preload("res://bomb.tscn")`, and a counter in `spawn_thing()`
   so every fifth thing is a bomb. It works, and next week's `is_bomb` variable replaces it
   with one scene — ask them which is less code.

---

## Session 5 — Catcher III: lives and game over

On the board: **return · boolean · `elif` · `else` · `and` / `or` / `not`**

| Time | What | Tool |
|---|---|---|
| 0–20 | **Functions levels 5–8.** `forward(5)` (an argument), `zig(width)` (a parameter), `say(str(coins_collected()))` (a function that returns a value), `if is_wall_ahead():` (a return value as a condition). Level 8 changes shape at random. Show a hard-coded `turn_left()` first: it works half the time. | Concepts → Functions |
| 20–35 | **Return Values.** Make the table go green. Show `print` instead of `return` on purpose and read the message. | Concepts → Return Values |
| 35–75 | Build (below). | `catcher_student_s5` |
| 75–90 | Tournament: highest score in 60 seconds. | — |

### The code, step by step

**Step 1 — `falling_thing.gd`: some things are bombs.**

```gdscript
var is_bomb := false


func _ready():
	if randf() < 0.2:
		is_bomb = true
		$ColorRect.color = Color.BLACK
```

*"`_ready` runs once when the copy appears. `randf()` is a number from 0 to 1, so this is
true one time in five. `is_bomb` is a bool: true or false, nothing else."*

**Step 2 — `main.gd`: lives.** At the top `var lives := 3`, and a helper so both labels
stay right:

```gdscript
func update_labels():
	$UI/ScoreLabel.text = "Score: " + str(score)
	$UI/LivesLabel.text = "Lives: " + str(lives)
```

Call it from `_ready()` and replace the label line in the catch function with it.

**Step 3 — `if / else` in the catch.**

```gdscript
func _on_basket_area_entered(area):
	if area.is_bomb:
		lives -= 1
	else:
		score += 1
	area.queue_free()
	update_labels()
```

*"`area.is_bomb` reads a variable that lives on the thing we caught. Every copy has its
own."*

**Step 4 — a function that returns an answer.**

```gdscript
func is_game_over() -> bool:
	return lives <= 0
```

Worth saying: *"This is the Return Values scene, in the game. `-> bool` promises a true or
false. `return` hands it back. Anywhere we write `is_game_over()` we get true or false, so
it can sit inside an `if`."* Exactly level 8's `is_wall_ahead()`.

**Step 5 — game over.**

```gdscript
func game_over():
	$SpawnTimer.stop()
	$UI/Message.text = "Game over!\nYou caught %d\n\nPress SPACE to play again" % score
```

and at the end of the catch function:

```gdscript
	if is_game_over():
		game_over()
```

**Step 6 — restart.**

```gdscript
func _process(_delta: float):
	if Input.is_action_just_pressed("ui_accept") and is_game_over():
		get_tree().reload_current_scene()
```

*"`and`: both must be true. SPACE alone does nothing mid-game."* Try it with `or` and
watch what happens.

**Step 7 — it gets harder.** In the catch function, before the game-over check:

```gdscript
	$SpawnTimer.wait_time *= 0.97
```

Three percent faster every catch. Ask: after ten catches, how fast? (Percentages: about
74% of the original wait.)

The finished `main.gd` in `catcher_teacher/` also ignores catches after game over, with a
two-line `if is_game_over(): return` at the top of the catch function. Add it if a student
notices the score changing after the message appears. Good students will.

### Mistakes you will see

| What they see | What happened | Fix |
|---|---|---|
| Every thing is a bomb, or none | `randf() < 20` or `< 0.02` | It is a number between 0 and 1 |
| `Invalid get index 'is_bomb'` | The variable is in `main.gd`, not `falling_thing.gd` | It belongs to the thing |
| Lives never change | `else` branch runs both lines, or `lives -= 1` indented under `else` | Check which lines sit under `if` and which under `else` |
| Game over never shows | `is_game_over()` never called, or `return lives < 0` | `<= 0`, and call it |
| `is_game_over()` returns nothing | `print(lives <= 0)` instead of `return` | The Return Values table showed you this one |
| SPACE restarts mid-game | `or` instead of `and` | `and` |
| Restart works but things keep falling after game over | Forgot `$SpawnTimer.stop()` | Add it to `game_over()` |
| Game gets *slower* | `*= 1.03` | Less than 1 makes the wait shorter |

### Make it yours (session 5)

All tested in Godot 4.7.2 on the finished game.

1. Bomb odds: the `0.2`. Bomb speed: `fall_speed = 400.0` inside the bomb branch of
   `_ready()` (they set a *member* variable from `_ready` — scope, again).
2. **Golden apple** (`falling_thing.gd`, then `main.gd`):

```gdscript
var is_golden := false

func _ready():
	var roll := randf()
	if roll < 0.2:
		is_bomb = true
		$ColorRect.color = Color.BLACK
	elif roll < 0.3:
		is_golden = true
		$ColorRect.color = Color.GOLD
```

   and in the catch function `elif area.is_golden: score += 10` between the bomb and
   the apple. *"One roll, three outcomes. `elif` is how you split a number into bands."*
3. **Hearts** (`update_labels`):

```gdscript
	var hearts := ""
	for i in range(lives):
		hearts += "♥"
	$UI/LivesLabel.text = "Lives: " + hearts
```

   A `for` a week before we teach it. Fine — say "for each life, add a heart".
4. **`start_game()`** — the real one. `_ready()` and the SPACE check both call it;
   `reload_current_scene()` goes:

```gdscript
func start_game():
	score = 0
	lives = 3
	for thing in get_children():
		if "is_bomb" in thing:
			thing.queue_free()
	$SpawnTimer.wait_time = 1.0
	$SpawnTimer.start()
	$UI/Message.text = ""
	update_labels()
```

   The loop over `get_children()` with `"is_bomb" in thing` picks out the falling things
   and nothing else. This is the shape of every restart in the team games.

### Tournament

Sixty seconds on a phone timer, highest score wins, bombs cost a life so greed loses.
Two rounds. The second round is with each student's own tuned version.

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

## Where this sits in the course

| Session | Focus | New idea |
|---|---|---|
| 1 | Pong paddles | input, `move_and_slide` |
| 2 | Whack-a-mole | the tree, signals, `Timer` |
| **3** | **Catcher I** | **variables, types, `delta`, a first function** |
| **4** | **Catcher II** | **functions, scenes, instancing** |
| **5** | **Catcher III** | **return values, `if / else`, game state** |
| 6–7 | Space Invaders | loops and arrays, in a grid of aliens |
| 8 | Toolbox and pitch | teams and a plan |
| 9–11 | Team build | their own game from a recipe |
| 12 | Arcade day | everyone plays everything |
