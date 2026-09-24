# Space Invaders — Teacher Notes (sessions 6 and 7)


> **Session numbers moved on 2026-09-18** when the First Steps lab became session 2.
> Space Invaders I and II are now **sessions 7 and 8** (the files still say S6, S7). The folder and file names keep their old suffixes on purpose — don't rename them.

**Game 4 of the Game Dev ECA · Godot 4.7 · Primary 5–6 · two sessions of ~90 min**

Loops and arrays are the hardest ideas in the cycle, so they get a game that cannot be
built without them. Twenty-four aliens are made by two loops, kept in one array, and moved
by one more loop. Everything else — instancing, functions with parameters, signals,
`if / else`, a function that returns `bool` — is sessions 3 to 5 again, which is the point.

| Session | New idea | What the game gains |
|---|---|---|
| 6 | `for`, `range`, nested loops, arrays, index, `append`, `erase` | the grid appears, marches sideways, and can be shot |
| 7 | none — a loop with a flag, `is_empty()` | turn at the edges, drop, lose, win, waves, restart. Extension: the aliens shoot back |

---

## What's in this folder

| Folder / file | What it is |
|---|---|
| `invaders_teacher/` | The finished game including the alien bombs. Reference and demo. Never hand it out. |
| `invaders_student_s6/` + `.zip` | Session 6 start: tree wired, `alien.tscn` and `bullet.tscn` ready, scripts are instructions only. |
| `invaders_student_s7/` + `.zip` | Session 7 start: session 6 finished. `BombTimer` and `bomb.tscn` ready for the extension. |
| `STUDENT_HANDOUT_S6.md`, `_S7.md` | One sheet per session. |
| `preview.png` | *(Take this screenshot.)* |

Aliens, bullets and bombs each live under their own container node (`Aliens`, `Bullets`,
`Bombs`), so the tree stays readable when forty things are on screen. A small script that
needs to tell the game something uses the absolute path `$"/root/Main"`: *the Main node
at the very top of the tree*. Worth showing in the Remote tree once while the game runs.

Controls: **A / D** or arrows move, **SPACE** shoots. After game over, **SPACE** restarts.
Actions `left`, `right`, `shoot` are in the Input Map already.

---

## Session 6 — Space Invaders I: the grid, the march, the shot

On the board: **loop · `for` · `range` · array · index · `append` · `erase`**

| Time | What | Tool |
|---|---|---|
| 0–5 | Play the finished game. Two volunteers, highest wave. | `invaders_teacher` |
| 5–25 | **Loops & Arrays.** `how_many` boxes from one loop; the names list; keys 1–6, and read the `names[99]` error together. | Concepts → Loops & Arrays |
| 25–30 | **Functions level 9.** `for i in range(4): side()`. Fewest lines wins. | Concepts → Functions, level 9 |
| 30–75 | Build (below). | `invaders_student_s6` |
| 75–90 | Make it yours. | handout |

### The code, step by step

**Step 1 — `main.gd`: the ingredients.** At the top:

```gdscript
var alien_scene := preload("res://alien.tscn")
var aliens := []
const ROWS := 3
const COLUMNS := 8
var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]
var row_points := [30, 20, 10]
var score := 0
```

Worth saying: *"`aliens` is an empty list. Square brackets. Every alien we make goes in
it, so later we can talk to all of them at once. `row_colours` is a list of three colours;
`row_colours[0]` is the first, red. Lists count from zero — you saw that ten minutes ago."*

**Step 2 — one alien.**

```gdscript
func spawn_alien(col: int, row: int):
	var alien := alien_scene.instantiate()
	alien.position = Vector2(200 + col * 96, 100 + row * 64)
	alien.colour = row_colours[row]
	alien.points = row_points[row]
	$Aliens.add_child(alien)
	aliens.append(alien)
```

Run it: nothing. Nobody called it. Then, in `_ready()`, call `spawn_alien(0, 0)` and run.
One alien. `spawn_alien(3, 2)`: another, lower and to the right, green. Now they have felt
what the parameters do.

