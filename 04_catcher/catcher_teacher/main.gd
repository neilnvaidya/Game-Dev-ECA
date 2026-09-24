extends Node2D

# ============================================
#  CATCHER
#  Catch the apples. Avoid the bombs.
#  Three lives. It gets faster.
# ============================================

# The falling thing scene, loaded once, copied many times.
var thing_scene := preload("res://falling_thing.tscn")

var score := 0
var lives := 3


func _ready():
	update_labels()
	$UI/Message.text = ""


func _process(_delta: float):
	# SPACE restarts, but only after the game is over.
	if Input.is_action_just_pressed("ui_accept") and is_game_over():
		get_tree().reload_current_scene()


# Make one new falling thing at a random x, just above the screen.
func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	add_child(thing)


# The SpawnTimer TELLS us it is time for another one.
func _on_spawn_timer_timeout():
	spawn_thing()


# The Basket TELLS us something touched it.
func _on_basket_area_entered(area: Area2D):
	if is_game_over():
		return
	if area.is_bomb:
		lives -= 1
	else:
		score += 1
	area.queue_free()
	update_labels()

	if is_game_over():
		game_over()
		return

	# A little faster after every catch.
	$SpawnTimer.wait_time *= 0.97


# Returns true when there are no lives left.
func is_game_over() -> bool:
	return lives <= 0


func game_over():
	$SpawnTimer.stop()
	$UI/Message.text = "Game over!\nYou caught %d\n\nPress SPACE to play again" % score


func update_labels():
	$UI/ScoreLabel.text = "Score: " + str(score)
	$UI/LivesLabel.text = "Lives: " + str(lives)
