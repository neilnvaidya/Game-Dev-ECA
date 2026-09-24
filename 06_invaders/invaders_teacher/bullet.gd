extends Area2D

# ============================================
#  A BULLET
#  Flies up. Hits whatever it touches that
#  knows how to be hit.
# ============================================

var speed := 600.0


func _process(delta: float):
	position.y -= speed * delta
	if position.y < -20:
		queue_free()


# We touched something. If it has a hit() function, call it.
func _on_area_entered(area: Area2D):
	if area.has_method("hit"):
		area.hit()
		queue_free()
