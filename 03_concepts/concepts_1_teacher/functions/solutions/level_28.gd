extends Robot


func run():
	climb(1)
	climb(2)
	climb(3)


func climb(width):
	turn_left()
	forward()
	turn_right()
	forward(width)
	paint()