**Step 3 — the two loops.**

```gdscript
func _ready():
	for row in range(ROWS):
		for col in range(COLUMNS):
			spawn_alien(col, row)
```

Twenty-four aliens from three lines. Worth saying, slowly: *"The outside loop runs three
times. Every time it runs, the inside loop runs eight times. Eight times three."* Change
`COLUMNS` to 10 and run. Change `ROWS` to 4 and run — and enjoy the crash:
`Out of bounds get index '3'` on `row_colours[row]`, because the list has three colours.
That error is the whole lesson about arrays, and it arrived on its own.

**Step 4 — the march.** Two more variables, `var direction := 1` and `var step := 16`,
and the timer handler that is already connected:

```gdscript
func _on_step_timer_timeout():
	for alien in aliens:
		alien.position.x += step * direction
```

*"A `for` over an array: do this once for each thing in the list. `alien` is whichever
one it is up to."* They march off the right edge. Session 7 fixes that.

**Step 5 — `ship.gd`.** The basket again, plus:

```gdscript
var bullet_scene := preload("res://bullet.tscn")
```

```gdscript
	if Input.is_action_just_pressed("shoot"):
		shoot()


func shoot():
	var bullet := bullet_scene.instantiate()
	bullet.position = position + Vector2(0, -24)
	$"/root/Main/Bullets".add_child(bullet)
```

*"`just_pressed`, not `pressed`: one bullet per press, not sixty a second. And the bullet
goes in the `Bullets` node, not on the ship, or it would move with the ship. The path
starts with `/root`, so it works from anywhere."*

**Step 6 — `bullet.gd`.**

```gdscript
var speed := 600.0


func _process(delta: float):
	position.y -= speed * delta
	if position.y < -20:
		queue_free()


func _on_area_entered(area):
	if area.has_method("hit"):
		area.hit()
		queue_free()
```

Worth saying: *"`has_method` asks: does this thing know how to be hit? The ship doesn't,
so our own bullet passes through us. Aliens will."* This is the same `has_method` the
Return Values table used.

**Step 7 — `alien.gd` and the last piece of `main.gd`.**

```gdscript
func hit():
	$"/root/Main".alien_hit(self)
```

```gdscript
func alien_hit(alien):
	score += alien.points
	aliens.erase(alien)
	alien.queue_free()
	$UI/ScoreLabel.text = "Score: " + str(score)
```

*"`erase` takes it out of the list, `queue_free` takes it out of the game. Both, or the
loop keeps trying to move a ghost."* Skip `erase` on purpose once, shoot an alien, and
read the error: `Cannot call method 'position' on a previously freed instance`. Then put
it back.

Playable. Shoot the grid down.

### Mistakes you will see

| What they see | What happened | Fix |
|---|---|---|
| One alien only | Called `spawn_alien` once instead of in the loops | Step 3 |
| Aliens in a diagonal line | `spawn_alien(row, col)` — arguments swapped | Order matters: `(col, row)` |
| `Out of bounds get index '3'` | `ROWS` bigger than the colour list | Add a colour and a points value, or set `ROWS` back to 3 |
| Aliens don't move | The `for` is outside `_on_step_timer_timeout`, or `step * direction` typed as `step + direction` | Check the indentation |
| Bullets go down | `position.y +=` | Up is minus |
| Bullet stuck to the ship | `add_child(bullet)` instead of `$"/root/Main/Bullets".add_child(bullet)` | It must live under `Bullets` |
| Bullets pass through aliens | `hit()` missing in `alien.gd`, or the bullet's signal handler is empty | Steps 6 and 7 |
| `previously freed instance` | `queue_free()` without `aliens.erase(alien)` | Both lines |
| Score adds 10 for every row | `alien.points` never set: `points = row_points[row]` missing in `spawn_alien` | Step 2, fourth line |

### Make it yours (session 6)

