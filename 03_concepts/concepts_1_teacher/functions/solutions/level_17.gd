extends Robot

var level = 17


func run():
	forward(4)
	if is_wall_ahead():
		turn_right()
	forward(2)
