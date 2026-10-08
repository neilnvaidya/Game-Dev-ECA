extends Robot

var level = 11
var paint_colour = Color.SKY_BLUE


func run():
	paint_line()
	forward()
	forward()
	forward()
	forward()
	forward()
	forward()
	turn_right()
	forward()
	forward()
	forward()


func paint_line():
	paint()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
