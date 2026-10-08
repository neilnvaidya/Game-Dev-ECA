extends Node2D

var score = 0


func _on_mole_pressed():
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	$Mole.position = Vector2(randi_range(40, 980), randi_range(120, 480))


func _on_game_timer_timeout():
	$Mole.hide()
	$UI/TimeLabel.text = "Time's up!"


func _process(_delta):
	if not $GameTimer.is_stopped():
		$UI/TimeLabel.text = "Time: " + str(int($GameTimer.time_left))
