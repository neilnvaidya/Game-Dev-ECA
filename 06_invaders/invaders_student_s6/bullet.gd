extends Area2D

# ============================================
#  A BULLET
#  Flies up. Deletes itself off the top.
# ============================================


# 1. var speed := 600.0



# 2. _process(delta): position.y -= speed * delta
#    and queue_free() when position.y < -20



# 3. We touched something. (Already connected.) If it knows how to be hit, hit it:
#       if area.has_method("hit"):
#           area.hit()
#           queue_free()
func _on_area_entered(area):
	pass
