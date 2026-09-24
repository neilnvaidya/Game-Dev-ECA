extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 13
#  (teacher copy only - paste over level_13/level_13_robot.gd)
# ============================================

var level := 13
var paint_colour := Color.SKY_BLUE


func run():
	for i in range(5):
		tooth()


# Step to the next tooth, climb it, take the coin, come back down, face east again.
func tooth():
	forward(2)
	turn_left()
	forward(3)
	pick_up()
	turn_left()
	turn_left()
	forward(3)
	turn_left()
