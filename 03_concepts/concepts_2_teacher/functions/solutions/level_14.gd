extends Robot

var level = 14


func run():
	while not is_wall_ahead():
		forward()
	turn_left()
	while not is_wall_ahead():
		forward()
