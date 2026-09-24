extends Node2D

# ============================================
#  MY GAME  -  rename this!
#  Team: ______________________________
#  The cookbook has a recipe for every line
#  you will need. Copy the recipe, then change it.
# ============================================

var score := 0
var lives := 3


func _ready():
	$UI/ScoreLabel.text = "Score: " + str(score)
	$UI/LivesLabel.text = "Lives: " + str(lives)
	$UI/Message.text = ""


# The SpawnTimer TELLS us it is time for another thing. (Already connected.)
func _on_spawn_timer_timeout():
	pass
