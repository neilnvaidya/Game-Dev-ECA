extends Robot


func run():
	forward(2)
	if is_wall_ahead():
		turn_left()
	forward(3)
