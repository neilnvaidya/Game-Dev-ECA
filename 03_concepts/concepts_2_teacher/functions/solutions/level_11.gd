extends Robot

var level = 11


func run():
	for width in [2, 3, 1]:
		up(width)


func up(width):
	forward(width)
	turn_left()
	forward()
	turn_right()
