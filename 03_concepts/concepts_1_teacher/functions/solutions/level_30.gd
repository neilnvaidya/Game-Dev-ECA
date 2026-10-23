extends Robot


func run():
	paint_step()
	paint_step()
	paint_step()
	paint_step()
	paint_step()
	paint_step()
	paint_step()


func paint_step():
	paint()
	if is_wall_ahead():
		turn_left()
	forward()
