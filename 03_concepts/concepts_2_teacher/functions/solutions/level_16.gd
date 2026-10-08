extends Robot

var level = 16


func run():
	for length in [9, 3, 8, 2]:
		leg(length)
	forward(6)


func leg(length):
	forward(length)
	turn_right()
