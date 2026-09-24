# Pong — Make the Paddles Move

Name: ______________________     Machine: ______

---

## What you have

The game is already built. The ball moves, it bounces, it keeps score, it even makes
noises. **One thing is missing: the paddles don't move.**

That's your job today.

| | Up | Down |
|---|---|---|
| **Player 1** — left, blue | `W` | `S` |
| **Player 2** — right, orange | `O` | `L` |

Press **SPACE** to start. First to **5** wins.

---

## How to open a script

In the **Scene** panel (top left), click **Player1**.
Then click the little **scroll icon** 📜 next to it. The code appears.

Press **F5** to play. Press **Escape** or close the window to stop.

---

## Part 1 — Player 1 (we do this together)

```gdscript
extends CharacterBody2D

# How fast the paddle moves.
var speed := 500.0


func _physics_process(_delta: float) -> void:
	# Start by standing still.
	velocity = Vector2.ZERO

	# Move up when W is held down.
	if Input.is_action_pressed("p1_up"):
		velocity.y = -speed

	# Move down when S is held down.
	if Input.is_action_pressed("p1_down"):
		velocity.y = speed

	# Actually move.
	move_and_slide()
```

### Why is UP negative?

On a computer screen, **y counts downwards**:

```
   y = 0     <- top of the screen
   y = 100
   y = 300
   y = 648   <- bottom of the screen
```

So to go **up**, y has to get **smaller**. That's why it's `-speed`.

---

## Part 2 — Player 2 (your turn)

Open **Player2** and write its script.

It is the **same shape** as Player 1. Only **two words** change:

- `"p1_up"` becomes `"p2_up"`
- `"p1_down"` becomes `"p2_down"`

Write it yourself — don't copy and paste. You'll remember it better.

---

## Checklist ✅

- [ ] Player 1's paddle moves up with W
- [ ] Player 1's paddle moves down with S
- [ ] Player 1's paddle **stops** when I let go
- [ ] Player 2's paddle moves up with O
- [ ] Player 2's paddle moves down with L
- [ ] Both paddles stop at the top and bottom walls
- [ ] I played a full game against someone and someone reached 5

---

## If it goes wrong

**Read the red writing at the bottom of the screen.** It tells you the line number.

| Problem | Try this |
|---|---|
| Paddle doesn't move | Did you write `move_and_slide()` at the end? |
| Paddle goes the wrong way | Up needs a **minus**: `-speed` |
| Paddle flies away and never stops | Add `velocity = Vector2.ZERO` as the first line |
| "Unindent does not match" | Use **Tab** to indent, not the space bar |
| Nothing happens when I press a key | Check the spelling: `p2_up`, all lowercase |
| Both keys move the same paddle | Player 2 must use `p2_`, not `p1_` |

---

## Finished early?

Take a **Challenge Card**. Tier 1 is four small changes to your paddle. Tier 2 lets you
change the rules of the game. Tier 3 is new code: a dash, spin, a computer opponent, two
balls. Start anywhere.

Write down anything you changed, so you can show it:

_______________________________________________________________

_______________________________________________________________
