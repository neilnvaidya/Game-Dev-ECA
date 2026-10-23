extends Robot


func run():
	valley()
	valley()


func valley():
	step_down()
	step_down()
	step_up()
	step_up()


func step_up():
	turn_left()
	forward()
	turn_right()
	forward()


func step_down():
	turn_right()
	forward()
	turn_left()
	forward()
