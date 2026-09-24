extends Node2D

# ============================================
#  FIRST STEPS
#  1. Press F5. Watch the square.
#  2. Change the number after speed. Press F5.
# ============================================

var speed := 100.0
var square_colour := Color.ORANGE


# _ready runs ONCE, when the scene starts.
func _ready():
	$Square.color = square_colour
	# 3. Type this on the next line, press F5, then look at the Output panel at the bottom:
	print("hello")


# _process runs EVERY FRAME - about 60 times a second.
func _process(delta):
	$Square.position.x += speed * delta

	# Off the right edge? Come back in on the left.
	if $Square.position.x > 1152:
		$Square.position.x = -80

	# 4. Make it come back when it goes off the LEFT edge too.
	#    Look at the two lines above. What changes?
	if $Square.position.x < -80:
		$Square.position.x = 1152

	$UI/Info.text = "speed = " + str(speed)


func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
