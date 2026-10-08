extends Robot

var level = 28


func run():
	while not is_wall_ahead():
		forward()
