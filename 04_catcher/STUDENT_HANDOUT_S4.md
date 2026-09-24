# Catcher II — Many Things Fall

Name: ______________________     Machine: ______

---

## Last week's problem

Two apples meant writing everything twice. A hundred apples? No.

**This week:** the apple becomes a **scene** — a template. A **Timer** makes a new copy
every second. Each copy runs its own script and deletes itself when it is done.

The template is already saved as `falling_thing.tscn`. Watch how it was made.

---

## Part 1 — `falling_thing.gd`  (double-click `falling_thing.tscn`, click **FallingThing**, scroll icon)

```gdscript
extends Area2D

var fall_speed := 250.0


func _process(delta: float):
	position.y += fall_speed * delta
	if position.y > 700:
		queue_free()
```

No `$Apple.` this time. This script **is** the apple. `queue_free()` deletes it.

---

## Part 2 — `main.gd`  (back in `main.tscn`)

### Step 1 — load the template once (top of the file)

```gdscript
var thing_scene := preload("res://falling_thing.tscn")
```

### Step 2 — a function that makes one copy

```gdscript
func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	add_child(thing)
```

Run it. Nothing happens. Why? **Nobody called it.**

### Step 3 — the Timer calls it

```gdscript
func _on_spawn_timer_timeout():
	spawn_thing()
```

Run it. Rain.

### Step 4 — clean up

1. In the tree, delete the **Apple** node.
2. In `main.gd`, delete `reset_apple()` and the two lines in `_process` that used it.
3. Change the catch function so it deletes the thing you caught:

```gdscript
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	area.queue_free()
```

`area` is **the thing that touched you**. Delete that one.

---

## Checklist ✅

- [ ] Things fall every second
- [ ] They disappear off the bottom (the game doesn't slow down after a minute)
- [ ] Catching one deletes it and scores
- [ ] The old `Apple` is gone and there is no red text

---

## If it breaks

| Problem | Try this |
|---|---|
| Nothing falls | Is `spawn_thing()` called inside `_on_spawn_timer_timeout()`? |
| One thing appears and freezes | Part 1 goes in `falling_thing.gd`, not `main.gd` |
| `Nonexistent function 'instantiate'` | Preload the `.tscn`, not the `.gd` |
| `Node not found: "Apple"` | Old `$Apple` code is still there — delete it |
| Catching deletes the basket | It must be `area.queue_free()` |

---

## Finished early? Make it yours

*Tiers: **1** change a number · **2** write lines from a pattern you know · **3** design something new. Start anywhere.*

1. **[1]** Faster rain: click **SpawnTimer**, change **Wait Time**.
2. **[2]** Rain that speeds up: `$SpawnTimer.wait_time *= 0.95` in the catch function.
3. **[2]** **Big and small things.** Give your function a parameter:

```gdscript
func spawn_thing(size: float):
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	thing.scale = Vector2(size, size)
	add_child(thing)
```

   and call it with `spawn_thing(randf_range(0.5, 2.0))`.

4. **[2]** Random colours: in `falling_thing.gd`, add
   `func _ready(): $ColorRect.color = Color(randf(), randf(), randf())`
5. **[3]** Things that drift sideways.
6. **[2]** Things that **spin** as they fall: `rotation += 2.0 * delta` in `falling_thing.gd`.
7. **[3]** **A second scene.** Save a copy of `falling_thing.tscn` as `bomb.tscn`, make it black,
   `preload` it too, and spawn one every fifth thing. Next week we do this properly.

I changed: _______________________________________________________
