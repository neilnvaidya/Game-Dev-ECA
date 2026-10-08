extends Robot

var level = 22


func run():
	leg(9)
	leg(3)
	leg(8)
	leg(2)
	forward(6)


func leg(length):
	forward(length)
	turn_right()
