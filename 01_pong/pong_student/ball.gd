extends CharacterBody2D

# ============================================
#  THE BALL
#  It moves in a direction, and bounces off
#  anything it bumps into.
# ============================================

const START_SPEED := 420.0   # speed at the start of a point
const SPEED_UP := 25.0       # gets this much faster on every paddle hit
const MAX_SPEED := 950.0     # ...but never faster than this
const CENTRE := Vector2(576, 324)

var speed := START_SPEED
var direction := Vector2.ZERO
var moving := false


func _physics_process(delta: float) -> void:
	if not moving:
		return

	# Try to move. If we bump into something, "collision" holds the details.
	var collision := move_and_collide(direction * speed * delta,false, 0.08,true)
	if collision == null:
		return

	# Bounce: flip the direction off the surface we hit.
	direction = direction.bounce(collision.get_normal())

	var hit := collision.get_collider() as Node2D
	if hit != null and hit.is_in_group("paddles"):
		$HitSound.play()

		var normal := collision.get_normal()

		if absf(normal.y) > 0.5:
			# We hit the TOP or BOTTOM edge of the paddle. Keep the up/down bounce,
			# but push firmly toward the middle of the court so the ball can't get
			# squeezed between the paddle and the wall.
			var to_middle := -1.0 if hit.global_position.x > CENTRE.x else 1.0
			direction.x = maxf(absf(direction.x), 0.6) * to_middle
			direction = direction.normalized()
			# And step clear of the paddle right now. A paddle can be driven into
			# the ball (paddles don't collide with it), and a ball that starts a
			# frame overlapping something never gets to move.
			global_position.x = hit.global_position.x + to_middle * 26.0
			global_position.y = clampf(global_position.y, 20.0, 628.0)
		else:
			# We hit the FACE of the paddle: a proper return.
			speed = minf(speed + SPEED_UP, MAX_SPEED)

			# The normal points from the paddle to the ball, so this is "away".
			var away := signf(normal.x)
			if away == 0.0:
				away = 1.0

			# Hitting near the end of a paddle sends the ball off at an angle.
			var offset := (global_position.y - hit.global_position.y) / 55.0
			direction.y += offset * 0.6

			# Always leave the paddle going away from it, whatever we clipped.
			direction.x = maxf(absf(direction.x), 0.35) * away
			direction = direction.normalized()
	else:
		$WallSound.play()


# Put the ball back in the middle and send it off again.
func serve() -> void:
	position = CENTRE
	speed = START_SPEED
	var to_the_left: bool = randf() < 0.5
	var y := randf_range(-0.45, 0.45)
	direction = Vector2(-1.0 if to_the_left else 1.0, y).normalized()
	moving = true

# Freeze the ball in the middle.
func stop() -> void:
	moving = false
	position = CENTRE
