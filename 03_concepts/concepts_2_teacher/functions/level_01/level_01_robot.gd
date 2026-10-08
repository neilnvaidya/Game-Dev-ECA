extends Robot

var level = 1


func run():
	forward()
	pick_up()
	say(coins_collected())
