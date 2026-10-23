class_name RobotModel
extends RefCounted

# ============================================
#  ROBOT MODEL
#  The robot's world with no pictures: where the
#  walls are, where the robot is, which way it
#  faces, and a list (the TRACE) of everything
#  it did. The engine replays the trace later.
#  Students never edit this file.
# ============================================

const COLUMNS := 12
const ROWS := 6
const MAX_EVENTS := 1000

# Facing is an index into this list. turn_right adds one, turn_left takes one away.
const DIRECTIONS: Array[Vector2i] = [
	Vector2i(1, 0),    # 0 east
	Vector2i(0, 1),    # 1 south
	Vector2i(-1, 0),   # 2 west
	Vector2i(0, -1),   # 3 north
]

var walls := {}            # Vector2i -> true
var coins := {}            # Vector2i -> true   (coins still on the floor)
var painted := {}          # Vector2i -> true
var star := Vector2i(-1, -1)
var start := Vector2i(1, 1)
var cell := Vector2i(1, 1)
var facing := 0            # east
var steps := 0
var collected := 0
var crashed := false
var overflow := false
var got_nothing := false
var nothing_from := ""
var trace: Array[Dictionary] = []


# Read a map: 6 strings of 12 characters.
#   #  wall      .  floor     S  start (facing east)
#   *  star      o  coin      @  start that is also the star
func load_map(rows: Array) -> void:
	walls.clear()
	coins.clear()
	painted.clear()
	trace.clear()
	star = Vector2i(-1, -1)
	steps = 0
	collected = 0
	crashed = false
	overflow = false
	got_nothing = false
	nothing_from = ""
	facing = 0
	assert(rows.size() == ROWS, "A map needs %d rows" % ROWS)
	for y in range(ROWS):
		var row: String = rows[y]
		assert(row.length() == COLUMNS, "Row %d needs %d characters" % [y, COLUMNS])
		for x in range(COLUMNS):
			var here := Vector2i(x, y)
			match row[x]:
				"#":
					walls[here] = true
				"S":
					start = here
				"*":
					star = here
				"o":
					coins[here] = true
				"@":
					start = here
					star = here
	cell = start


# ---------- the robot API (called by the student's program) ----------

func forward(n = 1) -> void:
	if n == null:
		give_nothing("forward")
		return
	for i in range(n):
		if not can_act():
			return
		var next := cell + DIRECTIONS[facing]
		if is_blocked(next):
			crashed = true
			record({ "type": "bump", "cell": cell, "facing": facing })
			return
		var from := cell
		cell = next
		steps += 1
		record({ "type": "move", "from": from, "to": cell, "facing": facing })


func turn_left() -> void:
	if not can_act():
		return
	facing = (facing + 3) % 4
	record({ "type": "turn", "facing": facing })


func turn_right() -> void:
	if not can_act():
		return
	facing = (facing + 1) % 4
	record({ "type": "turn", "facing": facing })


func paint() -> void:
	if not can_act():
		return
	painted[cell] = true
	record({ "type": "paint", "cell": cell })


func pick_up() -> void:
	if not can_act():
		return
	var found := coins.has(cell)
	if found:
		coins.erase(cell)
		collected += 1
	record({ "type": "pickup", "cell": cell, "ok": found })


func say(text: String) -> void:
	if not can_act():
		return
	record({ "type": "say", "text": text })


# Questions. These look at the world RIGHT NOW, so they work inside if and while.
# After an overflow they answer in the way most likely to end a loop.
func is_wall_ahead() -> bool:
	if overflow:
		return true
	var answer := is_blocked(cell + DIRECTIONS[facing])
	if can_act():
		record({ "type": "ask", "answer": answer })
	return answer


func is_on_coin() -> bool:
	if overflow:
		return false
	return coins.has(cell)


func is_on_star() -> bool:
	if overflow:
		return true
	return cell == star


func coins_collected() -> int:
	return collected


func steps_taken() -> int:
	return steps


# A function the student wrote gave back nothing, and the robot was handed it.
func give_nothing(function_name: String) -> void:
	if not can_act():
		return
	got_nothing = true
	nothing_from = function_name
	record({ "type": "nothing" })


# ---------- used by the engine and the self-test ----------

func is_complete() -> bool:
	return not crashed and not overflow and not got_nothing and cell == star and coins.is_empty()


func coins_left() -> int:
	return coins.size()


func is_blocked(at: Vector2i) -> bool:
	if at.x < 0 or at.y < 0 or at.x >= COLUMNS or at.y >= ROWS:
		return true
	return walls.has(at)


func can_act() -> bool:
	return not crashed and not overflow and not got_nothing


# Every event goes through here, so the runaway check lives in one place.
func record(event: Dictionary) -> void:
	if trace.size() >= MAX_EVENTS:
		overflow = true
		return
	trace.append(event)
