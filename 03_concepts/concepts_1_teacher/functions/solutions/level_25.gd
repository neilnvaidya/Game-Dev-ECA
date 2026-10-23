extends Robot


func run():
	careful_step()
	careful_step()
	careful_step()
	careful_step()
	careful_step()
	careful_step()


func careful_step():
	if is_wall_ahead():
		turn_left()
	forward()
