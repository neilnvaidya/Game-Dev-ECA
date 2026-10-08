extends Robot

var level = 24


func run():
	tooth()
	tooth()
	tooth()
	tooth()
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
