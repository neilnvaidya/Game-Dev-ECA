extends Robot


func run():
	while not is_wall_ahead():
		forward()
	turn_left()
	while not is_wall_ahead():
		forward()
