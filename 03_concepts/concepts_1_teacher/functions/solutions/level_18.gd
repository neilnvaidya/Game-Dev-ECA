extends Robot

var level = 18


func run():
	forward(2)
	if is_wall_ahead():
		turn_left()
	forward(3)
