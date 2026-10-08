extends Robot

var level = 21


func run():
	zig(3)
	zig(1)
	zig(5)


func zig(width):
	forward(width)
	turn_right()
	forward()
	turn_left()
