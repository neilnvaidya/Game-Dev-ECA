extends Node2D

# ============================================
#  SPACE INVADERS  (session 6)
#  Rows of aliens, made by loops, kept in an array.
# ============================================


# 1. At the top: the alien scene, the empty list, and the rows.
#       var alien_scene := preload("res://alien.tscn")
#       var aliens := []
#       const ROWS := 3
#       const COLUMNS := 8
#       var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]
#       var row_points := [30, 20, 10]
#       var score := 0



# 2. A function that makes ONE alien, for column col of row row.
#       func spawn_alien(col: int, row: int):
#           var alien := alien_scene.instantiate()
#           alien.position = Vector2(200 + col * 96, 100 + row * 64)
#           alien.colour = row_colours[row]
#           alien.points = row_points[row]
#           $Aliens.add_child(alien)
#           aliens.append(alien)



# 3. _ready(): two loops, one inside the other, call it 24 times.
#       for row in range(ROWS):
#           for col in range(COLUMNS):
#               spawn_alien(col, row)



# 4. Marching. Two variables at the top:  var direction := 1   and   var step := 16
#    The StepTimer TELLS us it is time to move. (Already connected.)
#       for alien in aliens:
#           alien.position.x += step * direction
func _on_step_timer_timeout():
	pass



# 5. An alien TELLS us a bullet got it. Remove it from the list and from the game.
#       score += alien.points
#       aliens.erase(alien)
#       alien.queue_free()
#       $UI/ScoreLabel.text = "Score: " + str(score)
func alien_hit(alien):
	pass
