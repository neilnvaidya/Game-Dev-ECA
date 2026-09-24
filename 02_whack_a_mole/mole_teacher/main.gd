extends Node2D

# ============================================
#  WHACK-A-MOLE
#  Click the mole. It jumps somewhere new.
#  Get as many as you can in 30 seconds.
# ============================================

var score = 0


# The Mole button TELLS us it was clicked.
func _on_mole_pressed():
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	$Mole.position = Vector2(randi_range(40, 980), randi_range(120, 480))


# The GameTimer TELLS us the 30 seconds are up.
func _on_game_timer_timeout():
	$Mole.hide()
	$UI/TimeLabel.text = "Time's up!"


# Runs every frame - keeps the clock on the screen.
func _process(_delta):
	if not $GameTimer.is_stopped():
		$UI/TimeLabel.text = "Time: " + str(int($GameTimer.time_left))
