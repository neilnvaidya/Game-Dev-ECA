class_name Robot
extends RobotEngine


func forward(steps = 1):
	model.forward(steps)


func turn_left():
	model.turn_left()


func turn_right():
	model.turn_right()


func paint():
	model.paint()


func pick_up():
	model.pick_up()


func is_wall_ahead():
	return model.is_wall_ahead()