1. More columns, more rows (and the colours to match).
2. A faster march: `StepTimer` **Wait Time**, or a bigger `step`.
3. Only one bullet on screen at a time: in `shoot()`, `if get_tree().get_nodes_in_group("bullets").size() > 0: return` — and put the bullet in a group. Harder; for the confident.
4. Different points per column instead of per row: `alien.points = (col + 1) * 10`.
5. A fourth row worth 50.
6. **Staggered rows:** in `spawn_alien`, `if row % 2 == 1: alien.position.x += 48`. One
   line, and the block suddenly looks designed. `%` again.
7. **Points by row and column:** `alien.points = row_points[row] + col * 5`.
8. **Reload time** (`ship.gd` + a `ReloadTimer` under `Ship`, one shot, 0.5 s, `timeout`
   connected to the ship):

```gdscript
var can_shoot := true

	if Input.is_action_just_pressed("shoot") and can_shoot:
		shoot()
		can_shoot = false
		$ReloadTimer.start()


func _on_reload_timer_timeout():
	can_shoot = true
```

   Easier than the "one bullet on screen" version above and teaches the flag-and-timer
   pattern the team games will want for power-ups.

---

## Session 7 — Space Invaders II: a whole game

On the board: nothing new. **A loop with a flag. `is_empty()`.**

| Time | What | Tool |
|---|---|---|
| 0–10 | One student reads `spawn_wave()` aloud and explains it. Then `alien_hit()`. | projector |
| 10–70 | Build (below). | `invaders_student_s7` |
| 70–90 | Tournament: highest wave, then highest score. | — |

### The code, step by step

**Step 1 — turn at the edge, drop a row.** After the march loop in the step handler:

```gdscript
	var at_edge := false
	for alien in aliens:
		if alien.position.x < 40 or alien.position.x > 1112:
			at_edge = true

	if at_edge:
		direction *= -1
		for alien in aliens:
			alien.position.y += 32
```

Worth saying: *"We ask every alien a question and remember if any said yes. `at_edge`
starts false; one yes flips it. That is the pattern for 'is any of them…'. Then a third
loop moves them all down."* Three loops in one function; they can read all three now.

**Step 2 — lose.** Inside the drop loop:

```gdscript
			if alien.position.y > 540:
				game_over("The aliens landed!")
```

and:

```gdscript
var playing := true


func game_over(reason: String):
	playing = false
	$StepTimer.stop()
	$UI/Message.text = reason + "\nScore: %d\n\nPress SPACE to play again" % score
```

with `if not playing: return` as the first line of the step handler. `reason` is a
parameter: the same function, two different messages later.

**Step 3 — restart.** Catcher's two lines, in `_process`.

**Step 4 — win, and the next wave.**

```gdscript
func is_wave_cleared() -> bool:
	return aliens.is_empty()
```

Move the two loops out of `_ready()` into `func spawn_wave():` and call it from
`_ready()`. Then:

```gdscript
var wave := 1


func next_wave():
	wave += 1
	direction = 1
	$StepTimer.wait_time *= 0.8
	spawn_wave()
```

and at the end of `alien_hit`: `if is_wave_cleared(): next_wave()`.

Worth saying: *"`is_empty()` returns true or false, like `is_game_over()` did. The list
told us we won."*

**Step 5 — extension: the aliens shoot back.** `BombTimer` is connected and `bomb.tscn`
is complete; the bomb calls `ship_hit()` on `Main` when it lands.

```gdscript
var bomb_scene := preload("res://bomb.tscn")
var lives := 3


func _on_bomb_timer_timeout():
	if not playing or aliens.is_empty():
		return
	var shooter = aliens.pick_random()
	var bomb := bomb_scene.instantiate()
	bomb.position = shooter.position + Vector2(0, 24)
	$Bombs.add_child(bomb)


func ship_hit():
	lives -= 1
	$UI/LivesLabel.text = "Lives: " + str(lives)
	if lives <= 0:
		game_over("Your ship is gone!")
```

