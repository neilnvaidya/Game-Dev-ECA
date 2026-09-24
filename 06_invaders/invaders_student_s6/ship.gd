extends Area2D

# ============================================
#  THE SHIP
#  A / D or arrows = move      SPACE = shoot
#  Action names: "left"  "right"  "shoot"
# ============================================


# 1. Load the bullet scene once, and a speed:
#       var bullet_scene := preload("res://bullet.tscn")
#       var speed := 400.0



# 2. _process(delta): move exactly like the basket, clamp between 40 and 1112.
#    Then:  if Input.is_action_just_pressed("shoot"):  shoot()



# 3. A function that makes one bullet just above the ship:
#       func shoot():
#           var bullet := bullet_scene.instantiate()
#           bullet.position = position + Vector2(0, -24)
#           $"/root/Main/Bullets".add_child(bullet)

