extends Node2D

# ============================================
#  CATCHER  (session 5: lives and game over)
#  Bombs cost a life. Three lives. It gets faster.
# ============================================

var thing_scene := preload("res://falling_thing.tscn")

var score := 0


# Make one new falling thing at a random x, just above the screen.
func spawn_thing():
	var thing := thing_scene.instantiate()
	thing.position = Vector2(randi_range(40, 1112), -40)
	add_child(thing)


# The SpawnTimer TELLS us it is time for another one.
func _on_spawn_timer_timeout():
	spawn_thing()


# The Basket TELLS us something touched it.
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	area.queue_free()


# ---- session 5 starts here ----

# 1. var lives := 3  at the top. Show it:  $UI/LivesLabel.text = "Lives: " + str(lives)

# 2. In _on_basket_area_entered:  if area.is_bomb: lives -= 1   else: score += 1

# 3. A function that RETURNS an answer:
#       func is_game_over() -> bool:
#           return lives <= 0

# 4. func game_over():  stop $SpawnTimer, put a message on $UI/Message

# 5. In _process(_delta):
#       if Input.is_action_just_pressed("ui_accept") and is_game_over():
#           get_tree().reload_current_scene()

# 6. Faster every catch:  $SpawnTimer.wait_time *= 0.97
