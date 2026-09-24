extends Area2D

# ============================================
#  THE BASKET
#  A = left      D = right    (or the arrow keys)
# ============================================

# How fast the basket moves, in pixels per second.
var speed := 400.0


# _process runs every frame. delta is how long the last frame took.
func _process(delta: float):
	# 1. Left key held? Move left. (speed * delta = the same speed on every computer)
	if Input.is_action_pressed("left"):
		position.x -= speed * delta

	# 2. Right key held? Move right.
	if Input.is_action_pressed("right"):
		position.x += speed * delta

	# 3. Don't leave the screen.
	position.x = clamp(position.x, 60, 1092)
