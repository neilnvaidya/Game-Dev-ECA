extends Robot

var level = 10
var paint_colour = Color.SKY_BLUE


func run():
	letter_l()
	forward()
	forward()
	forward()
	forward()
	forward()
	forward()
	forward()


func letter_l():
	paint()
	turn_right()
	forward()
	paint()
	forward()
	paint()
	forward()
	paint()
	turn_left()
	forward()
	paint()
	forward()
	paint()
