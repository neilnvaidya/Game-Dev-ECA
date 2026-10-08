extends Robot

var level = 6


func run():
	forward(3)
	if is_wall_ahead():
		turn_left()
	forward(2)
