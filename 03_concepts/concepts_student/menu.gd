extends Control

# ============================================
#  GDSCRIPT CONCEPTS
#  One scene per idea. Pick one.
#  ESC brings you back here from any scene.
# ============================================


func _on_first_steps_pressed():
	get_tree().change_scene_to_file("res://first_steps/first_steps.tscn")


func _on_variables_pressed():
	get_tree().change_scene_to_file("res://variables/variables_and_types.tscn")


func _on_assignment_pressed():
	get_tree().change_scene_to_file("res://variables/assignment_and_scope.tscn")


func _on_functions_pressed():
	get_tree().change_scene_to_file("res://functions/levels_menu.tscn")


func _on_return_values_pressed():
	get_tree().change_scene_to_file("res://return_values/return_values.tscn")


func _on_loops_pressed():
	get_tree().change_scene_to_file("res://loops/loops_and_arrays.tscn")
