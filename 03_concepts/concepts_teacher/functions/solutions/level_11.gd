extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 11
#  (teacher copy only - paste over level_11/level_11_robot.gd)
# ============================================

var level := 11
var paint_colour := Color.SKY_BLUE


func run():
	for length in [9, 3, 8, 2]:
		leg(length)
	forward(6)


# One leg of the spiral: walk, then turn the corner.
func leg(length):
	forward(length)
	turn_right()
