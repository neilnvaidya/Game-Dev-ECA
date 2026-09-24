# The Cookbook

**Game Dev ECA · team build · Godot 4.7**

Every recipe uses the node names in the kit. If you renamed a node, change the name in
the recipe. Copy the recipe, run it, *then* change it.

The kit's tree:

```
Main              (Node2D)        main.gd
 ├── Background   (ColorRect)
 ├── Player       (Area2D)        player.gd      ← instance of player.tscn
 ├── Things       (Node2D)                        ← spawned things go in here
 ├── SpawnTimer   (Timer)                         ← connected to _on_spawn_timer_timeout
 ├── PickupSound  (AudioStreamPlayer)
 ├── HurtSound    (AudioStreamPlayer)
 ├── WinSound     (AudioStreamPlayer)
 └── UI           (CanvasLayer)
      ├── ScoreLabel · LivesLabel · Message  (Label)

player.tscn  (Area2D)  player.gd   ColorRect + CollisionShape2D
thing.tscn   (Area2D)  thing.gd    ColorRect + CollisionShape2D
```

Actions in the Input Map: `left` `right` `up` `down` (A D W S and the arrows) and
`action` (SPACE). `ui_accept` is also SPACE.

Art is in `art/`, sounds in `sounds/`. To use a picture: select the node's `ColorRect`,
delete it, add a `Sprite2D`, drag the `.svg` into **Texture**.

---

## 1. Move with keys

*Node: `Player` · file: `player.gd`* — Catcher's basket, in four directions.

```gdscript
var speed := 400.0


func _process(delta: float):
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
	if Input.is_action_pressed("right"):
		position.x += speed * delta
	if Input.is_action_pressed("up"):
		position.y -= speed * delta
	if Input.is_action_pressed("down"):
		position.y += speed * delta
	position.x = clamp(position.x, 32, 1120)
	position.y = clamp(position.y, 32, 616)
```

Only left and right? Delete the `up` and `down` lines and the `position.y` clamp.

---

## 2. Move toward a point (chase the player)

*Node: a thing · file: `thing.gd`* — for enemies that hunt.

```gdscript
var speed := 150.0


func _process(delta: float):
	var target: Vector2 = $"/root/Main/Player".position
	var direction := (target - position).normalized()
	position += direction * speed * delta
```

`normalized()` makes the direction exactly 1 long, so speed stays speed.

---

## 3. Spawn from a timer

*Node: `Main` · file: `main.gd`* — Catcher's rain. `SpawnTimer` is already connected.

```gdscript
var thing_scene := preload("res://thing.tscn")


func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	$Things.add_child(thing)


func _on_spawn_timer_timeout():
	spawn_thing()
```

And in `thing.gd`, the thing must move and clean up:

```gdscript
func _process(delta: float):
	position.y += speed * delta
	if position.y > 700:
		queue_free()
```

---

## 4. Random position

Anywhere on screen:

```gdscript
	position = Vector2(randi_range(40, 1112), randi_range(100, 600))
```

From one of four sides (for Dodge):

```gdscript
func random_edge_position() -> Vector2:
	var side := randi_range(0, 3)
	if side == 0:
		return Vector2(randi_range(0, 1152), -40)      # top
	elif side == 1:
		return Vector2(randi_range(0, 1152), 690)      # bottom
	elif side == 2:
		return Vector2(-40, randi_range(0, 648))       # left
	return Vector2(1192, randi_range(0, 648))           # right
```

---

## 5. Score label

*File: `main.gd`*

```gdscript
var score := 0


func add_score(points: int):
	score += points
	$UI/ScoreLabel.text = "Score: " + str(score)
```

Call `add_score(1)` — or `add_score(10)` — whenever something good happens.

---

## 6. Catching and touching (signals between Player and things)

Select `Player` → **Node** tab → `area_entered` → connect to `Main`. Then:

```gdscript
func _on_player_area_entered(area):
	add_score(1)
	$PickupSound.play()
	area.queue_free()
```

