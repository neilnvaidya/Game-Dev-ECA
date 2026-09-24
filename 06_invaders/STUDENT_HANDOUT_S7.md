# Space Invaders II — A Whole Game

Name: ______________________     Machine: ______

Nothing new today. Every line is something you have already written once.

---

## Step 1 — turn at the edge, drop a row

In `_on_step_timer_timeout`, **after** the march loop:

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

Ask every alien a question. Remember if **any** said yes.

## Step 2 — lose

Inside that last loop:

```gdscript
			if alien.position.y > 540:
				game_over("The aliens landed!")
```

At the top: `var playing := true`. Then:

```gdscript
func game_over(reason: String):
	playing = false
	$StepTimer.stop()
	$UI/Message.text = reason + "\nScore: %d\n\nPress SPACE to play again" % score
```

And the **first line** of `_on_step_timer_timeout`: `if not playing: return`

## Step 3 — restart

```gdscript
func _process(_delta):
	if Input.is_action_just_pressed("ui_accept") and not playing:
		get_tree().reload_current_scene()
```

## Step 4 — win

```gdscript
func is_wave_cleared() -> bool:
	return aliens.is_empty()
```

Move the two loops out of `_ready()` into a new `func spawn_wave():` and call
`spawn_wave()` from `_ready()`. Then:

```gdscript
var wave := 1


func next_wave():
	wave += 1
	direction = 1
	$StepTimer.wait_time *= 0.8
	spawn_wave()
```

Last line of `alien_hit`: `if is_wave_cleared(): next_wave()`

Run it. Clear the wave. The next one is faster.

## Step 5 — extension: they shoot back

`BombTimer` is connected. `bomb.tscn` is ready. The bomb calls `ship_hit()` when it lands.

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

---

## Checklist ✅

- [ ] The block turns at the edge and drops
- [ ] It reaches the bottom: game over, SPACE restarts
- [ ] Clear the wave: a new, faster wave
- [ ] The wave number goes up
- [ ] (Extension) bombs fall and cost lives

---

## If it breaks

| Problem | Try this |
|---|---|
| Turns every step | `var at_edge := false` must be **inside** the function |
| Turns once then walks off | `direction *= -1`, with the `*` |
| Never game over | Is `> 540` inside the drop loop? |
| Keeps marching after game over | `if not playing: return` first |
| No next wave | Is `is_wave_cleared()` called at the end of `alien_hit`? |
| Bombs destroy aliens | The bomb checks `area.name == "Ship"` — leave it |

---

## Finished early? Make it yours

*Tiers: **1** change a number · **2** write lines from a pattern you know · **3** design something new. Start anywhere.*

1. **[1]** Bombs more often: `BombTimer` **Wait Time**. A faster march: `StepTimer`.
2. **[2]** **The march speeds up as they die** (the real Space Invaders did this). At the end of
   `alien_hit`: `$StepTimer.wait_time = 0.1 + 0.5 * aliens.size() / 24.0`
3. **[3]** **A mystery UFO.** A new scene `ufo.tscn` (an `Area2D` with a `hit()` function worth
   50), a `UfoTimer` every 10 seconds that spawns one at the top left, and it flies across.
   The bullet already knows how to hit it — why?
4. **[3]** **Hard: shields.** Four `Area2D` blocks above the ship. Each one has `hit()` (so
   bullets hurt it) and watches for bombs itself. It shrinks every hit and vanishes after
   four.

I changed: _______________________________________________________

---

## Tournament

Highest **wave**. Ties: highest score.

Wave: ______   Score: ______      Round 2 (my tuned version):  Wave: ______   Score: ______
