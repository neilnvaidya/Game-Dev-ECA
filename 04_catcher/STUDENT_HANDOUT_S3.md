# Catcher I — Move and Catch

Name: ______________________     Machine: ______

---

## What you have

A basket, one apple, a score. **Nothing moves yet.** Two scripts to write.

| Key | Does |
|---|---|
| `A` or `←` | basket left |
| `D` or `→` | basket right |

Press **F5** to play. Press **Escape** to stop.

---

## Part 1 — `basket.gd`  (click **Basket**, then the scroll icon 📜)

```gdscript
extends Area2D

var speed := 400.0


func _process(delta: float):
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
	if Input.is_action_pressed("right"):
		position.x += speed * delta
	position.x = clamp(position.x, 60, 1092)
```

**Run it after the first `if`.** Then add the second. Then add `clamp`.

### What is `delta`?

How long the last frame took. A tiny slice of a second. Speed × delta = how far to move
*this frame*. Take out `* delta` and see what happens.

---

## Part 2 — `main.gd`  (click **Main**, then the scroll icon)

### Step 1 — the apple falls

```gdscript
var fall_speed := 250.0
var score := 0


func _process(delta: float):
	$Apple.position.y += fall_speed * delta
```

Run it. Where did the apple go?

### Step 2 — bring it back: your first function

```gdscript
func reset_apple():
	$Apple.position = Vector2(randi_range(40, 1112), -40)
```

and add this to the **end** of `_process`:

```gdscript
	if $Apple.position.y > 700:
		reset_apple()
```

Run it. `func` **defines** a new word. Writing `reset_apple()` **calls** it.

### Step 3 — catch it

The Basket already tells `Main` when something touches it. Fill in the function that is
waiting for you:

```gdscript
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	reset_apple()
```

Run it. Catch apples. That is a game.

---

## Checklist ✅

- [ ] Basket moves left and right
- [ ] Basket stops at the edges
- [ ] The apple falls
- [ ] The apple comes back at the top in a new place
- [ ] Catching it adds to the score
- [ ] I beat someone's score

---

## If it breaks

**Read the red text at the bottom.** It tells you the line.

| Problem | Try this |
|---|---|
| Basket doesn't move | Is the code inside `_process`? Is it indented with Tab? |
| Basket jumps across the screen | You forgot `* delta` |
| `Node not found: "Apple"` | Capital A, no s |
| Apple falls once and never returns | Check `> 700` and that `reset_apple()` is called |
| `Invalid operands "String" and "int"` | You need `str(score)` |
| Score stays 0 | The label is `$UI/ScoreLabel` — with the `UI/` |

---

## Finished early? Make it yours

*Tiers: **1** change a number · **2** write lines from a pattern you know · **3** design something new. Start anywhere.*

1. **[1]** Faster basket. Faster apple.
2. **[1]** A wider basket (change the picture **and** the collision shape).
3. **[2]** Apple gets faster every catch: `fall_speed += 20` in the catch function.
4. **[1]** 10 points a catch.
5. **[3]** **Hard:** a second apple. Duplicate the node, call it `Apple2`. How many lines did you
   have to write twice? Remember that number for next week.
6. **[2]** **Count the misses.** When the apple falls past the bottom, that is a miss. A new
   variable, `+= 1`, show it in the Message label. Next week we turn misses into lives.
7. **[2]** **Wrap around.** Off the left edge, the basket appears on the right. Replace the
   `clamp` line with two `if`s.

I changed: _______________________________________________________
