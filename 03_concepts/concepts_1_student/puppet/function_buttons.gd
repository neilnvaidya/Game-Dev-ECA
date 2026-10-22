# Engine script - students never edit this.
# Makes one button for every function in the parent's script (my_puppet.gd).
# Re-checks twice a second, so new functions show up after you save.
extends CanvasLayer

@onready var puppet: Node = get_parent()
@onready var list: VBoxContainer = $Panel/Scroll/List
@onready var empty_message: Label = $Panel/Empty

var mono := SystemFont.new()
var shown_names: Array[String] = []


func _ready() -> void:
	mono.font_names = PackedStringArray(["Menlo", "Consolas", "DejaVu Sans Mono", "Liberation Mono", "monospace"])
	$Panel/StartAgain.pressed.connect(func(): get_tree().reload_current_scene())
	var timer := Timer.new()
	timer.wait_time = 0.5
	timer.timeout.connect(refresh)
	add_child(timer)
	timer.start()
	refresh()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")


# Returns [{name, needs_args}] for every function the student wrote.
func find_functions() -> Array:
	var found := []
	var script: Script = puppet.get_script()
	if script == null:
		return found
	for method in script.get_script_method_list():
		var method_name: String = method.name
		if method_name.begins_with("_") or method_name.begins_with("@"):
			continue
		var needs_args: bool = method.args.size() > method.default_args.size()
		found.append({"name": method_name, "needs_args": needs_args})
	return found


func refresh() -> void:
	var functions := find_functions()
	var names: Array[String] = []
	for f in functions:
		names.append(f.name + ("(...)" if f.needs_args else ""))
	if names == shown_names:
		return
	shown_names = names

	for child in list.get_children():
		child.queue_free()
	for f in functions:
		list.add_child(make_button(f.name, f.needs_args))
	empty_message.visible = functions.is_empty()


func make_button(method_name: String, needs_args: bool) -> Button:
	var button := Button.new()
	button.focus_mode = Control.FOCUS_NONE
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.custom_minimum_size = Vector2(0, 38)
	button.clip_text = true
	button.add_theme_stylebox_override("normal", box(Color(0.2, 0.23, 0.32)))
	button.add_theme_stylebox_override("hover", box(Color(0.27, 0.31, 0.43)))
	button.add_theme_stylebox_override("pressed", box(Color(0.4, 0.78, 1, 0.5)))
	button.add_theme_stylebox_override("disabled", box(Color(1, 1, 1, 0.04)))
	button.add_theme_font_override("font", mono)
	button.add_theme_font_size_override("font_size", 18)
	if needs_args:
		button.text = method_name + "(...)  needs a number"
		button.add_theme_font_size_override("font_size", 14)
		button.disabled = true
	else:
		button.text = method_name
		button.pressed.connect(func(): puppet.call(method_name))
	return button


func box(colour: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = colour
	style.set_corner_radius_all(6)
	style.content_margin_left = 12
	return style
