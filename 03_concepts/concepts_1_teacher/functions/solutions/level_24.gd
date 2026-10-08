extends Robot

var level = 24


func run():
	forward()
	pick_up()
	forward()
	pick_up()
	forward()
	pick_up()
	turn_right()
	forward()
	pick_up()
	forward()
	pick_up()
	forward()
	say(coins_collected())
