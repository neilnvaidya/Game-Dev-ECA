# Pong — Teacher Notes

**Game 1 of the Game Dev ECA · Godot 4.7 · Primary 5–6**

---

## What's in this folder

| Folder / file | What it is |
|---|---|
| `pong_teacher/` | The **finished, working game**. Never hand this out — this is your reference and your demo. |
| `pong_student/` | Identical project, but `player_1.gd` and `player_2.gd` are empty (just instructions in comments). This is what goes on the students' machines. |
| `pong_student.zip` | The same student project, zipped, for copying to the lab machines or a shared drive. |
| `STUDENT_HANDOUT.md` | One-page sheet for the students. |
| `CHALLENGES.md` | The challenge card: three tiers, from "change a number" to "write a computer opponent". Print one per student. |
| `preview.png` | What the finished game looks like. |

Everything except the two paddle scripts is already written: the ball, the bouncing,
the walls, the score, the win screen, the sounds. **That is deliberate.** They get a
finished, polished game in session one; in later sessions you go back and rebuild
those parts yourselves. They will already know what each piece does and why it's there.

---

## Before the session

1. Copy `pong_student/` onto each machine (or unzip `pong_student.zip`).
2. Open Godot → **Import** → point it at the `pong_student` folder → **Import & Edit**.
   First open takes ~20 seconds while it imports the sounds and icon.
3. Press **F5** once to check it runs. The ball should serve and score by itself once
   you press SPACE. The paddles won't move — that's the students' job.

> If Godot complains the project was made in a different version, that's fine —
> let it convert. The project targets Godot 4.7.

---

## Controls

| | Up | Down |
|---|---|---|
| **Player 1** (left, blue) | `W` | `S` |
| **Player 2** (right, orange) | `O` | `L` |

`SPACE` starts the game and restarts after someone wins. First to **5** points.

The four keys are already set up in **Project → Project Settings → Input Map** as
`p1_up`, `p1_down`, `p2_up`, `p2_down`. Students never touch that screen — they just
use the names.

---

## Suggested session flow (~90 min)

| Time | What |
|---|---|
| 0–10 | **Play the finished game.** Open `pong_teacher`, press F5, two volunteers play in front of the class. Loud, fun, short. |
| 10–20 | **Tour the scene.** Open `pong_student`, click through the tree: this is a paddle, this is the ball, this is a wall, this is the goal. Don't explain the code yet. |
| 20–25 | Point out that **the paddles don't move** — and that's the only thing missing. |
| 25–55 | **You type `player_1.gd` on the projector, they type along.** Talk through every line (script below). Run it. Left paddle moves. |
| 55–75 | **They do `player_2.gd` on their own.** Same shape, two different words. Circulate. |
| 75–90 | **Play each other's builds.** First to 5. Anyone who is done gets the challenge card — expect that to be most of the room, early. |

---

## The code you type together — `player_1.gd`

```gdscript
extends CharacterBody2D

# How fast the paddle moves, in pixels per second.
var speed := 500.0


# _physics_process runs about 60 times every second.
func _physics_process(_delta: float) -> void:
	# 1. Start by standing still.
	velocity = Vector2.ZERO

	# 2. Is the "up" key held down? Then move up.
	#    (up is a NEGATIVE y, because y grows downwards)
	if Input.is_action_pressed("p1_up"):
		velocity.y = -speed

	# 3. Is the "down" key held down? Then move down.
	if Input.is_action_pressed("p1_down"):
		velocity.y = speed

	# 4. Actually move, and stop at the walls.
	move_and_slide()
```

**Things worth saying out loud while you type:**

