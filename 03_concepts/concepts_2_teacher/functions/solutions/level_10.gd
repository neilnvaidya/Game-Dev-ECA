extends Robot

var level = 10


func run():
	for width in [2, 4, 3]:
		zig(width)


func zig(width):
	forward(width)
	turn_right()
	forward()
	turn_left()
