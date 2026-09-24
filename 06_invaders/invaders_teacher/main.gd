extends Node2D

# ============================================
#  SPACE INVADERS
#  Rows of aliens march across and down.
#  Shoot them all before they reach you.
# ============================================

var alien_scene := preload("res://alien.tscn")
var bomb_scene := preload("res://bomb.tscn")

# The grid. Row 0 is the top row.
const ROWS := 3
const COLUMNS := 8
var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]     # one per row
var row_points := [30, 20, 10]                                 # one per row

# Every alien that is still alive, in one list.
var aliens := []

var direction := 1        # 1 = marching right, -1 = marching left
var step := 16            # pixels sideways per step
var drop := 32            # pixels down when the block reaches an edge
var score := 0
var lives := 3
var wave := 1
var playing := true


func _ready():
	spawn_wave()
	update_labels()


func _process(_delta: float):
	# SPACE restarts, but only after the game is over.
	if Input.is_action_just_pressed("ui_accept") and not playing:
		get_tree().reload_current_scene()


# ---------- building the grid ----------

# Two loops: one for the rows, and inside it one for the columns.
func spawn_wave():
	for row in range(ROWS):
		for col in range(COLUMNS):
			spawn_alien(col, row)


# Make one alien for column col of row row.
func spawn_alien(col: int, row: int):
	var alien := alien_scene.instantiate()
	alien.position = Vector2(200 + col * 96, 100 + row * 64)
	alien.colour = row_colours[row]
	alien.points = row_points[row]
	$Aliens.add_child(alien)
	aliens.append(alien)


# ---------- marching ----------

# The StepTimer TELLS us it is time for the block to move.
func _on_step_timer_timeout():
	if not playing:
		return

	# 1. Every alien takes one step sideways.
	for alien in aliens:
		alien.position.x += step * direction

	# 2. Is any alien at an edge?
	var at_edge := false
	for alien in aliens:
		if alien.position.x < 40 or alien.position.x > 1112:
			at_edge = true

	# 3. If so, turn around and everyone drops one row.
	if at_edge:
		direction *= -1
		for alien in aliens:
			alien.position.y += drop
			if alien.position.y > 540:
				game_over("The aliens landed!")


# The BombTimer TELLS us an alien should drop a bomb.
func _on_bomb_timer_timeout():
	if not playing or aliens.is_empty():
		return
	var shooter = aliens.pick_random()
	var bomb := bomb_scene.instantiate()
	bomb.position = shooter.position + Vector2(0, 24)
	$Bombs.add_child(bomb)


# ---------- hits ----------

# An alien TELLS us a bullet got it.
func alien_hit(alien):
	score += alien.points
	aliens.erase(alien)
	alien.queue_free()
	update_labels()
	if is_wave_cleared():
		next_wave()


# A bomb TELLS us it reached the ship.
func ship_hit():
	if not playing:
		return
	lives -= 1
	update_labels()
	if lives <= 0:
		game_over("Your ship is gone!")


# Returns true when the list is empty.
func is_wave_cleared() -> bool:
	return aliens.is_empty()


func next_wave():
	wave += 1
	direction = 1
	$StepTimer.wait_time *= 0.8       # each wave marches faster
	$UI/Message.text = "Wave %d" % wave
	spawn_wave()
	await get_tree().create_timer(1.5).timeout
	if playing:
		$UI/Message.text = ""


func game_over(reason: String):
	playing = false
	$StepTimer.stop()
	$BombTimer.stop()
	$UI/Message.text = reason + "\nScore: %d\n\nPress SPACE to play again" % score


func update_labels():
	$UI/ScoreLabel.text = "Score: " + str(score)
	$UI/LivesLabel.text = "Lives: " + str(lives)
