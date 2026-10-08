extends Robot

var level = 29


func run():
	while not is_wall_ahead():
		forward()
	turn_left()
	while not is_wall_ahead():
		forward()
