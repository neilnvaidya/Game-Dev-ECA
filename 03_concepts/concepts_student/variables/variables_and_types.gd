extends Node2D

# ============================================
#  VARIABLES AND TYPES
#  Change a value below, press F5, watch what changes.
# ============================================

var ball_speed := 500.0            # float
var number_of_balls := 3           # int
var ball_size := 1.0               # float
var ball_colour := Color.RED       # Color
var player_name := "Neil"          # String
var bouncy := true                 # bool
var gravity := 0.0                # float  (try 300.0)


# --------------------------------------------
#  Everything below makes the demo work.
#  You don't need to change it.
# --------------------------------------------

# The variables shown in the panel on the right, in this order.
const SHOWN := ["ball_speed", "number_of_balls", "ball_size", "ball_colour", "player_name", "bouncy", "gravity"]

const ARENA_SIZE := Vector2(800, 600)

var balls: Array[ColorRect] = []
var velocities: Array[Vector2] = []


func _ready():
	make_balls(number_of_balls)
	$Panel/Column/Greeting.text = "Hello, " + player_name + "!"
	update_panel()


func _process(delta: float):
	move_balls(delta)
	update_panel()


func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")


# Make count squares, each one ball_size big and ball_colour coloured.
# count must be a whole number (an int) - you can't have half a ball.
func make_balls(count: int):
	var side := 40.0 * ball_size
	for i in range(count):
		var ball := ColorRect.new()
		ball.size = Vector2(side, side)
		ball.color = ball_colour
		ball.position = Vector2(
			randf_range(0.0, maxf(ARENA_SIZE.x - side, 0.0)),
			randf_range(0.0, maxf(ARENA_SIZE.y - side, 0.0)))
		$Arena.add_child(ball)
		balls.append(ball)
		# A random direction, travelling at ball_speed pixels per second.
		velocities.append(Vector2.from_angle(randf() * TAU) * ball_speed)


# Move every ball. bouncy decides what happens at the edge.
func move_balls(delta: float):
	for i in range(balls.size()):
		var ball := balls[i]
		# gravity pulls every ball down a little more each frame (0.0 = off).
		velocities[i].y += gravity * delta
		ball.position += velocities[i] * delta
		if bouncy:
			bounce_off_edges(ball, i)
		else:
			wrap_around(ball)


func bounce_off_edges(ball: ColorRect, i: int):
	var far := ARENA_SIZE - ball.size
	if ball.position.x < 0.0:
		ball.position.x = 0.0
		velocities[i].x = absf(velocities[i].x)
	elif ball.position.x > far.x:
		ball.position.x = far.x
		velocities[i].x = -absf(velocities[i].x)
	if ball.position.y < 0.0:
		ball.position.y = 0.0
		velocities[i].y = absf(velocities[i].y)
	elif ball.position.y > far.y:
		ball.position.y = far.y
		velocities[i].y = -absf(velocities[i].y)


func wrap_around(ball: ColorRect):
	if ball.position.x > ARENA_SIZE.x:
		ball.position.x = -ball.size.x
	elif ball.position.x < -ball.size.x:
		ball.position.x = ARENA_SIZE.x
	if ball.position.y > ARENA_SIZE.y:
		ball.position.y = -ball.size.y
	elif ball.position.y < -ball.size.y:
		ball.position.y = ARENA_SIZE.y


# The panel: one label per variable, showing name, value and type.
func update_panel():
	for i in range(SHOWN.size()):
		var variable_name: String = SHOWN[i]
		var value = get(variable_name)
		var label: Label = $Panel/Column/Variables.get_child(i)
		label.text = variable_name + "\n  " + show_value(value) + "   " + type_name(value)


# Strings get quotes, so "3" and 3 look different on screen.
func show_value(value) -> String:
	if value is String:
		return '"' + value + '"'
	return str(value)


# Turn typeof() into the word you would write in code.
func type_name(value) -> String:
	match typeof(value):
		TYPE_INT:
			return "int"
		TYPE_FLOAT:
			return "float"
		TYPE_STRING:
			return "String"
		TYPE_BOOL:
			return "bool"
		TYPE_COLOR:
			return "Color"
		TYPE_VECTOR2:
			return "Vector2"
	return type_string(typeof(value))
