extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 3
#  (teacher copy only - paste over level_03/level_03_robot.gd)
# ============================================

var level := 3
var paint_colour := Color.SKY_BLUE


func run():
	step_up()
	step_up()
	step_up()


# One step of the staircase: up one, right one.
func step_up():
	turn_left()
	forward()
	turn_right()
	forward()
