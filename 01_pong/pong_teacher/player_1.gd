extends CharacterBody2D

# ============================================
#  PLAYER 1  -  the LEFT paddle
#  W = move up      S = move down
# ============================================

# How fast the paddle moves, in pixels per second.
var speed := 500.0
	
	
# _physics_process runs about 60 times every second.
func _physics_process(_delta: float):
	# 1. Start by standing still.
	velocity = Vector2.ZERO

	# 2. Is the "up" key held down? Then move up.
	#    (up is a NEGATIVE y, because y grows downwards)
	if Input.is_action_pressed("p1_up"):
		velocity.y = -speed

	# 3. Is the "down" key held down? Then move down.
	if Input.is_action_pressed("p1_down"):
		velocity.y = speed

	# 4. Actually move, and stop at the walls.
	move_and_slide()
