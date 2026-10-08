class_name RobotLevels
extends RefCounted

# ============================================
#  ROBOT LEVELS
#  Each level has a name, a goal, and a map
#  (or several maps - one is picked at random).
#  12 columns x 6 rows.
#   #  wall    .  floor    S  start, facing east
#   *  star    o  coin     @  start AND star
# ============================================

const LEVELS: Array[Dictionary] = [
	{ "name": "1 · Return values", "goal": "Pick up all four coins, then say how many you have.", "map": [
		"############",
		"############",
		"#Soooo*#####",
		"############",
		"############",
		"############" ] },

	{ "name": "2 · Return values (practice)", "goal": "Reach the star, then say how many steps you took.", "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######.#####",
		"######*#####",
		"############" ] },

	{ "name": "3 · Return values (practice)", "goal": "Pick up every coin, then say how many you have.", "map": [
		"############",
		"#Sooo#######",
		"####o#######",
		"####o#######",
		"####*#######",
		"############" ] },

	{ "name": "4 · Your own return", "goal": "Make double(n) give back n * 2. The robot uses it.", "map": [
		"############",
		"#S......####",
		"#######.####",
		"#######*####",
		"############",
		"############" ] },

	{ "name": "5 · Your own return (practice)", "goal": "Write add(a, b) that gives back a + b. Use forward(add(2, 3)).", "map": [
		"############",
		"######*#####",
		"######.#####",
		"######.#####",
		"#S.....#####",
		"############" ] },

	{ "name": "6 · Your own return (practice)", "goal": "Write is_clear() that gives back true when there is no wall. Press SPACE a few times.", "maps": [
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

	{ "name": "7 · For loops", "goal": "Eight coins in a row. Use a for loop.", "map": [
		"############",
		"############",
		"#Soooooooo*#",
		"############",
		"############",
		"############" ] },

	{ "name": "8 · For loops (practice)", "goal": "Four steps up. Use step_up() inside a for loop.", "map": [
		"############",
		"#####.*#####",
		"####..######",
		"###..#######",
		"##..########",
		"##S#########" ] },

	{ "name": "9 · For loops (practice)", "goal": "Collect every coin around the square and come home.", "map": [
		"....@oooo...",
		"....o...o...",
		"....o...o...",
		"....o...o...",
		"....ooooo...",
		"............" ] },

	{ "name": "10 · Lists", "goal": "Three zigzags: 2, 4 and 3 wide. Loop over the list [2, 4, 3].", "map": [
		"############",
		"#S..########",
		"###.....####",
		"#######....#",
		"##########*#",
		"############" ] },

	{ "name": "11 · Lists (practice)", "goal": "Three steps up: 2, 3 and 1 wide. Use a list.", "map": [
		"############",
		"#######*####",
		"######..####",
		"###....#####",
		"#S..########",
		"############" ] },

	{ "name": "12 · Lists (practice)", "goal": "Three zigzags: 3, 1 and 5 wide. Use a list.", "map": [
		"############",
		"#S...#######",
		"####..######",
		"#####......#",
		"##########*#",
		"############" ] },

	{ "name": "13 · While loops", "goal": "Walk to the star. You don't know how far away it is.", "maps": [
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

	{ "name": "14 · While loops (practice)", "goal": "Walk to the wall, turn left, walk to the wall again.", "maps": [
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

	{ "name": "15 · While loops (practice)", "goal": "Walk to the star, then say how many steps it took.", "maps": [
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

	{ "name": "16 · ★ Spiral again", "goal": "The spiral from Concepts 1. Now use a list: [9, 3, 8, 2].", "map": [
		"############",
		"#S.........#",
		"##......*#.#",
		"##.#######.#",
		"##.........#",
		"############" ] },

	{ "name": "17 · ★ Comb again", "goal": "The comb from Concepts 1. Now use a for loop.", "map": [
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
