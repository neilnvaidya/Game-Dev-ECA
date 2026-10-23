extends Robot


func run():
	go(3)
	go(2)
	go(2)


func go(far):
	forward(far)
	if is_wall_ahead():
		turn_right()
