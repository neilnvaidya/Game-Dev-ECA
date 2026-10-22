extends Robot


func run():
	for i in range(4):
		side()


func side():
	for j in range(4):
		forward()
		pick_up()
	turn_right()
