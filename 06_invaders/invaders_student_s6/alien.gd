extends Area2D

# ============================================
#  AN ALIEN
#  One of many. main.gd moves us all together.
# ============================================

# main.gd sets these two when it makes us.
var points := 10
var colour := Color.GREEN


func _ready():
	$ColorRect.color = colour


# 1. A bullet calls hit(). Tell the game:
#       func hit():
#           $"/root/Main".alien_hit(self)

