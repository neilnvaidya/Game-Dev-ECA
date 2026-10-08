extends Robot

var level = 7


func run():
	for i in range(8):
		forward()
		pick_up()
	forward()
