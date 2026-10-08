extends Robot

var level = 13


func run():
	while not is_wall_ahead():
		forward()
