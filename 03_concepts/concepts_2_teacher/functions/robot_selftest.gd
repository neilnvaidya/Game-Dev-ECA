extends SceneTree

# ============================================
#  ROBOT SELF-TEST  (headless)
#  Runs every solution against every map variant
#  and checks the engine's safety rules.
#
#  godot --headless --path . --script res://functions/robot_selftest.gd
# ============================================

var failures := 0


func _init():
	check_maps()
	check_solutions()
	check_rules()
	if failures == 0:
		print("ROBOT SELF-TEST: all passed")
		quit(0)
	else:
		print("ROBOT SELF-TEST: %d FAILED" % failures)
		quit(1)


func fail(message: String) -> void:
	failures += 1
	print("  FAIL  ", message)


# Every map is 6 x 12 with exactly one start and exactly one star.
func check_maps() -> void:
	for n in range(1, RobotLevels.count() + 1):
		var maps := RobotLevels.maps_for(n)
		for v in range(maps.size()):
			var rows: Array = maps[v]
			var starts := 0
			var stars := 0
			if rows.size() != RobotModel.ROWS:
				fail("level %d variant %d has %d rows" % [n, v, rows.size()])
			for y in range(rows.size()):
				var row: String = rows[y]
				if row.length() != RobotModel.COLUMNS:
					fail("level %d variant %d row %d has %d characters" % [n, v, y, row.length()])
				starts += row.count("S") + row.count("@")
				stars += row.count("*") + row.count("@")
			if starts != 1:
				fail("level %d variant %d has %d starts" % [n, v, starts])
			if stars != 1:
				fail("level %d variant %d has %d stars" % [n, v, stars])
	print("maps: %d levels checked" % RobotLevels.count())


# Every solution completes its level on every variant.
func check_solutions() -> void:
	for n in range(1, RobotLevels.count() + 1):
		var script = load("res://functions/solutions/level_%02d.gd" % n)
		var maps := RobotLevels.maps_for(n)
		for v in range(maps.size()):
			var robot = script.new()
			robot.load_level(n, v)
			robot.run()
			var m: RobotModel = robot.model
			var verdict := "ok"
			if m.crashed:
				verdict = "CRASHED"
			elif m.overflow:
				verdict = "OVERFLOW"
			elif not m.is_complete():
				verdict = "NOT COMPLETE (on star: %s, coins left: %d)" % [m.is_on_star(), m.coins_left()]
			print("level %2d variant %d: %-8s steps=%-3d events=%-4d %s" % [n, v, verdict, m.steps_taken(), m.trace.size(), RobotLevels.LEVELS[n - 1]["name"]])
			if verdict != "ok":
				fail("level %d variant %d: %s" % [n, v, verdict])
			robot.free()


const TEST_MAP := [
	"############",
	"#..........#",
	"#So........#",
	"#..........#",
	"#..........#",
	"############",
]


# On the first "If" level, a hard-coded turn must work on one map and fail on the other.
# Then the crash, runaway, pick_up and "given nothing" rules must hold.
func check_rules() -> void:
	var if_level := 0
	for n in range(1, RobotLevels.count() + 1):
		if RobotLevels.LEVELS[n - 1]["name"].ends_with("· If"):
			if_level = n
	if if_level > 0:
		var results := []
		for v in range(2):
			var robot := HardCodedTurn.new()
			robot.load_level(if_level, v)
			robot.run()
			results.append(robot.model.is_complete())
			robot.free()
		if results != [false, true]:
			fail("level %d hard-coded turn_left should fail map A and pass map B, got %s" % [if_level, results])
		else:
			print("level %d: hard-coded turn_left fails map A, passes map B (as intended)" % if_level)

	var m := RobotModel.new()
	m.load_map(TEST_MAP)
	m.turn_left()
	m.forward()
	m.forward()
	m.forward()
	m.turn_right()
	if not m.crashed:
		fail("walking into a wall should set crashed")
	if m.trace.back()["type"] != "bump":
		fail("last event after a crash should be bump, got %s" % m.trace.back()["type"])
	if m.trace.size() != 3:
		fail("commands after a crash should be ignored, trace has %d events" % m.trace.size())
	if m.steps_taken() != 1:
		fail("steps after crash should be 1, got %d" % m.steps_taken())
	print("crash rule: bump recorded, later commands ignored")

	var r := RobotModel.new()
	r.load_map(TEST_MAP)
	for i in range(RobotModel.MAX_EVENTS + 50):
		r.turn_left()
	if not r.overflow:
		fail("%d events should set overflow" % (RobotModel.MAX_EVENTS + 50))
	if r.trace.size() != RobotModel.MAX_EVENTS:
		fail("trace should stop at %d events, has %d" % [RobotModel.MAX_EVENTS, r.trace.size()])
	if not (r.is_wall_ahead() and r.is_on_star() and not r.is_on_coin()):
		fail("after overflow the questions should answer true / true / false")
	print("runaway rule: overflow after %d events, questions end loops" % RobotModel.MAX_EVENTS)

	var s := RobotModel.new()
	s.load_map(TEST_MAP)
	s.pick_up()
	if s.trace.back()["ok"] != false or s.coins_collected() != 0:
		fail("pick_up on an empty cell should record ok=false")
	s.forward()
	s.pick_up()
	if s.coins_collected() != 1 or s.is_on_coin():
		fail("pick_up on a coin should collect it")
	print("pick_up rule: empty cell is a message, coin cell collects")

	var g := RobotModel.new()
	g.load_map(TEST_MAP)
	g.forward(null)
	g.forward()
	if not g.got_nothing or g.nothing_from != "forward" or g.steps_taken() != 0:
		fail("forward(null) should stop the robot and remember forward")
	print("nothing rule: forward(nothing) stops the robot")


class HardCodedTurn extends Robot:
	func run():
		forward(3)
		turn_left()
		forward(2)
