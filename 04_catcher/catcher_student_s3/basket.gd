extends Area2D

# ============================================
#  THE BASKET
#
#  Keys:   A = left      D = right   (or the arrow keys)
#  Action names:   "left"     "right"
# ============================================


# 1. Make a variable called speed. Give it the value 400.0



# 2. Write _process(delta) so that the basket:
#
#      a) moves LEFT  if "left"  is pressed  ->  position.x -= speed * delta
#      b) moves RIGHT if "right" is pressed  ->  position.x += speed * delta
#      c) stays on the screen                ->  position.x = clamp(position.x, 60, 1092)

