extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 4
#  (teacher copy only - paste over level_04/level_04_robot.gd)
# ============================================

var level := 4
var paint_colour := Color.SKY_BLUE


func run():
	letter_l()
	forward()
	forward()
	forward()
	forward()
	forward()
	forward()
	forward()


# Paints an L: three cells down, then two cells across.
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
