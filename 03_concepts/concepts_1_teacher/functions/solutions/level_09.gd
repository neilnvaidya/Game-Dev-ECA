extends Robot


func run():
	wide_step()
	wide_step()
	wide_step()


func wide_step():
	turn_left()
	forward()
	turn_right()
	forward()
	forward()
