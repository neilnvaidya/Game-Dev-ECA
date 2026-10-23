extends Robot


func run():
	mountain()
	mountain()


func mountain():
	step_up()
	step_up()
	step_down()
	step_down()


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
