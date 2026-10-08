extends Robot

var level = 6


func run():
	forward(2)
	if is_clear():
		forward(2)


func is_clear():
	return not is_wall_ahead()
