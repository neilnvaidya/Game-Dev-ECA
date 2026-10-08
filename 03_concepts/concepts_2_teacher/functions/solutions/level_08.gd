extends Robot

var level = 8


func run():
	for i in range(4):
		step_up()


func step_up():
	turn_left()
	forward()
	turn_right()
	forward()
