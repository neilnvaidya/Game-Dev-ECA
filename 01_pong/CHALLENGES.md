# Pong — Challenge Card

Name: ______________________

Both paddles work? Good. Now the game is yours. Pick anything. Tier 1 is a warm-up,
tier 2 changes how the game plays, tier 3 is new code nobody typed for you.

**Rules:** run after every change · read the red text · write down what you did.

---

## Tier 1 — change a number

1. Faster or slower paddle: change `500.0`.
2. Your paddle's colour: click the paddle's `ColorRect`, then the Color box on the right.
3. A taller paddle: the `ColorRect` offsets **and** the `CollisionShape2D` size. What you
   see and what you hit are two different things.
4. **Turbo:** double speed while Shift is held. One `if`, one `*=`.

---

## Tier 2 — edit the play

Every number below is a rule of the game. Change one, play a point, write what it did.

| Where | Line | It controls |
|---|---|---|
| `ball.gd` | `START_SPEED := 420.0` | how fast a point starts |
| `ball.gd` | `SPEED_UP := 25.0` | how much faster every return gets |
| `ball.gd` | `MAX_SPEED := 950.0` | the speed limit |
| `ball.gd` | `offset * 0.6` | how sharply the ends of the paddle angle the ball |
| `ball.gd` | `randf_range(-0.45, 0.45)` | how steep a serve can be |
| `main.gd` | `POINTS_TO_WIN := 5` | the length of a game |
| `main.gd` | `create_timer(1.0)` | the pause between points |
| the scene | `Player1` → `ColorRect` offsets and the paddle shape `size` | the paddle's size (the shape is shared by both paddles) |

Then design a **variant** and give it a name: *"Rocket Pong: starts at 800, no speed
limit, first to 3."* Write the numbers here:

_______________________________________________________________

---

## Tier 3 — write new code

The hint is the one line that matters. The rest you already know.

| | Challenge | The hint |
|---|---|---|
| A | **Dash.** Press D to jump 120 px in the direction you're moving, once a second. | `position.y += 120.0 * signf(velocity.y)` and a `dash_cooldown` variable that counts down by `delta` |
| B | **Spin.** A moving paddle bends the ball. | in `ball.gd`, on a paddle hit: `direction.y += hit.velocity.y / 2000.0` |
| C | **Power shot.** Hold Shift as you hit for a much faster return. | `Input.is_key_pressed(KEY_SHIFT)`, then `speed += 150.0` |
| D | **Rally counter.** Show how many returns this point has had, in the middle of the screen. | `var rally := 0`, `rally += 1` on a paddle hit, `$"../UI/Message".text = str(rally)`, back to 0 in `serve()` |
| E | **Win by two.** 5–4 is not over. | `and absi(score_1 - score_2) >= 2` |
| F | **Serve to the loser.** Whoever lost the point gets the next serve. | give `serve()` a parameter: `func serve(to_the_left: bool)` |
| G | **Computer opponent.** Player 2 plays itself. | `var ball_y: float = $"../Ball".position.y`, then move toward it, with a 15 px dead zone |
| H | **Gravity.** The ball is heavy and curves down. | `direction.y += 0.8 * delta` every frame |
| I | **Two balls.** Hard. Duplicate `Ball` (Ctrl/Cmd + D). | the goals must accept *any* ball: put both in a group `balls` and check `body.is_in_group("balls")` |

Order that works: A or B → C → D → E → F → G → H → I.

---

## Design your own rule

One sentence. What would make Pong more fun, or more unfair?

_______________________________________________________________

Which file does it live in? ______________   Did it work? ______

I changed: _______________________________________________________

_______________________________________________________________
