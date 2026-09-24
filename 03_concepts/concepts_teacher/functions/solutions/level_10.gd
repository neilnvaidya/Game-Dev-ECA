extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 10
#  (teacher copy only - paste over level_10/level_10_robot.gd)
# ============================================

var level := 10
var paint_colour := Color.SKY_BLUE


func run():
	while not is_wall_ahead():
		forward()
