class_name Robot
extends RobotEngine


func forward(steps = 1):
	model.forward(steps)


func turn_left():
	model.turn_left()


func turn_right():
	model.turn_right()


func pick_up():
	model.pick_up()


func is_wall_ahead():
	return model.is_wall_ahead()


func say(words):
	if words == null:
		model.give_nothing("say")
	else:
		model.say(str(words))


func coins_collected():
	return model.coins_collected()


func steps_taken():
	return model.steps_taken()
