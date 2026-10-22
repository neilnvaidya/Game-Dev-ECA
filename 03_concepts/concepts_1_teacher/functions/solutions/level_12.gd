extends Robot


func run():
	paint_line()
	turn_right()
	forward()
	forward()
	turn_left()
	paint_line()
	forward()
	forward()
	forward()
	turn_right()
	forward()


func paint_line():
	paint()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
