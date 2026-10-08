extends Node2D

var speed = 100.0
var square_colour = Color.ORANGE


# _ready runs once, when the scene starts.
func _ready():
	$Square.color = square_colour
	# print("hello")


# _process runs every frame, about 60 times a second.
func _process(delta):
	$Square.position.x += speed * delta

	if $Square.position.x > 1152:
		$Square.position.x = -80

	if $Square.position.x < -80:
		$Square.position.x = 1152

	$UI/Info.text = "speed = " + str(speed)


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
