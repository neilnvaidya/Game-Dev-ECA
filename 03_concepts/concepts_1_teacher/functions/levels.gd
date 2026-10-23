class_name RobotLevels
extends RefCounted

# ============================================
#  ROBOT LEVELS
#  Each level has a name, a goal, and a map
#  (or several maps - one is picked at random).
#  The first level of each idea also has "idea"
#  and "example": the code shown on screen (H).
#  12 columns x 6 rows.
#   #  wall    .  floor    S  start, facing east
#   *  star    o  coin     @  start AND star
#  After changing a map, run make_robot_scene.gd
#  and robot_selftest.gd (see the notes).
# ============================================

const COMMANDS := "The robot can:   forward()   forward(3)   turn_left()   turn_right()   paint()   pick_up()   is_wall_ahead()"

const LEVELS: Array[Dictionary] = [
	{ "name": "Sequence", "goal": "Reach the star.",
	  "idea": "Sequence",
	  "example": "func run():\n    forward()\n    forward()\n",
	  "map": [
		"############",
		"#..........#",
		"#S..*......#",
		"#..........#",
		"#..........#",
		"############" ] },

	{ "name": "Sequence (practice)", "goal": "Reach the star.",
	  "map": [
		"############",
		"#..........#",
		"#..........#",
		"#S....*....#",
		"#..........#",
		"############" ] },

	{ "name": "Sequence (practice)", "goal": "Reach the star. It's further away.",
	  "map": [
		"############",
		"#S......*..#",
		"#..........#",
		"#..........#",
		"#..........#",
		"############" ] },

	{ "name": "Turning", "goal": "Reach the star. You will need to turn.",
	  "idea": "Turning",
	  "example": "func run():\n    forward()\n    turn_right()\n    forward()\n",
	  "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#...*......#",
		"#..........#",
		"############" ] },

	{ "name": "Turning (practice)", "goal": "Reach the star. Which way do you turn?",
	  "map": [
		"############",
		"#..*.......#",
		"#..........#",
		"#..........#",
		"#S.........#",
		"############" ] },

	{ "name": "Turning (practice)", "goal": "Reach the star. Two turns.",
	  "map": [
		"############",
		"#S...#######",
		"####.#######",
		"####...*####",
		"############",
		"############" ] },

	{ "name": "Your own function", "goal": "Climb three steps. Write step_up(), then use it three times.",
	  "idea": "Your own function",
	  "example": "func run():\n    turn_around()\n    forward()\n\n\nfunc turn_around():\n    turn_left()\n    turn_left()\n",
	  "map": [
		"############",
		"###.*#######",
		"##..########",
		"#..#########",
		"#S##########",
		"############" ] },

	{ "name": "Your own function (practice)", "goal": "Go down three steps. Write step_down().",
	  "map": [
		"############",
		"#S##########",
		"#..#########",
		"##..########",
		"###.*#######",
		"############" ] },

	{ "name": "Your own function (practice)", "goal": "Three wide steps up. Write your own function.",
	  "map": [
		"############",
		"#####..*####",
		"###...######",
		"#...########",
		"#S##########",
		"############" ] },

	{ "name": "Painting", "goal": "Paint a letter L, then walk to the star. Put the L in its own function.",
	  "idea": "Painting",
	  "example": "func run():\n    paint_two()\n\n\nfunc paint_two():\n    paint()\n    forward()\n    paint()\n",
	  "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "Painting (practice)", "goal": "Paint a line of 4. Put it in paint_line(). Then reach the star.",
	  "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "Painting (practice)", "goal": "Paint two lines. Use paint_line() twice. Then reach the star.",
	  "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "Arguments", "goal": "Reach the star. forward(5) is one line.",
	  "idea": "Arguments",
	  "example": "func run():\n    forward(4)\n    turn_left()\n    forward(2)\n",
	  "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######*#####",
		"############",
		"############" ] },

	{ "name": "Arguments (practice)", "goal": "Reach the star. Use numbers in forward().",
	  "map": [
		"############",
		"#####.....*#",
		"#####.######",
		"#####.######",
		"#S....######",
		"############" ] },

	{ "name": "Arguments (practice)", "goal": "Reach the star in as few lines as you can.",
	  "map": [
		"############",
		"#S.........#",
		"##########.#",
		"##########.#",
		"####*......#",
		"############" ] },

	{ "name": "If", "goal": "Sometimes there is a wall. Press SPACE a few times. Ask before you turn.",
	  "idea": "If",
	  "example": "func run():\n    forward(2)\n    if is_wall_ahead():\n        turn_right()\n    forward()\n",
	  "maps": [
		[ "############",
		  "############",
		  "############",
		  "#S....*#####",
		  "############",
		  "############" ],
		[ "############",
		  "####*#######",
		  "####.#######",
		  "#S...#######",
		  "############",
		  "############" ] ] },

	{ "name": "If (practice)", "goal": "Sometimes there is a wall. This time the star might be down.",
	  "maps": [
		[ "############",
		  "############",
		  "#S.....*####",
		  "############",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "#S....######",
		  "#####.######",
		  "#####*######",
		  "############" ] ] },

	{ "name": "If (practice)", "goal": "Sometimes there is a wall. Count carefully.",
	  "maps": [
		[ "############",
		  "############",
		  "############",
		  "############",
		  "#S....*#####",
		  "############" ],
		[ "############",
		  "###*########",
		  "###.########",
		  "###.########",
		  "#S..########",
		  "############" ] ] },

	{ "name": "Parameters", "goal": "Three zigzags: 2 wide, 4 wide, 3 wide. Write zig(width).",
	  "idea": "Parameters",
	  "example": "func run():\n    corner(3)\n    corner(2)\n\n\nfunc corner(far):\n    forward(far)\n    turn_right()\n",
	  "map": [
		"############",
		"#S..########",
		"###.....####",
		"#######....#",
		"##########*#",
		"############" ] },

	{ "name": "Parameters (practice)", "goal": "Three steps up: 2 wide, 3 wide, 1 wide. Write up(width).",
	  "map": [
		"############",
		"#######*####",
		"######..####",
		"###....#####",
		"#S..########",
		"############" ] },

	{ "name": "Parameters (practice)", "goal": "Three zigzags again: 3 wide, 1 wide, 5 wide.",
	  "map": [
		"############",
		"#S...#######",
		"####..######",
		"#####......#",
		"##########*#",
		"############" ] },

	{ "name": "Functions using functions", "goal": "Over the mountain. Write mountain() using step_up() and step_down().",
	  "idea": "Functions using functions",
	  "example": "func run():\n    square()\n\n\nfunc square():\n    side()\n    side()\n    side()\n    side()\n\n\nfunc side():\n    forward()\n    turn_right()\n",
	  "map": [
		"############",
		"##..########",
		"#....#######",
		"#S##.*######",
		"############",
		"############" ] },

	{ "name": "Functions using functions (practice)", "goal": "Two mountains. Use mountain() twice.",
	  "map": [
		"############",
		"##..##..####",
		"#........###",
		"#S##..##.*##",
		"############",
		"############" ] },

	{ "name": "Functions using functions (practice)", "goal": "Two valleys. Write valley(): down, down, up, up.",
	  "map": [
		"############",
		"#S##..##.*##",
		"#........###",
		"##..##..####",
		"############",
		"############" ] },

	{ "name": "If inside a function", "goal": "The corner moves. Write careful_step(): turn if there's a wall, then step.",
	  "idea": "If inside a function",
	  "example": "func run():\n    careful_step()\n    careful_step()\n\n\nfunc careful_step():\n    if is_wall_ahead():\n        paint()\n    forward()\n",
	  "maps": [
		[ "############",
		  "####*#######",
		  "####.#######",
		  "####.#######",
		  "#S...#######",
		  "############" ],
		[ "############",
		  "############",
		  "############",
		  "######*#####",
		  "#S.....#####",
		  "############" ] ] },

	{ "name": "If inside a function (practice)", "goal": "Three maps. The corner turns right - or isn't there at all.",
	  "maps": [
		[ "############",
		  "#S..########",
		  "###.########",
		  "###.########",
		  "###*########",
		  "############" ],
		[ "############",
		  "#S....######",
		  "#####*######",
		  "############",
		  "############",
		  "############" ],
		[ "############",
		  "#S....*#####",
		  "############",
		  "############",
		  "############",
		  "############" ] ] },

	{ "name": "If inside a function (practice)", "goal": "Two corners this time. The same careful_step() copes with both.",
	  "maps": [
		[ "############",
		  "#*..########",
		  "###.########",
		  "#S..########",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "####*.######",
		  "#S....######",
		  "############",
		  "############" ] ] },

	{ "name": "Put it all together", "goal": "Stairs that get wider: 1, 2, 3. Paint the top of each step.",
	  "idea": "Put it all together",
	  "example": "func run():\n    go(3)\n\n\nfunc go(far):\n    forward(far)\n    if is_wall_ahead():\n        turn_left()\n",
	  "map": [
		"############",
		"####...*####",
		"##...#######",
		"#..#########",
		"#S##########",
		"############" ] },

	{ "name": "Put it all together (practice)", "goal": "Walk 3, then 2, then 2 - turning right at any wall.",
	  "maps": [
		[ "############",
		  "#S...#######",
		  "####.#######",
		  "##*..#######",
		  "############",
		  "############" ],
		[ "############",
		  "#S.....#####",
		  "######.#####",
		  "######*#####",
		  "############",
		  "############" ] ] },

	{ "name": "Put it all together (practice)", "goal": "Paint the whole path. The corner moves.",
	  "maps": [
		[ "############",
		  "#####*######",
		  "#####.######",
		  "#####.######",
		  "#S....######",
		  "############" ],
		[ "############",
		  "############",
		  "############",
		  "#######*####",
		  "#S......####",
		  "############" ] ] },

	{ "name": "★ Spiral", "goal": "Walk the spiral to the star. Write leg(length).",
	  "idea": "Bonus - nothing new",
	  "example": "",
	  "map": [
		"############",
		"#S.........#",
		"##......*#.#",
		"##.#######.#",
		"##.........#",
		"############" ] },

	{ "name": "★ Your initial", "goal": "Paint your initial (at least 8 cells), then reach the star.",
	  "map": [
		"############",
		"#S....#....#",
		"#.....#....#",
		"#..........#",
		"#.....#...*#",
		"############" ] },

	{ "name": "★ Comb", "goal": "A coin at the tip of every tooth. Write tooth(), use it five times.",
	  "map": [
		"############",
		"##o#o#o#o#o#",
		"##.#.#.#.#.#",
		"##.#.#.#.#.#",
		"S.........*#",
		"############" ] },
]


static func count() -> int:
	return LEVELS.size()


# Every map a level can use (one, or several to pick from).
static func maps_for(level_number: int) -> Array:
	var level: Dictionary = LEVELS[level_number - 1]
	if level.has("maps"):
		return level["maps"]
	return [level["map"]]


# The first level of the idea this level belongs to.
static func idea_start(level_number: int) -> Dictionary:
	for n in range(level_number, 0, -1):
		if LEVELS[n - 1].has("idea"):
			return LEVELS[n - 1]
	return {}


static func idea_for(level_number: int) -> String:
	return idea_start(level_number).get("idea", "")


static func example_for(level_number: int) -> String:
	return idea_start(level_number).get("example", "")
