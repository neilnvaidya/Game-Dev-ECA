extends CharacterBody2D

# ============================================
#  PLAYER 2  -  the RIGHT paddle
#
#  Keys:   O = up        L = down
#  Action names:   "p2_up"      "p2_down"
# ============================================


#  Player 1's script is your example. This one works exactly the
#  same way - just with the OTHER two action names.


# 1. Make a variable called speed. Give it the value 500.0



# 2. Write _physics_process(_delta) so that the paddle:
#
#      a) starts every frame standing still   ->  velocity = Vector2.ZERO
#      b) moves UP    if "p2_up"   is pressed ->  velocity.y = -speed
#      c) moves DOWN  if "p2_down" is pressed ->  velocity.y = speed
#      d) actually moves                      ->  move_and_slide()
