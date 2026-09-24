extends Node2D

# ============================================
#  SPACE INVADERS  (session 7: a whole game)
#  Session 6 is done: the grid, the march, shooting.
#  Now: turn at the edges, drop, lose, win, restart.
# ============================================

var alien_scene := preload("res://alien.tscn")

const ROWS := 3
const COLUMNS := 8
var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]
var row_points := [30, 20, 10]

var aliens := []

var direction := 1
var step := 16
var score := 0


func _ready():
	for row in range(ROWS):
		for col in range(COLUMNS):
			spawn_alien(col, row)


func spawn_alien(col: int, row: int):
	var alien := alien_scene.instantiate()
	alien.position = Vector2(200 + col * 96, 100 + row * 64)
	alien.colour = row_colours[row]
	alien.points = row_points[row]
	$Aliens.add_child(alien)
	aliens.append(alien)


func _on_step_timer_timeout():
	for alien in aliens:
		alien.position.x += step * direction


func alien_hit(alien):
	score += alien.points
	aliens.erase(alien)
	alien.queue_free()
	$UI/ScoreLabel.text = "Score: " + str(score)


# ---- session 7 starts here ----

# 1. Turn at the edge. In _on_step_timer_timeout, after the march loop:
#       var at_edge := false
#       for alien in aliens:
#           if alien.position.x < 40 or alien.position.x > 1112:
#               at_edge = true
#       if at_edge:
#           direction *= -1
#           for alien in aliens:
#               alien.position.y += 32

# 2. Lose. Inside that last loop:  if alien.position.y > 540:  game_over("The aliens landed!")
#    Write game_over(reason):  playing = false, stop $StepTimer, put the message on $UI/Message.
#    You need  var playing := true  at the top, and  if not playing: return  at the start of the step.

# 3. Restart, exactly as Catcher:
#       func _process(_delta):
#           if Input.is_action_just_pressed("ui_accept") and not playing:
#               get_tree().reload_current_scene()

# 4. Win. A function that returns an answer, and a new wave:
#       func is_wave_cleared() -> bool:
#           return aliens.is_empty()
#    Move the two loops from _ready() into  func spawn_wave()  and call it from _ready().
#    At the end of alien_hit:  if is_wave_cleared():  next_wave()
#       func next_wave():
#           wave += 1
#           direction = 1
#           $StepTimer.wait_time *= 0.8
#           spawn_wave()

# 5. Extension - the aliens shoot back. The BombTimer TELLS us to drop one. (Already connected.)
#       var bomb_scene := preload("res://bomb.tscn")   at the top, then here:
#       var shooter = aliens.pick_random()
#       var bomb := bomb_scene.instantiate()
#       bomb.position = shooter.position + Vector2(0, 24)
#       $Bombs.add_child(bomb)
#    The bomb calls ship_hit() when it reaches the ship. You need  var lives := 3.
func _on_bomb_timer_timeout():
	pass


func ship_hit():
	pass
