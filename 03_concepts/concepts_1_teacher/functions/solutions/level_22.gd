extends Robot

var level = 22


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
