extends Robot


func run():
	step_up()
	step_up()
	step_up()


func step_up():
	turn_left()
	forward()
	turn_right()
	forward()
