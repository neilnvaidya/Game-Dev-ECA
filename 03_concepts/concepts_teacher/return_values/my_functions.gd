extends Node


func double(x):
	return x * 2


func add(a, b):
	return a + b


func is_big(n):
	return n > 100


func greet(name):
	return "Hello, " + name + "!"


func bigger(a, b):
	if a > b:
		return a
	return b


func random_spot():
	return Vector2(randi_range(40, 980), randi_range(120, 480))


func is_even(n):
	return n % 2 == 0


func sign_of(n):
	if n > 0:
		return "+"
	elif n < 0:
		return "-"
	return "0"
