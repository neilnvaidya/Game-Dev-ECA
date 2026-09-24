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
	{ "name": "1 · Sequence", "goal": "Reach the star.", "map": [
		"############",
		"#..........#",
		"#S..*......#",
		"#..........#",
		"#..........#",
		"############" ] },

	{ "name": "2 · Turning", "goal": "Reach the star. You will need to turn.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#...*......#",
		"#..........#",
		"############" ] },

	{ "name": "3 · Defining a function", "goal": "Climb three identical steps to the star.", "map": [
		"############",
		"###.*#######",
		"##..########",
		"#..#########",
		"#S##########",
		"############" ] },

	{ "name": "4 · Painting", "goal": "Paint a letter L, then walk to the star.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "5 · Arguments", "goal": "Reach the star. forward(5) is one line.", "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######*#####",
		"############",
		"############" ] },

	{ "name": "6 · Parameters", "goal": "Three zigzags: 2 wide, 4 wide, 3 wide. Write zig(width).", "map": [
		"############",
		"#S..########",
		"###.....####",
		"#######....#",
		"##########*#",
		"############" ] },

	{ "name": "7 · Return values", "goal": "Pick up all four coins, then say how many you have.", "map": [
		"############",
		"############",
		"#Soooo*#####",
		"############",
		"############",
		"############" ] },

	{ "name": "8 · Return values in a condition", "goal": "Reach the star. Sometimes there is a wall. Ask before you turn.", "maps": [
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

	{ "name": "9 · For loops", "goal": "Collect every coin around the square and come home.", "map": [
		"....@oooo...",
		"....o...o...",
		"....o...o...",
		"....o...o...",
		"....ooooo...",
		"............" ] },

	{ "name": "10 · While loops", "goal": "Walk to the star. You don't know how far away it is.", "maps": [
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

	{ "name": "11 · ★ Spiral", "goal": "Walk the spiral to the star. Fewest lines wins.", "map": [
		"############",
		"#S.........#",
		"##......*#.#",
		"##.#######.#",
		"##.........#",
		"############" ] },

	{ "name": "12 · ★ Your initial", "goal": "Paint your initial (at least 8 cells), then reach the star.", "map": [
		"############",
		"#S....#....#",
		"#.....#....#",
		"#..........#",
		"#.....#...*#",
		"############" ] },

	{ "name": "13 · ★ Comb", "goal": "A coin at the tip of every tooth. Write tooth(), call it five times.", "map": [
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
