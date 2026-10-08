extends Robot

var level = 12


func run():
	for width in [3, 1, 5]:
		zig(width)


func zig(width):
	forward(width)
	turn_right()
	forward()
	turn_left()
