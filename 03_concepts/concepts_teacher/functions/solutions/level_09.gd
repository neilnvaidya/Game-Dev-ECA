extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 9
#  (teacher copy only - paste over level_09/level_09_robot.gd)
# ============================================

var level := 9
var paint_colour := Color.SKY_BLUE


func run():
	for i in range(4):
		side()


# One side of the square: four cells, picking up as we go.
func side():
	for j in range(4):
		forward()
		pick_up()
	turn_right()
