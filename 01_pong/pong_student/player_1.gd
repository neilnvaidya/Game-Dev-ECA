extends CharacterBody2D

# ============================================
#  PLAYER 1  -  the LEFT paddle
#
#  Keys:   W = up        S = down
#  Action names:   "p1_up"      "p1_down"
# ============================================


# 1. Make a variable called speed. Give it the value 500.0



# 2. Write _physics_process(_delta) so that the paddle:
#
#      a) starts every frame standing still   ->  velocity = Vector2.ZERO
#      b) moves UP    if "p1_up"   is pressed ->  velocity.y = -speed
#      c) moves DOWN  if "p1_down" is pressed ->  velocity.y = speed
#      d) actually moves                      ->  move_and_slide()
