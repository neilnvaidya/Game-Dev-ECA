extends Robot

var level = 17


func run():
	for i in range(5):
		tooth()


func tooth():
	forward(2)
	turn_left()
	forward(3)
	pick_up()
	turn_left()
	turn_left()
	forward(3)
	turn_left()
