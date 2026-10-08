extends Robot

var level = 25


func run():
	for i in range(8):
		forward()
		pick_up()
	forward()
