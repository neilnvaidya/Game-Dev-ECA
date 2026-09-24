extends Area2D

# ============================================
#  AN ALIEN
#  One of many. The main script moves us all
#  together; we only know how to be hit.
# ============================================

var points := 10               # set by main.gd from its row
var colour := Color.GREEN      # set by main.gd from its row


func _ready():
	$ColorRect.color = colour


# A bullet calls this. Tell the game (the Main node at the top of the tree).
func hit():
	$"/root/Main".alien_hit(self)