Good things and bad things? Give `thing.gd` a variable `var is_bad := false`, set it at
random in `_ready()` (Catcher's bomb), and:

```gdscript
func _on_player_area_entered(area):
	if area.is_bad:
		lose_life()
	else:
		add_score(1)
	area.queue_free()
```

---

## 7. Lives and game over

*File: `main.gd`*

```gdscript
var lives := 3
var playing := true


func lose_life():
	lives -= 1
	$UI/LivesLabel.text = "Lives: " + str(lives)
	$HurtSound.play()
	if is_game_over():
		game_over()


func is_game_over() -> bool:
	return lives <= 0


func game_over():
	playing = false
	$SpawnTimer.stop()
	$UI/Message.text = "Game over!\nScore: %d\n\nPress SPACE to play again" % score
```

Anything that should stop when the game is over checks `if not playing: return` first.

---

## 8. Restart on SPACE

*File: `main.gd`*

```gdscript
func _process(_delta: float):
	if Input.is_action_just_pressed("ui_accept") and not playing:
		get_tree().reload_current_scene()
```

---

## 9. Countdown timer (survive for 30 seconds)

Add a `Timer` called `GameTimer` under `Main`: **Wait Time** 30, **One Shot** on,
**Autostart** on. Connect `timeout` to `Main`. Whack-a-mole's clock:

```gdscript
func _process(_delta: float):
	if not $GameTimer.is_stopped():
		$UI/Message.text = "Time: " + str(int($GameTimer.time_left))


func _on_game_timer_timeout():
	playing = false
	$SpawnTimer.stop()
	$WinSound.play()
	$UI/Message.text = "You survived!\nScore: %d\n\nPress SPACE to play again" % score
```

---

## 10. Play a sound

The kit has three players ready: `$PickupSound.play()`, `$HurtSound.play()`,
`$WinSound.play()`. For another sound, add an `AudioStreamPlayer` under `Main`, drag a
`.wav` from `sounds/` into **Stream**, and call `.play()` on it.

---

## 11. Scale up and down

Grow a little on every catch (the shrinking mole, backwards):

```gdscript
	$Player.scale *= 1.05
```

Random sizes for things, in `spawn_thing()` before `add_child`:

```gdscript
	var size := randf_range(0.5, 1.5)
	thing.scale = Vector2(size, size)
```

---

## 12. Get faster over time

Spawn faster on every catch (Catcher):

```gdscript
	$SpawnTimer.wait_time *= 0.97
```

Things fall faster the longer you play. In `main.gd`:

```gdscript
var thing_speed := 250.0


func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.speed = thing_speed
	thing.position = Vector2(randi_range(40, 1112), -40)
	$Things.add_child(thing)
	thing_speed += 5
```

---

## 13. Hide and show

```gdscript
	$UI/Message.hide()
	$UI/Message.show()
	$Player.visible = false
```

A thing that pops up, waits, and vanishes (Whack+): give it a `Timer` child called
`LifeTimer` (one shot, autostart, 1.5 s), connect `timeout` to the thing, and:

```gdscript
func _on_life_timer_timeout():
	queue_free()
```

---

## 14. Clickable things (Whack+)

Use a `TextureButton` instead of an `Area2D` for the thing (session 2's mole). In the
thing's own script, connect its `pressed` signal to itself:

```gdscript
func _on_pressed():
	$"/root/Main".add_score(1)
	queue_free()
```

---

## 15. Second player

Duplicate `Player` in the tree (Ctrl/Cmd + D), rename it `Player2`, and in
**Project → Project Settings → Input Map** add `p2_left`, `p2_right`, `p2_up`, `p2_down`
on the arrow keys. Give `Player2` a copy of `player.gd` with the action names changed.
(Pong, session 1.)

---

## 16. Title screen and start button

```gdscript
var playing := false


func _ready():
	$UI/Message.text = "MY GAME\n\nPress SPACE to start"
	$SpawnTimer.stop()


func _process(_delta: float):
	if Input.is_action_just_pressed("ui_accept") and not playing:
		start_game()


func start_game():
	playing = true
	$UI/Message.text = ""
	$SpawnTimer.start()
```

If you also use recipe 8, restart and start are the same key: reload the scene on game
over, and the title shows again.

---

## 17. Loops and arrays, when you need many at once

A row of things (Space Invaders):

```gdscript
func _ready():
	for i in range(8):
		var thing := thing_scene.instantiate()
		thing.position = Vector2(150 + i * 120, 120)
		$Things.add_child(thing)
```

Move everything in `Things` at once:

```gdscript
	for thing in $Things.get_children():
		thing.position.x += 16
```

How many are left: `$Things.get_child_count()`. None left: `$Things.get_child_count() == 0`.

---

## 18. A power-up that wears off

Something good happens, and five seconds later it un-happens. `await` pauses *this
function only*; the game keeps running.

```gdscript
func power_up():
	$Player.scale = Vector2(2, 1)          # twice as wide
	await get_tree().create_timer(5.0).timeout
	$Player.scale = Vector2(1, 1)          # back to normal
```

Call `power_up()` when the player touches a special thing. Works for speed, shields,
slow motion — change what the two lines set.

---

## 19. A thing that takes several hits (a boss)

In `thing.gd`:

```gdscript
var hits_left := 3


func hit():
	hits_left -= 1
	scale *= 0.8
	if hits_left <= 0:
		queue_free()
```

Whatever touches it calls `thing.hit()` (Space Invaders' bullet already does exactly
this). Give the boss `hits_left = 10`, everything else 1.

---

## 20. A high score that survives restarts

`reload_current_scene()` wipes every variable. A `static` variable belongs to the script,
not the scene, so it stays:

```gdscript
static var high_score := 0


func game_over():
	if score > high_score:
		high_score = score
	$UI/Message.text = "Game over!\nBest: %d\n\nPress SPACE" % high_score
```

It resets when the game is closed. Good enough for arcade day.

---

## When it breaks

| Red text says | It means |
|---|---|
| `Node not found: "..."` | A node name is spelt differently in the tree and in the code |
| `Invalid get index 'is_bad'` | The variable lives in a different script than you think |
| `previously freed instance` | You deleted something and then tried to use it |
| `Invalid operands "String" and "int"` | Wrap the number in `str()` |
| `Unindent does not match` | Tabs and spaces are mixed — select all, Ctrl/Cmd + I |
| Nothing happens on a signal | Look for the green icon next to the node; connect it |
