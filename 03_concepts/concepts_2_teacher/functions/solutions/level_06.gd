extends Robot


func run():
	forward(2)
	if is_clear():
		forward(2)


func is_clear():
	return not is_wall_ahead()