- `var speed := 500.0` — "a variable is a box with a name. Change 500 to 1500 later and see what happens." *(Do actually try it. It's funny.)*
- `_physics_process` — "this runs 60 times a second, so the game feels smooth."
- `velocity = Vector2.ZERO` — "every frame we start from stopped. Otherwise the paddle would keep drifting after you let go."
- **`-speed` for up** — this is the one that trips everyone. Draw the screen on the board: y = 0 at the **top**, y = 648 at the **bottom**. Bigger y = further down. So up must be negative.
- `is_action_pressed` vs `is_action_just_pressed` — "pressed = while you hold it. just_pressed = the single moment you push it. We want to hold."
- `move_and_slide()` — "nothing moves until this line. It also stops us at the walls for free."

---

## The answer — `player_2.gd`

Identical, with `p1_` swapped for `p2_`:

```gdscript
extends CharacterBody2D

var speed := 500.0


func _physics_process(_delta: float) -> void:
	velocity = Vector2.ZERO

	if Input.is_action_pressed("p2_up"):
		velocity.y = -speed

	if Input.is_action_pressed("p2_down"):
		velocity.y = speed

	move_and_slide()
```

---

## Mistakes you will see, and the fix

| What they see | What happened | Fix |
|---|---|---|
| Paddle doesn't move at all | Forgot `move_and_slide()` | Add it as the last line |
| Paddle moves the wrong way | Used `speed` for up instead of `-speed` | Remind them: up is negative |
| Paddle flies off and never stops | Forgot `velocity = Vector2.ZERO` at the top | Add it as the first line inside the function |
| `Unindent does not match...` | Mixed tabs and spaces | Godot uses **Tab**. Select all → `Ctrl/Cmd + I` |
| Player 2 controls Player 1's paddle | Copied `player_1.gd` and forgot to change `p1_` to `p2_` | Change both action names |
| Nothing happens when they press keys | Typed the action name wrong (`P2_up`, `p2up`) | Names are exact and lowercase |
| Red squiggle under `Input` | Wrote `input` lowercase | Capital **I** |

**Golden rule to teach them on day one:** when it breaks, read the **red text at the bottom of the screen** and look at the **line number**. That's the whole debugging lesson.

---

## Challenges — the card, and the answers

These students are strong. Assume the paddles take twenty minutes, not fifty, and that
the card is where the session actually happens. Hand it out as soon as both paddles move;
don't wait for the class.

**Tier 1** (four number/colour/size changes, and turbo) lives in the two paddle scripts.
Turbo is the first one that needs new code:

```gdscript
	if Input.is_key_pressed(KEY_SHIFT):
		velocity.y *= 2.0
```

**Tier 2** is "edit the play": a table of the constants in `ball.gd` and `main.gd`. Nothing
to teach; point at the table. The one surprise is the paddle shape — `Shape_paddle` is
shared, so changing the size changes *both* paddles. If a student wants only theirs, they
right-click the shape in the Inspector → **Make Unique**. Push them to name a variant
("Rocket Pong") and write its numbers down; that is a design decision, and it is the pitch
they will make in session 8.

**Tier 3** answers, tested in Godot 4.7.2. On the card each has a one-line hint only.

**A — Dash** (`player_1.gd`). Note `_delta` becomes `delta` because we now use it:

```gdscript
var dash_cooldown := 0.0


func _physics_process(delta: float):
	velocity = Vector2.ZERO
	# ... the up/down ifs as before ...

	dash_cooldown -= delta
	if Input.is_physical_key_pressed(KEY_D) and dash_cooldown <= 0.0 and velocity.y != 0.0:
		dash_cooldown = 1.0
		position.y += 120.0 * signf(velocity.y)

	move_and_slide()
```

**B — Spin** and **C — Power shot** (`ball.gd`, inside the paddle-hit `else:` branch,
after the `offset` lines):

```gdscript
			direction.y += hit.velocity.y / 2000.0          # spin
			if Input.is_key_pressed(KEY_SHIFT):             # power shot
				speed = minf(speed + 150.0, MAX_SPEED)
```

**D — Rally counter** (`ball.gd`): `var rally := 0` at the top; in the same branch
`rally += 1` and `$"../UI/Message".text = str(rally)`; in `serve()`, `rally = 0`.

**E — Win by two** (`main.gd`, `point_scored`):

```gdscript
	if (score_1 >= POINTS_TO_WIN or score_2 >= POINTS_TO_WIN) and absi(score_1 - score_2) >= 2:
```

**F — Serve to the loser.** A parameter, a week before we teach parameters — let them
meet it. In `ball.gd`, `func serve(to_the_left: bool) -> void:` and delete the
`randf() < 0.5` line. In `main.gd`: `var serve_left := true` at the top; `$Ball.serve(serve_left)`
in `start_point()`; `serve_left = true` where player 2 scores and `false` where player 1 does.

**G — Computer opponent** (`player_2.gd`, whole script). The dead zone is the lesson:
without it the paddle jitters.

```gdscript
extends CharacterBody2D

var speed := 300.0


func _physics_process(_delta: float):
	velocity = Vector2.ZERO
	var ball_y: float = $"../Ball".position.y
	if ball_y < position.y - 15.0:
		velocity.y = -speed
	if ball_y > position.y + 15.0:
		velocity.y = speed
	move_and_slide()
```

Speed 300 is beatable; 500 is not. Ask them why.

**H — Gravity** (`ball.gd`, first thing after the `if not moving` check):
`direction.y += 0.8 * delta`.

**I — Two balls.** Duplicate `Ball` (Ctrl/Cmd + D → `Ball2`). Select both, Node panel →
Groups → add `balls`. In `main.gd` the two goal functions check
`if not body.is_in_group("balls"): return` instead of `body != $Ball`, and `start_point()`
and `point_scored()` become:

```gdscript
	for ball in get_tree().get_nodes_in_group("balls"):
		ball.serve()
```

(and `ball.stop()`). That `for` is a preview of session 6. It is fine to say so.

**Ball fix, 2026-09-18.** A paddle driven into the ball could pin it against the wall
(paddles don't collide with the ball, so the paddle overlaps it and the ball's movement is
cut to zero every frame). `ball.gd` now treats a hit on the paddle's top or bottom edge
separately: keep the vertical bounce, push toward the middle of the court, step clear of
the paddle, no speed-up. Face hits are unchanged. If someone still traps it, that is a bug
report — note what both paddles were doing.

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

## What's left for later sessions

Deliberately already written, in the order they're worth teaching:

| Session | File | Concept |
|---|---|---|
| Next | `ball.gd` — `serve()` and moving | vectors, direction, delta |
| Then | `ball.gd` — `move_and_collide` + `bounce()` | collisions and normals |
| Then | `main.gd` — score variables and the Labels | variables that remember, updating the UI |
| Then | `main.gd` — signals from the goal areas | signals: "tell me when this happens" |
| Then | `main.gd` — win condition and restart | `if`, comparisons, game state |
| Anytime | the `sounds/` folder | AudioStreamPlayer, and making your own noises |
