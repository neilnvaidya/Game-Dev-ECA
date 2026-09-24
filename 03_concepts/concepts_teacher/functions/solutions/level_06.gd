extends RobotEngine

# ============================================
#  FUNCTIONS - solution for level 6
#  (teacher copy only - paste over level_06/level_06_robot.gd)
# ============================================

var level := 6
var paint_colour := Color.SKY_BLUE


func run():
	zig(2)
	zig(4)
	zig(3)


# One zigzag: across by width, then down one.
func zig(width: int):
	forward(width)
	turn_right()
	forward()
	turn_left()
