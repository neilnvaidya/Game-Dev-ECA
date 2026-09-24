extends Area2D

# ============================================
#  A FALLING THING
#  This script runs on EVERY copy of the scene.
# ============================================


# 1. A variable at the top:
#       var fall_speed := 250.0



# 2. _process(delta): fall, and delete yourself when you are off the screen.
#       position.y += fall_speed * delta
#       if position.y > 700:
#           queue_free()

