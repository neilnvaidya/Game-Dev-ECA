extends Control


func _on_return_values_pressed():
	get_tree().change_scene_to_file("res://return_values/return_values.tscn")


func _on_loops_pressed():
	get_tree().change_scene_to_file("res://loops/loops_and_arrays.tscn")
