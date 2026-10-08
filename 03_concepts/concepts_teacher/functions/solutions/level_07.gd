extends Robot

var level = 7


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
	say(coins_collected())
