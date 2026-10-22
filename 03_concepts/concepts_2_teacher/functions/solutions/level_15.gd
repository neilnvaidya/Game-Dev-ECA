extends Robot


func run():
	while not is_wall_ahead():
		forward()
	say(steps_taken())
