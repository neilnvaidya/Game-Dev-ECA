extends Robot

var level = 23


func run():
	forward(5)
	turn_right()
	forward(3)
	say(steps_taken())
