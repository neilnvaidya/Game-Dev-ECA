extends Robot


func run():
	forward(add(2, 3))
	turn_left()
	forward(add(1, 2))


func add(a, b):
	return a + b
