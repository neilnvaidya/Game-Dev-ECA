extends Node2D


func grow_head():
	$Head.scale += Vector2(0.1, 0.1)


func shrink_head():
	$Head.scale -= Vector2(0.1, 0.1)


func spin_head():
	$Head.rotation += 0.3


func wave():
	$RightArm.rotation -= 0.5


func jump():
	position.y -= 40


func land():
	position.y = 0


func tip_hat():
	$Head/Hat.rotation -= 0.3


func rainbow():
	$Body.color = Color(randf(), randf(), randf())


func hide_hat():
	$Head/Hat.visible = false


func show_hat():
	$Head/Hat.visible = true


func move(steps):
	position.x += steps
