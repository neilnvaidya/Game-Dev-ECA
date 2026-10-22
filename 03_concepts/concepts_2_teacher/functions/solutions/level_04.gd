extends Robot


func run():
	forward(double(3))
	turn_right()
	forward(double(1))


func double(n):
	return n * 2