`pick_random()` is the array doing the choosing. The finished teacher `main.gd` also
stops `BombTimer` in `game_over()` and guards `ship_hit()` with `if not playing`.

### Mistakes you will see

| What they see | What happened | Fix |
|---|---|---|
| Block turns every step | `at_edge = true` outside the `if`, or `at_edge` never reset (declared at the top instead of inside the function) | It is a local variable: `var at_edge := false` inside the handler |
| Block turns once then walks off the other side | `direction *= -1` typed as `direction = -1` | Multiply |
| Never game over | `> 540` inside the wrong loop, or `game_over` never called | It goes inside the drop loop |
| Aliens keep marching after game over | Missing `if not playing: return` | First line of the handler |
| Next wave never comes | `is_wave_cleared()` never called, or `erase` missing so the list never empties | End of `alien_hit` |
| New wave appears on top of the old one | `spawn_wave()` called without the old list being empty | It is only called from `next_wave()` |
| Bombs kill aliens | Wrote `area.has_method("hit")` in `bomb.gd` | The bomb checks `area.name == "Ship"` |
| `pick_random` on an empty array | Bomb timer fired between the last kill and the new wave | The `is_empty()` guard at the top |

### Make it yours (session 7)

All tested in Godot 4.7.2 on the finished game.

1. `BombTimer` and `StepTimer` wait times.
2. **Speed-up as they die.** Add `var total_aliens := ROWS * COLUMNS` at the top; at the
   end of `alien_hit`:

```gdscript
	$StepTimer.wait_time = 0.1 + 0.5 * aliens.size() / total_aliens
```

   and in `next_wave()` reset with `$StepTimer.wait_time = 0.6` instead of `*= 0.8`. Full
   block: 0.6 s. Last alien: 0.1 s. That is the arcade original's panic.
3. **Mystery UFO.** `ufo.tscn`: an `Area2D` with a `ColorRect` and a `CollisionShape2D`,
   script:

```gdscript
extends Area2D

var speed := 250.0
var points := 50


func _process(delta: float):
	position.x += speed * delta
	if position.x > 1200:
		queue_free()


func hit():
	$"/root/Main".score += points
	$"/root/Main".update_labels()
	queue_free()
```

   A `UfoTimer` (10 s, autostart) on Main, `timeout` connected:

```gdscript
func _on_ufo_timer_timeout():
	if not playing:
		return
	var ufo := ufo_scene.instantiate()
	ufo.position = Vector2(-40, 50)
	$Aliens.add_child(ufo)
```

   with `var ufo_scene := preload("res://ufo.tscn")`. The UFO is *not* in the `aliens`
   list, so it never marches and never blocks a wave. The bullet hits it with no new code
   because it only asks `has_method("hit")` — that question is the whole payoff of
   session 6's design, and worth saying.
4. **Shields.** `shield.tscn`: `Area2D` + `ColorRect` 96×32 + matching shape, its own
   `area_entered` connected to itself:

```gdscript
extends Area2D

var hits_left := 4


func hit():                      # bullets call this
	take_damage()


func _on_area_entered(area: Area2D):    # bombs only look for the Ship, so we look for them
	if area.name.begins_with("Bomb"):
		area.queue_free()
		take_damage()


func take_damage():
	hits_left -= 1
	scale *= 0.8
	if hits_left <= 0:
		queue_free()
```

   Instance four of them at y = 500 across the width. Two ways to get hit, one
   `take_damage()` — a function called from two places is the point.

### Tournament

Highest wave reached wins; ties on score. Second round with everyone's tuned version.
Then plant the hook: *"Next week you choose your own game. Everything you need, you have
now built twice."*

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
| 3–5 | Catcher | variables, functions, instancing, return values |
| **6** | **Space Invaders I** | **loops and arrays** |
| **7** | **Space Invaders II** | **loops with a flag, `is_empty()`, waves** |
| 8 | Toolbox and pitch | teams and a plan |
| 9–11 | Team build | their own game from a recipe |
| 12 | Arcade day | everyone plays everything |
