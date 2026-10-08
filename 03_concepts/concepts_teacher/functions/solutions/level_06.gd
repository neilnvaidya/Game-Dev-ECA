extends Robot

var level = 6


func run():
	zig(2)
	zig(4)
	zig(3)


func zig(width):
	forward(width)
	turn_right()
	forward()
	turn_left()
