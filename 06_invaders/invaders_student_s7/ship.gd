extends Area2D

# ============================================
#  THE SHIP
#  A / D or arrows = move      SPACE = shoot
# ============================================

# The bullet scene, loaded once, copied every shot.
var bullet_scene := preload("res://bullet.tscn")

var speed := 400.0


func _process(delta: float):
	# 1. Move, just like the basket.
	if Input.is_action_pressed("left"):
		position.x -= speed * delta
	if Input.is_action_pressed("right"):
		position.x += speed * delta
	position.x = clamp(position.x, 40, 1112)

	# 2. SPACE fires one bullet per press.
	if Input.is_action_just_pressed("shoot"):
		shoot()


# Make one bullet, just above the ship.
func shoot():
	var bullet := bullet_scene.instantiate()
	bullet.position = position + Vector2(0, -24)
	$"/root/Main/Bullets".add_child(bullet)
