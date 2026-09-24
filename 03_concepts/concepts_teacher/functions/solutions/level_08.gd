extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 8
#  (teacher copy only - paste over level_08/level_08_robot.gd)
# ============================================

var level := 8
var paint_colour := Color.SKY_BLUE


func run():
	forward(3)
	if is_wall_ahead():
		turn_left()
	forward(2)
