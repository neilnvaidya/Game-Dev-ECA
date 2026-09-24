extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 12
#  (teacher copy only - paste over level_12/level_12_robot.gd)
# ============================================

var level := 12
var paint_colour := Color.SKY_BLUE


func run():
	letter_t()
	# From the bottom of the stem, up one row, east along the open row, down to the star.
	turn_left()
	turn_left()
	forward()
	turn_right()
	forward(7)
	turn_right()
	forward()


# A T: a bar of five along the top, then a stem of three down the middle.
func letter_t():
	for i in range(4):
		paint()
		forward()
	paint()
	turn_right()
	turn_right()
	forward(2)
	turn_left()
	for i in range(3):
		forward()
		paint()
