# Catcher III — Bombs, Lives, Game Over

Name: ______________________     Machine: ______

---

## What you are adding

One thing in five is a **bomb**. Catch it and you lose a life. Three lives. When they are
gone: game over, press SPACE to play again. And it gets faster.

---

## Part 1 — `falling_thing.gd`: some things are bombs

```gdscript
var is_bomb := false


func _ready():
	if randf() < 0.2:
		is_bomb = true
		$ColorRect.color = Color.BLACK
```

`_ready` runs **once**, when the copy appears. `randf()` is a random number from 0 to 1.

Run it. About one in five is black.

---

## Part 2 — `main.gd`

### Step 1 — lives

At the top: `var lives := 3`

A function that updates **both** labels:

```gdscript
func update_labels():
	$UI/ScoreLabel.text = "Score: " + str(score)
	$UI/LivesLabel.text = "Lives: " + str(lives)
```

Add `func _ready(): update_labels()` so the labels are right at the start.

### Step 2 — `if / else` when you catch something

```gdscript
func _on_basket_area_entered(area):
	if area.is_bomb:
		lives -= 1
	else:
		score += 1
	area.queue_free()
	update_labels()
```

Run it. Catch a bomb. Lives go down.

### Step 3 — a function that RETURNS an answer

```gdscript
func is_game_over() -> bool:
	return lives <= 0
```

`-> bool` means it promises to give back **true or false**. `return` gives it back.

### Step 4 — game over

```gdscript
func game_over():
	$SpawnTimer.stop()
	$UI/Message.text = "Game over!\nYou caught %d\n\nPress SPACE to play again" % score
```

and at the **end** of the catch function:

```gdscript
	if is_game_over():
		game_over()
```

### Step 5 — restart

```gdscript
func _process(_delta: float):
	if Input.is_action_just_pressed("ui_accept") and is_game_over():
		get_tree().reload_current_scene()
```

`and` — **both** must be true. Try `or` and see why that is wrong.

### Step 6 — it gets harder

In the catch function, before the game-over check:

```gdscript
	$SpawnTimer.wait_time *= 0.97
```

---

## Checklist ✅

- [ ] About one in five things is black
- [ ] A bomb costs a life, an apple scores
- [ ] Both labels update
- [ ] At 0 lives the message appears and things stop falling
- [ ] SPACE restarts — but only after game over
- [ ] It gets faster the longer you survive

---

## If it breaks

| Problem | Try this |
|---|---|
| Everything is a bomb | `randf() < 0.2` — a number between 0 and 1 |
| `Invalid get index 'is_bomb'` | `var is_bomb` belongs in `falling_thing.gd` |
| Lives never change | Check which lines are under `if` and which under `else` |
| Game over never shows | `lives <= 0`, and is `is_game_over()` actually called? |
| SPACE restarts in the middle of a game | `and`, not `or` |
| Things keep falling after game over | `$SpawnTimer.stop()` in `game_over()` |

---

## Finished early? Make it yours

*Tiers: **1** change a number · **2** write lines from a pattern you know · **3** design something new. Start anywhere.*

1. **[1]** One in three things a bomb. Or one in ten. Change `0.2`.
2. **[1]** Bombs fall faster than apples: set `fall_speed = 400.0` inside the bomb `if`.
3. **[2]** **A golden apple worth 10.** Roll once, `var roll := randf()`, then
   `if roll < 0.2:` bomb, `elif roll < 0.3:` golden, `else:` apple. Then the catch
   function needs an `elif` too.
4. **[2]** **Lives as hearts.** `♥♥♥` instead of `3`. A loop builds the string: for each life,
   add one `"♥"`.
5. **[3]** **Hard: restart without reloading.** Write `func start_game():` that sets score and
   lives back, clears the things, restarts the timer and clears the message. Call it from
   `_ready()` and from the SPACE check. Now nothing reloads; *you* reset the game.

I changed: _______________________________________________________

---

## Tournament

60 seconds. Highest score. Bombs cost a life — greedy players lose.

My best score: __________     Round 2 (my tuned version): __________
