extends Node2D

# ============================================
#  CATCHER  (session 3: one apple)
#  The basket moves. One apple falls. Catch it,
#  and it comes back at the top somewhere new.
# ============================================


# 1. Two variables at the top:
#       var fall_speed := 250.0
#       var score := 0



# 2. _process(delta): make the apple fall.
#       $Apple.position.y += fall_speed * delta
#    Then: if the apple goes past y = 700, call reset_apple()



# 3. Your first function. Put the apple back at the top, at a random x.
#       func reset_apple():
#           $Apple.position = Vector2(randi_range(40, 1112), -40)



# 4. The Basket TELLS us something touched it. (Already connected.)
#    Add one to score, show it on ScoreLabel, then reset_apple().
func _on_basket_area_entered(area):
	pass
