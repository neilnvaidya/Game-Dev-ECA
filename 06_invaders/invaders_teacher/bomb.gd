extends Area2D

# ============================================
#  AN ALIEN BOMB
#  Falls. Only the ship minds.
# ============================================

var speed := 300.0


func _process(delta: float):
	position.y += speed * delta
	if position.y > 700:
		queue_free()


func _on_area_entered(area: Area2D):
	if area.name == "Ship":
		$"/root/Main".ship_hit()
		queue_free()
