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


func say(words):
	model.say(str(words))


func is_wall_ahead():
	return model.is_wall_ahead()


func is_on_coin():
	return model.is_on_coin()


func is_on_star():
	return model.is_on_star()


func coins_collected():
	return model.coins_collected()


func steps_taken():
	return model.steps_taken()
