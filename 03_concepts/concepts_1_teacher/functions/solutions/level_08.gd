extends Robot

var level = 8


func run():
	step_down()
	step_down()
	step_down()


func step_down():
	turn_right()
	forward()
	turn_left()
	forward()
