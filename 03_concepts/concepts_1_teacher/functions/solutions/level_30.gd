extends Robot

var level = 30


func run():
	while not is_wall_ahead():
		forward()
	say(steps_taken())
