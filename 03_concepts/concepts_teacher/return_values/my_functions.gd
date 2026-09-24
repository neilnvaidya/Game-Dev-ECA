extends Node

# ============================================
#  RETURN VALUES
#  Each function must RETURN the right answer.
#  Press SPACE to run the tests.
# ============================================

# Returns double the number.
func double(x: int) -> int:
	return x * 2


# Returns the sum of two numbers.
func add(a: int, b: int) -> int:
	return a + b


# Returns true if n is bigger than 100.
func is_big(n: int) -> bool:
	return n > 100


# Returns a greeting for the name.
func greet(name: String) -> String:
	return "Hello, " + name + "!"


# Returns whichever of the two is bigger.
func bigger(a: int, b: int) -> int:
	if a > b:
		return a
	return b


# Returns a random position on screen.  (Whack-a-mole needed exactly this.)
func random_spot() -> Vector2:
	return Vector2(randi_range(40, 980), randi_range(120, 480))


# ---------- Bonus (optional) ----------

# Returns true if n is even.
func is_even(n: int) -> bool:
	return n % 2 == 0


# Returns "+" for a positive number, "-" for a negative one, "0" for zero.
func sign_of(n: int) -> String:
	if n > 0:
		return "+"
	elif n < 0:
		return "-"
	return "0"
