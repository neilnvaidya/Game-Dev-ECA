extends Robot

var level = 23
var paint_colour = Color.SKY_BLUE


func run():
	letter_t()
	turn_left()
	turn_left()
	forward()
	turn_right()
	forward(7)
	turn_right()
	forward()


func letter_t():
	paint()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
	turn_right()
	turn_right()
	forward(2)
	turn_left()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
