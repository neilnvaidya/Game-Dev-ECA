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

const COMMANDS := "The robot can:   forward(3)   turn_left()   turn_right()   pick_up()   is_wall_ahead()   say(...)   coins_collected()   steps_taken()"

const LEVELS: Array[Dictionary] = [
	{ "name": "Return values", "goal": "Pick up all four coins, then say how many you have.",
	  "idea": "Return values",
	  "example": "func run():\n    forward()\n    pick_up()\n    say(coins_collected())\n",
	  "map": [
		"############",
		"############",
		"#Soooo*#####",
		"############",
		"############",
		"############" ] },

	{ "name": "Return values (practice)", "goal": "Reach the star, then say how many steps you took.",
	  "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######.#####",
		"######*#####",
		"############" ] },

	{ "name": "Return values (practice)", "goal": "Pick up every coin, then say how many you have.",
	  "map": [
		"############",
		"#Sooo#######",
		"####o#######",
		"####o#######",
		"####*#######",
		"############" ] },

	{ "name": "Your own return", "goal": "Make double(n) give back n * 2. The robot uses it.",
	  "idea": "Your own return",
	  "example": "func run():\n    forward(triple(2))\n\n\nfunc triple(n):\n    return n * 3\n",
	  "map": [
		"############",
		"#S......####",
		"#######.####",
		"#######*####",
		"############",
		"############" ] },

	{ "name": "Your own return (practice)", "goal": "Write add(a, b) that gives back a + b. Use forward(add(2, 3)).",
	  "map": [
		"############",
		"######*#####",
		"######.#####",
		"######.#####",
		"#S.....#####",
		"############" ] },

	{ "name": "Your own return (practice)", "goal": "Write is_clear() that gives back true when there is no wall. Press SPACE a few times.",
	  "maps": [
		[ "############",
		  "############",
		  "#S...*######",
		  "############",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "#S.*########",
		  "############",
		  "############",
		  "############" ] ] },

	{ "name": "For loops", "goal": "Eight coins in a row. Use a for loop.",
	  "idea": "For loops",
	  "example": "func run():\n    for i in range(3):\n        forward()\n",
	  "map": [
		"############",
		"############",
		"#Soooooooo*#",
		"############",
		"############",
		"############" ] },

	{ "name": "For loops (practice)", "goal": "Four steps up. Use step_up() inside a for loop.",
	  "map": [
		"############",
		"#####.*#####",
		"####..######",
		"###..#######",
		"##..########",
		"##S#########" ] },

	{ "name": "For loops (practice)", "goal": "Collect every coin around the square and come home.",
	  "map": [
		"....@oooo...",
		"....o...o...",
		"....o...o...",
		"....o...o...",
		"....ooooo...",
		"............" ] },

	{ "name": "Lists", "goal": "Three zigzags: 2, 4 and 3 wide. Loop over the list [2, 4, 3].",
	  "idea": "Lists",
	  "example": "func run():\n    for steps in [1, 2, 3]:\n        forward(steps)\n",
	  "map": [
		"############",
		"#S..########",
		"###.....####",
		"#######....#",
		"##########*#",
		"############" ] },

	{ "name": "Lists (practice)", "goal": "Three steps up: 2, 3 and 1 wide. Use a list.",
	  "map": [
		"############",
		"#######*####",
		"######..####",
		"###....#####",
		"#S..########",
		"############" ] },

	{ "name": "Lists (practice)", "goal": "Three zigzags: 3, 1 and 5 wide. Use a list.",
	  "map": [
		"############",
		"#S...#######",
		"####..######",
		"#####......#",
		"##########*#",
		"############" ] },

	{ "name": "While loops", "goal": "Walk to the star. You don't know how far away it is.",
	  "idea": "While loops",
	  "example": "func run():\n    while not is_wall_ahead():\n        forward()\n",
	  "maps": [
		[ "############",
		  "############",
		  "S...*#######",
		  "############",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "S......*####",
		  "############",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "S.........*#",
		  "############",
		  "############",
		  "############" ] ] },

	{ "name": "While loops (practice)", "goal": "Walk to the wall, turn left, walk to the wall again.",
	  "maps": [
		[ "############",
		  "####*#######",
		  "####.#######",
		  "####.#######",
		  "S....#######",
		  "############" ],
		[ "############",
		  "############",
		  "########*###",
		  "########.###",
		  "S........###",
		  "############" ],
		[ "############",
		  "##*#########",
		  "##.#########",
		  "##.#########",
		  "S..#########",
		  "############" ] ] },

	{ "name": "While loops (practice)", "goal": "Walk to the star, then say how many steps it took.",
	  "maps": [
		[ "############",
		  "############",
		  "############",
		  "S..*########",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "############",
		  "S.....*#####",
		  "############",
		  "############" ],
		[ "############",
		  "############",
		  "############",
		  "S........*##",
		  "############",
		  "############" ] ] },

	{ "name": "★ Spiral again", "goal": "The spiral from Concepts 1. Now use a list: [9, 3, 8, 2].",
	  "idea": "Bonus - nothing new",
	  "example": "",
	  "map": [
		"############",
		"#S.........#",
		"##......*#.#",
		"##.#######.#",
		"##.........#",
		"############" ] },

	{ "name": "★ Comb again", "goal": "The comb from Concepts 1. Now use a for loop.",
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
