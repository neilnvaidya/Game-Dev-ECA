extends Node2D

# ============================================
#  THE GAME
#  Keeps the score, serves the ball, and
#  decides who has won.
# ============================================

const POINTS_TO_WIN := 5

var score_1 := 0
var score_2 := 0
var playing := false
var game_over := false


func _ready():
	update_scores()
	$UI/Message.text = "First to %d wins\n\nPress SPACE to start" % POINTS_TO_WIN


func _process(_delta: float):
	# SPACE (or Enter) starts a game, or restarts after someone wins.
	if Input.is_action_just_pressed("ui_accept"):
		if game_over:
			restart()
		elif not playing:
			start_point()


func start_point():
	playing = true
	$UI/Message.text = ""
	$Ball.serve()
	


# The ball went past Player 1, so Player 2 scores.
func _on_goal_left_body_entered(body: Node2D):
	if body != $Ball:
		return
	score_2 += 1
	point_scored()


# The ball went past Player 2, so Player 1 scores.
func _on_goal_right_body_entered(body: Node2D):
	if body != $Ball:
		return
	score_1 += 1
	point_scored()


func point_scored():
	playing = false
	$Ball.stop()
	$ScoreSound.play()
	update_scores()
	if score_1 >= POINTS_TO_WIN or score_2 >= POINTS_TO_WIN:
		game_over = true
		var winner := "Player 1" if score_1 > score_2 else "Player 2"
		$UI/Message.text = "%s wins!\n\nPress SPACE to play again" % winner
		return

	# Short pause, then serve the next ball.
	await get_tree().create_timer(1.0).timeout
	if not game_over:
		start_point()

	
func update_scores():
	$UI/Score1.text = str(score_1)
	$UI/Score2.text = str(score_2)


func restart():
	score_1 = 0
	score_2 = 0
	game_over = false
	update_scores()
	start_point()
