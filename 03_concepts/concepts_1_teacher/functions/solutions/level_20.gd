extends Robot


func run():
	up(2)
	up(3)
	up(1)


func up(width):
	forward(width)
	turn_left()
	forward()
	turn_right()
