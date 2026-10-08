extends Robot

var level = 10


func run():
	while not is_wall_ahead():
		forward()
