extends Node2D

# ============================================
#  CATCHER  (session 4: many things fall)
#  Last week: one apple. This week the apple
#  becomes a SCENE, and a Timer makes copies.
# ============================================

var fall_speed := 250.0
var score := 0


func _process(delta: float):
	$Apple.position.y += fall_speed * delta
	if $Apple.position.y > 700:
		reset_apple()


# Put the apple back at the top, at a random x.
func reset_apple():
	$Apple.position = Vector2(randi_range(40, 1112), -40)


# The Basket TELLS us something touched it.
func _on_basket_area_entered(area):
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	reset_apple()


# ---- session 4 starts here ----

# 1. At the top of the file, load the falling thing scene ONCE:
#       var thing_scene := preload("res://falling_thing.tscn")

# 2. A function that makes ONE new copy:
#       func spawn_thing():
#           var thing := thing_scene.instantiate()
#           thing.position = Vector2(randi_range(40, 1112), -40)
#           add_child(thing)

# 3. The SpawnTimer TELLS us it is time for another one. (Already connected.)
#    Call spawn_thing() in here.
func _on_spawn_timer_timeout():
	pass

# 4. Delete the Apple node from the tree, and delete reset_apple() and the
#    two lines in _process that used it. Change _on_basket_area_entered so it
#    does area.queue_free() instead of reset_apple().
