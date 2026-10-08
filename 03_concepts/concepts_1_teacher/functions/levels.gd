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

	{ "name": "2 · Sequence (practice)", "goal": "Reach the star.", "map": [
		"############",
		"#..........#",
		"#..........#",
		"#S....*....#",
		"#..........#",
		"############" ] },

	{ "name": "3 · Sequence (practice)", "goal": "Reach the star. It's further away.", "map": [
		"############",
		"#S......*..#",
		"#..........#",
		"#..........#",
		"#..........#",
		"############" ] },

	{ "name": "4 · Turning", "goal": "Reach the star. You will need to turn.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#...*......#",
		"#..........#",
		"############" ] },

	{ "name": "5 · Turning (practice)", "goal": "Reach the star. Which way do you turn?", "map": [
		"############",
		"#..*.......#",
		"#..........#",
		"#..........#",
		"#S.........#",
		"############" ] },

	{ "name": "6 · Turning (practice)", "goal": "Reach the star. Two turns.", "map": [
		"############",
		"#S...#######",
		"####.#######",
		"####...*####",
		"############",
		"############" ] },

	{ "name": "7 · Your own function", "goal": "Climb three steps. Finish step_up(), then use it three times.", "map": [
		"############",
		"###.*#######",
		"##..########",
		"#..#########",
		"#S##########",
		"############" ] },

	{ "name": "8 · Your own function (practice)", "goal": "Go down three steps. Write step_down().", "map": [
		"############",
		"#S##########",
		"#..#########",
		"##..########",
		"###.*#######",
		"############" ] },

	{ "name": "9 · Your own function (practice)", "goal": "Three wide steps up. Write your own function.", "map": [
		"############",
		"#####..*####",
		"###...######",
		"#...########",
		"#S##########",
		"############" ] },

	{ "name": "10 · Painting", "goal": "Paint a letter L, then walk to the star. Put the L in its own function.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "11 · Painting (practice)", "goal": "Paint a line of 4. Put it in paint_line(). Then reach the star.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "12 · Painting (practice)", "goal": "Paint two lines. Use paint_line() twice. Then reach the star.", "map": [
		"############",
		"#S.........#",
		"#..........#",
		"#..........#",
		"#.........*#",
		"############" ] },

	{ "name": "13 · Arguments", "goal": "Reach the star. forward(5) is one line.", "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######*#####",
		"############",
		"############" ] },

	{ "name": "14 · Arguments (practice)", "goal": "Reach the star. Use numbers in forward().", "map": [
		"############",
		"#####.....*#",
		"#####.######",
		"#####.######",
		"#S....######",
		"############" ] },

	{ "name": "15 · Arguments (practice)", "goal": "Reach the star in as few lines as you can.", "map": [
		"############",
		"#S.........#",
		"##########.#",
		"##########.#",
		"####*......#",
		"############" ] },

	{ "name": "16 · If", "goal": "Sometimes there is a wall. Press SPACE a few times. Ask before you turn.", "maps": [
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

	{ "name": "17 · If (practice)", "goal": "Sometimes there is a wall. This time the star might be down.", "maps": [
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

	{ "name": "18 · If (practice)", "goal": "Sometimes there is a wall. Count carefully.", "maps": [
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

	{ "name": "19 · Parameters", "goal": "Three zigzags: 2 wide, 4 wide, 3 wide. Finish zig(width).", "map": [
		"############",
		"#S..########",
		"###.....####",
		"#######....#",
		"##########*#",
		"############" ] },

	{ "name": "20 · Parameters (practice)", "goal": "Three steps up: 2 wide, 3 wide, 1 wide. Write up(width).", "map": [
		"############",
		"#######*####",
		"######..####",
		"###....#####",
		"#S..########",
		"############" ] },

	{ "name": "21 · Parameters (practice)", "goal": "Three zigzags again: 3 wide, 1 wide, 5 wide.", "map": [
		"############",
		"#S...#######",
		"####..######",
		"#####......#",
		"##########*#",
		"############" ] },

	{ "name": "22 · Return values", "goal": "Pick up all four coins, then say how many you have.", "map": [
		"############",
		"############",
		"#Soooo*#####",
		"############",
		"############",
		"############" ] },

	{ "name": "23 · Return values (practice)", "goal": "Reach the star, then say how many steps you took.", "map": [
		"############",
		"#S.....#####",
		"######.#####",
		"######.#####",
		"######*#####",
		"############" ] },

	{ "name": "24 · Return values (practice)", "goal": "Pick up every coin, then say how many you have.", "map": [
		"############",
		"#Sooo#######",
		"####o#######",
		"####o#######",
		"####*#######",
		"############" ] },

	{ "name": "25 · For loops", "goal": "Eight coins in a row. Use a for loop.", "map": [
		"############",
		"############",
		"#Soooooooo*#",
		"############",
		"############",
		"############" ] },

	{ "name": "26 · For loops (practice)", "goal": "Four steps up. Use step_up() inside a for loop.", "map": [
		"############",
		"#####.*#####",
		"####..######",
		"###..#######",
		"##..########",
		"##S#########" ] },

	{ "name": "27 · For loops (practice)", "goal": "Collect every coin around the square and come home.", "map": [
		"....@oooo...",
		"....o...o...",
		"....o...o...",
		"....o...o...",
		"....ooooo...",
		"............" ] },

	{ "name": "28 · While loops", "goal": "Walk to the star. You don't know how far away it is.", "maps": [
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

	{ "name": "29 · While loops (practice)", "goal": "Walk to the wall, turn left, walk to the wall again.", "maps": [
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

	{ "name": "30 · While loops (practice)", "goal": "Walk to the star, then say how many steps it took.", "maps": [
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

	{ "name": "31 · ★ Spiral", "goal": "Walk the spiral to the star. Fewest lines wins.", "map": [
		"############",
		"#S.........#",
		"##......*#.#",
		"##.#######.#",
		"##.........#",
		"############" ] },

	{ "name": "32 · ★ Your initial", "goal": "Paint your initial (at least 8 cells), then reach the star.", "map": [
		"############",
		"#S....#....#",
		"#.....#....#",
		"#..........#",
		"#.....#...*#",
		"############" ] },

	{ "name": "33 · ★ Comb", "goal": "A coin at the tip of every tooth. Write tooth(), use it five times.", "map": [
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
