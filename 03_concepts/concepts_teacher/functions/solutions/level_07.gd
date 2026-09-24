extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 7
#  (teacher copy only - paste over level_07/level_07_robot.gd)
# ============================================

var level := 7
var paint_colour := Color.SKY_BLUE


func run():
	forward()
	pick_up()
	forward()
	pick_up()
	forward()
	pick_up()
	forward()
	pick_up()
	forward()
	say(str(coins_collected()))
