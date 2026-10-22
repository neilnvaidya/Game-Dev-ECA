extends Control


func _on_first_steps_pressed():
	get_tree().change_scene_to_file("res://first_steps/first_steps.tscn")


func _on_variables_pressed():
	get_tree().change_scene_to_file("res://variables/variables_and_types.tscn")


func _on_assignment_pressed():
	get_tree().change_scene_to_file("res://variables/assignment_and_scope.tscn")


func _on_functions_pressed():
	get_tree().change_scene_to_file("res://robot.tscn")


func _on_puppet_pressed():
	get_tree().change_scene_to_file("res://puppet/puppet.tscn")
