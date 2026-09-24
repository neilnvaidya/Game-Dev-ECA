extends Area2D

# ============================================
#  A FALLING THING
#  Falls down the screen. Usually an apple.
#  This week: sometimes a bomb.
# ============================================

var fall_speed := 250.0


func _process(delta: float):
	position.y += fall_speed * delta
	if position.y > 700:
		queue_free()


# ---- session 5 starts here ----

# 1. A variable at the top:  var is_bomb := false

# 2. _ready() runs once, when this copy appears. Roll the dice:
#       func _ready():
#           if randf() < 0.2:
#               is_bomb = true
#               $ColorRect.color = Color.BLACK
