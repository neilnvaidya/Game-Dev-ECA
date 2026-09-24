# Space Invaders I — The Grid, the March, the Shot

Name: ______________________     Machine: ______

**24 aliens. You will not type 24 lines.** Loops do the repeating; an array remembers them.

| Key | Does |
|---|---|
| `A` / `D` or arrows | move |
| `SPACE` | shoot |

---

## Part 1 — `main.gd`

### Step 1 — the ingredients (top of the file)

```gdscript
var alien_scene := preload("res://alien.tscn")
var aliens := []
const ROWS := 3
const COLUMNS := 8
var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]
var row_points := [30, 20, 10]
var score := 0
```

`aliens` is an empty **array** — a list. `row_colours[0]` is red. Lists count from **0**.

### Step 2 — one alien

```gdscript
func spawn_alien(col: int, row: int):
	var alien := alien_scene.instantiate()
	alien.position = Vector2(200 + col * 96, 100 + row * 64)
	alien.colour = row_colours[row]
	alien.points = row_points[row]
	$Aliens.add_child(alien)
	aliens.append(alien)
```

Try it: `func _ready(): spawn_alien(0, 0)`. Run. Then `spawn_alien(3, 2)`. Run.

### Step 3 — the two loops

```gdscript
func _ready():
	for row in range(ROWS):
		for col in range(COLUMNS):
			spawn_alien(col, row)
```

Run it. **Change `COLUMNS` to 10.** Run. **Change `ROWS` to 4.** Run — and read the red
text. Why did that break? Put it back to 3.

### Step 4 — the march

At the top: `var direction := 1` and `var step := 16`. Then:

```gdscript
func _on_step_timer_timeout():
	for alien in aliens:
		alien.position.x += step * direction
```

`for alien in aliens` — *do this once for every alien in the list.*

---

## Part 2 — `ship.gd`

```gdscript
var bullet_scene := preload("res://bullet.tscn")
var speed := 400.0


func _process(delta: float):
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
	if Input.is_action_pressed("right"):
		position.x += speed * delta
	position.x = clamp(position.x, 40, 1112)

	if Input.is_action_just_pressed("shoot"):
		shoot()


func shoot():
	var bullet := bullet_scene.instantiate()
	bullet.position = position + Vector2(0, -24)
	$"/root/Main/Bullets".add_child(bullet)
```

---

## Part 3 — `bullet.gd`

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

`has_method("hit")` asks: *does this thing know how to be hit?*

---

## Part 4 — `alien.gd`, then back to `main.gd`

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

`erase` takes it out of the **list**. `queue_free` takes it out of the **game**. You need both.

---

## Checklist ✅

- [ ] 24 aliens in 3 colours
- [ ] They march to the right
- [ ] The ship moves and shoots
- [ ] A bullet removes an alien and scores 10, 20 or 30
- [ ] I changed `ROWS` to 4, read the error, and can say why it happened

---

## If it breaks

| Problem | Try this |
|---|---|
| One alien only | Are the two loops in `_ready()`? |
| Aliens in a diagonal | `spawn_alien(col, row)` — that order |
| `Out of bounds get index '3'` | The colour list has 3 things; `ROWS` must be 3 |
| Bullets go down | `position.y -=` |
| Bullet moves with the ship | `$"/root/Main/Bullets".add_child(bullet)` |
| `previously freed instance` | You forgot `aliens.erase(alien)` |

---

## Finished early? Make it yours

*Tiers: **1** change a number · **2** write lines from a pattern you know · **3** design something new. Start anywhere.*

1. **[1]** 10 columns. 4 rows (and a fourth colour and points).
2. **[1]** Faster march: click **StepTimer**, change **Wait Time**.
3. **[2]** Points per column: `alien.points = (col + 1) * 10`.
4. **[2]** A different colour pattern: `alien.colour = row_colours[col % 3]`. What does `%` do?
5. **[2]** **Staggered rows.** Odd rows shifted half a cell: `if row % 2 == 1: alien.position.x += 48`.
6. **[2]** **Points by row *and* column:** `alien.points = row_points[row] + col * 5`.
7. **[3]** **Hard: a reload time.** One shot every half second. A `can_shoot` variable, a
   `ReloadTimer` under the Ship (one shot, 0.5 s), and its `timeout` sets `can_shoot` back
   to true.

I changed: _______________________________________________________
