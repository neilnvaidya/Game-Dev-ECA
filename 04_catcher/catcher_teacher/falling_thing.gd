extends Area2D

# ============================================
#  A FALLING THING
#  Falls down the screen. Usually an apple.
#  Sometimes a bomb.
# ============================================

# How fast it falls, in pixels per second.
var fall_speed := 250.0

# Is this one a bomb? Decided once, when it appears.
var is_bomb := false


func _ready():
	# 1 in 5 things is a bomb. randf() gives a number from 0.0 to 1.0.
	if randf() < 0.2:
		is_bomb = true
		$ColorRect.color = Color.BLACK


func _process(delta: float):
	# Fall.
	position.y += fall_speed * delta

	# Off the bottom of the screen? Delete yourself.
	if position.y > 700:
		queue_free()
