extends Node2D

var clicks = 0


func _on_button_pressed():
	clicks += 1
	$Label.text = str(clicks)
	$Button.text = "Ouch!"
	$Button.scale += Vector2(0.02, 0.02)
	$Button.position = Vector2(randi_range(40, 900), randi_range(120, 480))

	if clicks == 10:
		$Button.modulate = Color.GOLD

	if clicks == 50:
		$Label.text = "You win!"
