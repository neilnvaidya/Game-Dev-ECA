# Game Dev ECA — Cycle 1 Plan and Concepts Project Spec

**Godot 4.7.2 · GDScript · Primary 5–6 · 12 sessions × ~90 min · September 2026**

> **Revised 2026-09-15** after building sessions 3–5: the cycle is now 12 sessions, a fourth
> game (Space Invaders, §5b) sits between Catcher and the team build, and the Functions
> scene is one editor-visible level scene per level (§4.3). Sessions 1–5 are built.

This document is self-contained. A coding session starting with no other context should
be able to read this file, then the existing files it points to, and build everything in
§9 without asking questions. Sessions 1–5 and the Concepts project are built; §9 lists what remains.

---

## 0. Start here — context for a fresh session

### What the ECA is

A game development extracurricular for Primary 5–6 students (ages 10–12) at a Hong Kong
primary school, run by Neil. About 26 sessions of ~90 minutes, organised in cycles (§1; cycle 1 is 12
sessions). Students arrive with no coding experience. The engine is Godot
4.7.2 (pinned school-wide, no mid-ECA updates) and the language is GDScript — chosen
deliberately over block-based tools. The goal is to teach real programming: variables,
types, functions, parameters, return values, conditionals, loops, arrays — introduced
in parts, only when a game needs them, and each one named with its proper term.

### The teaching model — "I wire, they code"

Neil builds scene trees, collision shapes and node wiring in the editor (or hands out a
pre-wired student project). Students write GDScript against exact node names. For the
**concept-teaching tools in §4 the coding session authors the scenes itself**, because
those are Neil's demo tools, not student build exercises.

### What already exists (read these first)

Everything lives in the folder `Game Dev ECA/` (on Neil's Mac:
`~/Documents/WHK/Game Dev ECA`).

| Path | What it is |
|---|---|
| `00_course/ECA_PLAN_CYCLE_1.md` | This document. |
| `01_pong/pong_teacher/` | Session 1, finished. `main.tscn`, `main.gd`, `ball.gd`, `player_1.gd`, `player_2.gd`, `sounds/`, `project.godot`. **Read `main.gd`, `ball.gd`, `player_1.gd` for the house code style.** |
| `01_pong/pong_student/` + `.zip` | Same project, paddle scripts blanked to comments. |
| `01_pong/TEACHER_NOTES.md`, `STUDENT_HANDOUT.md` (+ `.docx`) | **Read both for the house documentation style.** |
| `02_whack_a_mole/mole_teacher/` | Session 2, finished. `main.tscn`, `main.gd`, `art/*.svg`. **`main.tscn` is the model for a hand-authored scene** (no `uid=` attributes, `load_steps`, `ColorRect`/`Label`/SVG only). |
| `02_whack_a_mole/mole_student/` + `.zip` | Empty scene (just `Main`), art imported. |
| `02_whack_a_mole/TEACHER_NOTES.md`, `RECIPE_CARD.md` | Session 2 docs. **`RECIPE_CARD.md` is the model for a printed student card.** |
| `game_dev_eca/new-game-project/` | An empty Godot 4.7 project. Ignore. |

Do not rebuild `01_pong/` or `02_whack_a_mole/`. (Two deliberate exceptions have been
made since: the ball-trap fix in `pong_teacher/ball.gd` and the renderer change below.)

### The lab machines — the real constraint

The school machines are slow, the share is slow, and a project copy can take Neil half an
hour. Session 1 lost most of its time to this. Rules that follow:

- **Every project runs the Compatibility renderer**
  (`renderer/rendering_method="gl_compatibility"`, features `"GL Compatibility"`).
  Forward Plus needs Vulkan and compiles a few megabytes of shaders the first time a
  project opens — on integrated graphics that is the "it won't open" symptom. These games
  are flat 2D, so Compatibility looks identical and starts far faster. Changed across all
  14 project folders on 2026-09-18; the zips carry it.
- **Hand out as few copies as possible.** One zip per game, copied once. If the share is
  slow, a USB stick passed along the row beats it.
- **Pre-import where possible.** Open each machine's copy once before the session: the
  first open builds `.godot/` and takes ~20 seconds, and doing it in the room costs 30.
- **Never ship `.godot/`** inside a zip. It is machine-specific and up to 3 MB of shader
  cache.
- Keep projects small and separate. Merging them into one project was considered and
  rejected: a bigger project is heavier to open on these machines.

### House conventions (observed in the existing files — keep them)

- **Project settings:** `config/features=PackedStringArray("4.7", "GL Compatibility")` with
  `renderer/rendering_method="gl_compatibility"` (see "The lab machines" below),
  `window/size/viewport_width=1152`, `viewport_height=648`,
  `window/stretch/mode="canvas_items"`, `run/main_scene` set, `config/icon="res://icon.svg"`.
  Copy `02_whack_a_mole/mole_student/project.godot` as the starting point. Copy
  `.gitignore` and `.gitattributes` from the same folder.
- **Scenes:** hand-authored `.tscn` files use `format=3`, no `uid=` attributes anywhere
  (Godot generates them on import), `ColorRect` for shapes, `Label` for text, small
  hand-written SVGs under `art/` for anything pictorial. Never reference imported
  textures by UID. Never hand-write `.gd.uid` or `.import` files — the editor makes them.
- **GDScript style:** tabs for indentation; typed declarations with `:=` where the type
  is obvious (`var speed := 500.0`); `const` for tuning constants in SCREAMING_CASE; a
  banner comment at the top of each script:

  ```gdscript
  extends Node2D

  # ============================================
  #  WHACK-A-MOLE
  #  Click the mole. It jumps somewhere new.
  # ============================================
  ```

  Node access with `$Path/To/Node`; signals connected in the editor (or in `.tscn`
  `[connection …]` lines) to handlers named `_on_<node>_<signal>`; short comments in plain
  English, aimed at a ten-year-old reading over the teacher's shoulder; numbered step
  comments inside functions students type (`# 1. Start by standing still.`).
- **Inputs:** custom actions defined in `project.godot` `[input]` (see Pong's `p1_up`
  etc.); students use action names, never keycodes. `ui_accept` (SPACE/Enter) is the
  universal "start / restart".
- **Teacher vs student copies:** `<game>_teacher/` is the finished reference, never
  handed out; `<game>_student/` is identical except the student-written scripts are
  reduced to a banner comment and instructions; `<game>_student.zip` is the student
  folder zipped **without** `.godot/`. Student scripts that must exist for the scene to
  load keep their `extends` line and function stubs with `pass`.
- **Documentation voice:** see `01_pong/TEACHER_NOTES.md`. Sections: what's in this
  folder (table) · before the session · running order (time table) · the code, step by
  step, with "things worth saying out loud" · mistakes you will see and the fix (table:
  what they see / what happened / fix) · extensions for fast finishers · where this sits
  in the course. Student cards (`RECIPE_CARD.md` style): the tree, exact node names,
  numbered steps with "run it now" after each, a checklist, an "if it breaks" table, a
  "finished early?" list. Plain, direct, no filler. Markdown; Neil converts to `.docx`
  himself when he wants to.

### Tooling and validation

Godot must be run headless to validate. On macOS the binary is inside the app bundle;
alias it once:

```
alias godot="/Applications/Godot.app/Contents/MacOS/Godot"    # adjust if installed elsewhere
godot --version                                                # expect 4.7.2.stable
```

The four checks, run from inside a project folder (the one containing `project.godot`):

```
godot --headless --path . --import                         # imports; must print no errors
godot --headless --path . --check-only --script res://x.gd # syntax check, one script at a time
godot --headless --path . --quit-after 120                 # runs main scene 120 frames; catches Node-not-found etc.
godot --headless --path . --script res://some_selftest.gd  # runs a script that extends SceneTree (used by §4.3)
```

The headless run cannot render, cannot press keys, and cannot judge feel. Everything
visual and interactive is Neil's to check in the editor; the doc for each deliverable
lists what he should check.

### Definition of done (applies to every deliverable)

Imports clean; every `.gd` passes `--check-only`; main scene runs `--quit-after 120`
with no errors; the student copy also imports and runs; the zip excludes `.godot/`;
docs written in the house voice; a `preview.png` slot exists (Neil takes the screenshot).

---

## 1. The shape of the whole ECA

| Sessions | Phase | What happens |
|---|---|---|
| 1–8 | **Learn by building** | Four games, playable within the first hour every time: Pong (1–2), Whack-a-Mole (3), Catcher (4–6), Space Invaders (7–8). Each new concept gets a 15–30 min segment in the Concepts project (§4), only when the next game needs it, then goes straight into the game. **Rule: a short teaching bit, then a game; never two teaching bits in a row.** |
| 9 | **Toolbox + pitch** | Recipe menu, teams form, plan on paper. |
| 10–12 | **Team build** | Three sessions to build a game from a recipe and a kit. One milestone per session. |
| 13 | **Arcade day** | Everyone plays everyone's game. Peer review, retro, code review on the projector. Hook for the next cycle. |

Cycle 1 = sessions 1–13. Cycle 2 = 13–22 (Pong's ball, a scrolling game, custom
signals, state). Cycle 3 = 23–26: polish, web export, showcase. More games the students
really make beats more teaching; add a game, or add complexity to one, whenever a concept
lands.

Rules that hold for every session, carried over from sessions 1 and 2:

- **Playable fast.** Something runs and reacts to the player within the first 45 minutes.
- **Run after every step.** Code is added in 1–4 line steps; F5 after each one.
- **I wire, they code.**
- **Read the red text.** Every bug is a chance to read the error and the line number.
- **One new concept per session**, named with its real name, written on the board, used immediately.
- **Last 30 minutes = make it yours.** Extensions from a card, free play, showing off.

---

## 2. Concept sequence

The programming curriculum in the order the games need it. "First met" is where the
concept appears in code students type; "taught" is where it gets the dedicated segment.

| # | Concept | Definition used in class | GDScript | First met | Taught |
|---|---|---|---|---|---|
| 0 | Running code | Open a script, change it, press F5, read the output. | `print("hello")` | S1 | **S2 (First Steps)** |
| 1 | Sequence | Statements run top to bottom, one at a time. | any script | S1 | S4 (Functions L1) |
| 2 | Variables | A named value that can change. `=` is assignment. | `var speed := 500.0` | S1 | **S3 (Variables & Types)** |
| 3 | Compound assignment | `+=`, `-=`, `*=` update a variable using its current value. | `score += 1` | S3 | **S3 (Assignment & Scope)** |
| 4 | Types | `int`, `float`, `String`, `bool`, `Vector2`, `Color`. A variable's type limits what it can hold and what you can do with it. | `var n := 3` vs `var s := "3"` | S2 | **S3 (Variables & Types)** |
| 5 | Scope | A local variable exists only inside its function; a member variable (top of the script) persists. | `var score = 0` at top | S3 | S3 (Assignment & Scope) |
| 6 | Functions | A named block of statements. Define once, call many times. | `func jump():` … `jump()` | S1 | **S4 (Functions L1–4)** |
| 7 | Parameters and arguments | A parameter is the name in the definition; an argument is the value passed in the call. | `func walk(n):` … `walk(5)` | S4 | **S5 (Functions L5–6)** |
| 8 | Return values | A function can produce a value with `return`; the call expression *is* that value. | `func double(x): return x * 2` | S5 | **S6 (Functions L7–8, Return Values)** |
| 9 | Conditionals | `if` / `elif` / `else` on a boolean expression. | `if score >= 10:` | S1 | S6 (Catcher III) |
| 10 | Boolean expressions | Comparison operators and `and` / `or` / `not` evaluate to `true` / `false`. | `==` `!=` `<` `>=` | S1 | S6 |
| 11 | `delta` | Time since the last frame; multiply speeds by it for frame-rate independence. | `position.x += speed * delta` | S2 | S4 (Catcher I) |
| 12 | Signals | A node emits a signal when something happens; a connected function runs. | `_on_mole_pressed()` | S3 | S3 (Whack-a-mole); reused S4–6 |
| 13 | Scenes and instancing | A scene is a reusable template; `instantiate()` makes a new copy at runtime. | `preload`, `instantiate()`, `add_child()`, `queue_free()` | S5 | **S5 (Catcher II)** |
| 14 | Loops | `for` over a range or a collection. | `for i in range(5):` | S7 | S7 (Loops & Arrays) |
| 15 | Arrays | An ordered collection; index, `append`, `size`. | `var fruits = []` | S7 | S7 (Loops & Arrays) |
| 16 | Debugging | `print`, the error panel, line numbers. | `print(score)` | S2 | **S2 (First Steps)**, then every session |

Deferred to cycle 2: `while`, dictionaries, custom signals, `enum` state machines,
vectors and `bounce()` (Pong's `ball.gd`), `CharacterBody2D` platforming, `TileMap`,
`Camera2D`, `AudioStreamPlayer` from scratch, export.

---

## 3. Cycle 1, session by session

**Revised 2026-09-18, after session 1.** A First Steps lab was inserted as session 2 and
everything after it moved down one, making the cycle 13 sessions. The games and their
order are unchanged; each one now sits with the concept it actually needs.

Folder and file names keep their **original** suffixes — do not rename them, the zips are
already on the drive:

| Folder | Game | Session now |
|---|---|---|
| `01_pong/` | Pong | 1–2 |
| `02_whack_a_mole/` | Whack-a-mole | 3 |
| `catcher_student_s3/` | Catcher I | 4 |
| `catcher_student_s4/` | Catcher II | 5 |
| `catcher_student_s5/` | Catcher III | 6 |
| `invaders_student_s6/` | Space Invaders I | 7 |
| `invaders_student_s7/` | Space Invaders II | 8 |

### Session 1 — Pong: play it, meet the editor *(taught 2026-09-18)*

Played the finished game, toured the scene, typed `player_1.gd` together. **What actually
happened: too much for one session.** The students had never coded, the machines and the
share are slow, and copying the project ate the start. Pong's paddle script stays as
session 1's work, but finishing it moves to session 2 and nothing else is expected.

Lesson carried into every session from here: **less in one go, and the lab first.**

### Session 2 — First Steps + finish the paddles — THE EDITOR

The first session that assumes nothing. Half of it is the editor itself.

| Time | What | Tool |
|---|---|---|
| 0–10 | Machines on, project open. If it must be copied, they copy while you talk. One copy, for the whole term. | zip / USB |
| 10–40 | **First Steps** (§4.0): Scene panel, scroll icon, F5, Output. I do (change `speed`), we do (`print("hello")`, then break it and read the red text), you do (three tasks on the card). | Concepts §4.0 |
| 40–70 | Finish `player_1.gd`, then `player_2.gd`. Eight lines they can now read. Run after every line. | `pong_student` |
| 70–90 | Play each other's builds. The challenge card for anyone who is done. | `01_pong/CHALLENGES.md` |

On the board: **script, run, variable, print, error**.

### Session 3 — Whack-a-mole — VARIABLES, TYPES, ASSIGNMENT

| Time | What | Tool |
|---|---|---|
| 0–10 | Play the finished Whack-a-mole. | `mole_teacher` |
| 10–20 | **Variables & Types** (§4.1): six values, six visible changes, then the three break-it errors. Same I do / we do / you do shape as last week. | Concepts §4.1 |
| 20–35 | **Assignment & Scope** (§4.2): predict-then-press. `=` replaces, `+=` updates, a local variable forgets. | Concepts §4.2 |
| 35–75 | Build Whack-a-mole: the scene tree, the `pressed` signal, `var score`, `+=`, `str()`, the Timer. | `mole_student` |
| 75–90 | Recipe card. | card |

On the board: **variable, type, assignment, `+=`, signal**.
Hook planted: *"there's only ever one mole."*

### Session 4 — Catcher I: move and catch — FUNCTIONS

| Time | What | Tool |
|---|---|---|
| 0–5 | Demo: type `forward()` three times in `level_01_robot.gd`, F6, the robot walks to the star. | Concepts §4.3 |
| 5–30 | **Functions, levels 1–4, as a puzzle race.** L1–2 sequence; L3 repetition → *define* a function and *call* it; L4 free draw with `paint()`. Fewest-lines leaderboard. | Functions card |
| 30–70 | Build Catcher I: (1) basket moves with `delta`, (2) apple falls, (3) `area_entered` → `print("caught")`, (4) `reset_apple()` — their own function definition, in their own game, the same day they met one, (5) score. | `catcher_student_s3` |
| 70–90 | Make-it-yours card. | card |

On the board: **function, define, call, `delta`**.

### Session 5 — Catcher II: many things fall — PARAMETERS and INSTANCING

| Time | What | Tool |
|---|---|---|
| 0–20 | **Functions L5–6:** L5 `forward(5)` — an argument to a function that already exists; L6 `zig(width)` — *defining* one that takes a value. | Concepts §4.3 |
| 20–70 | Catcher II: the apple becomes its own scene (Neil demos Save Branch as Scene), `spawn_thing()` with `preload` + `instantiate()` + `add_child()`, a `SpawnTimer`, `queue_free()`. | `catcher_student_s4` |
| 70–90 | Make it yours: `spawn_thing(size)` — a parameter in *their* game. | card |

On the board: **parameter, argument, scene, instance**.

### Session 6 — Catcher III: lives and game over — RETURN VALUES and CONDITIONALS

| Time | What | Tool |
|---|---|---|
| 0–15 | **Functions L7–8:** L7 `say(str(coins_collected()))` — a function that gives a value back; L8 `if is_wall_ahead():` — a return value as the condition. Show the wrong answer first. | Concepts §4.3 |
| 15–30 | **Return Values** (§4.4): implement six functions until the table is green. `print` vs `return` on purpose. | Concepts §4.4 |
| 30–75 | Catcher III: bombs, `lives`, `func is_game_over() -> bool`, `game_over()`, restart on SPACE, difficulty ramp. Complete game. | `catcher_student_s5` |
| 75–90 | Tournament: highest score in 60 seconds. | — |

On the board: **return, boolean, `if` / `else`, `and` / `or` / `not`**.

### Session 7 — Space Invaders I — LOOPS and ARRAYS

| Time | What | Tool |
|---|---|---|
| 0–5 | Play the finished Space Invaders. | `invaders_teacher` |
| 5–30 | **Loops & Arrays** (§4.5): `for i in range(n)`; `for name in names`; `append`, `size()`, `names[0]`, the out-of-range error read together. Then Functions L9: `for i in range(4): side()`. | Concepts §4.5, §4.3 |
| 30–75 | Build Space Invaders I: the grid from two nested loops, every alien in an array, `for alien in aliens` moves them, the ship shoots, a hit removes the alien and scores. | `invaders_student_s6` |
| 75–90 | Make it yours. | card |

On the board: **loop, `for`, `range`, array, index, `append`, `size()`**.

### Session 8 — Space Invaders II — putting it together

| Time | What | Tool |
|---|---|---|
| 0–10 | Read one function of last week's game aloud. | — |
| 10–70 | Build Space Invaders II: step down at the edges, lose when they land, `aliens.is_empty()` wins, faster next wave, restart on SPACE, aliens shoot back (extension). | `invaders_student_s7` |
| 70–90 | Tournament. | — |

No new concept. Every line reuses sessions 3–7, which is the point.

### Session 9 — Toolbox + pitch — teams

| Time | What | Tool |
|---|---|---|
| 0–25 | Tour of the four games' code: which recipe came from where. | — |
| 25–40 | The **recipe menu** (three games, one slide each). Tour of the **starter kit** and the **cookbook**. | `05_team_kit` |
| 40–55 | Teams of 3, assigned by Neil (a confident coder in each). Roles: Driver / Navigator / Designer, rotating every session. | — |
| 55–85 | **Scope sheet** on paper: name, one-sentence pitch, player does / wins / loses, the tree, three milestones (one per session). Neil signs each sheet. | sheet |
| 85–90 | Each team says its game name out loud. | — |

### Sessions 10–12 — Team build

Each build session opens with a 5-minute standup (works / next / stuck), has one
milestone, and ends with 10 minutes of playing another team's build.

| Session | Milestone | Done means | Mini-lessons on demand |
|---|---|---|---|
| 10 | **Playable** | Player moves, one thing to interact with, score shows. | spawn from timer, random position, signals recap |
| 11 | **A game** | You can lose. You can restart. It gets harder. | lives, game over, difficulty ramp, `if/else` |
| 12 | **Yours** | Title screen, sounds, colours, tuned speeds, one surprising feature. Swap-and-playtest at 60 min, fix at 75. | play a sound, scale, countdown timer, second player |

Rule for Neil during builds: never type on their machine; point at the cookbook page.

### Session 13 — Arcade day

| Time | What |
|---|---|
| 0–10 | Stations; each team leaves its game running with a one-line instruction card. |
| 10–50 | Rotation in 5-minute rounds; every student plays every game and fills in a **peer review card** (two stars and a wish; fun / clear / finished, 1–3 each). |
| 50–65 | Team retro on paper: what worked, what we'd change, one thing we learned about coding. |
| 65–80 | Neil on the projector: one well-written function from each team, read aloud, why it's good. |
| 80–90 | Awards (most fun, best code, best comeback); cycle-2 hook: *"next time, Pong's ball, and a game that scrolls."* |

---

## 4. The Concepts project — build spec

One Godot project, `03_concepts/`, containing six scenes, one per concept segment.
Each scene runs on its own (F6) and from a menu (F5). Two copies: `concepts_teacher/`
(complete, with solutions) and `concepts_student/` (student scripts blanked, see §4.6).
All visuals are `ColorRect`, `Label`, `Panel` and small hand-written SVGs.

Project settings for both copies: `config/name="GDScript Concepts"`, main scene
`res://menu.tscn`, 1152×648, `canvas_items`, features `("4.7", "Forward Plus")`.

```
03_concepts/
  concepts_teacher/
    project.godot  icon.svg  .gitignore  .gitattributes
    menu.tscn  menu.gd                       # five buttons → change_scene_to_file
    variables/
      variables_and_types.tscn  variables_and_types.gd      # §4.1
      assignment_and_scope.tscn assignment_and_scope.gd     # §4.2
    functions/                  # (built; structure revised 2026-09-15 — one visible scene per level)
      levels_menu.tscn/.gd      # chooser page from the main menu
      level_01/ … level_10/     # each: level_XX.tscn (Board, Cells, Coins, Star, Robot, StatusBar
                                #   authored as nodes, visible in the editor) + level_XX_robot.gd
                                #   (the student's script, on the Robot node; run with F6)
      robot_model.gd            # class_name RobotModel (RefCounted) — grid state + trace, no nodes
      robot_engine.gd           # class_name RobotEngine (Sprite2D) — the Robot node; students never edit
      levels.gd                 # class_name RobotLevels — const LEVELS
      make_level_scenes.gd      # headless tool: regenerates the ten level scenes from levels.gd
      solutions/level_01.gd … level_10.gd    # teacher copy only; paste over level_XX_robot.gd
      robot_selftest.gd         # headless test, extends SceneTree
      art/robot.svg  star.svg  coin.svg
    return_values/
      return_values.tscn  return_values.gd   # the test runner
      my_functions.gd                        # the student's script
    loops/
      loops_and_arrays.tscn  loops_and_arrays.gd
  concepts_student/             # same, minus solutions/, student scripts blanked
  concepts_student.zip
  TEACHER_NOTES.md              # per scene: running order, what to say, break-it moments, what breaks and the fix
  FUNCTIONS_CARD.md             # printed: robot API reference + level cards
  RETURN_VALUES_CARD.md         # printed: the six functions and their tests
  preview.png
```

### 4.0 First Steps — `first_steps/first_steps.tscn` *(session 2, 30 min)*

The scene that assumes nothing. An orange square slides across the screen and wraps.

- `var speed := 100.0` and `var square_colour := Color.ORANGE` at the top; `_ready()` sets
  the colour and holds a commented-out `print("hello")`; `_process(delta)` moves the square,
  wraps it at the right edge, and shows `speed` on screen. The left-edge wrap is the
  student's task, written as a numbered comment.
- Teacher copy has the `print` and the left wrap done; student copy has both as comments.
- Runs from the menu (button `0 · First Steps`) and on its own with F6. ESC returns.
- The teacher notes carry the five beginner errors with Godot 4.7.2's exact wording, and
  the printable card is `FIRST_STEPS_CARD.md`.

Every segment from here runs **I do / we do / you do**, and says which part it is in.

### 4.1 Variables & Types (`variables_and_types.gd`)

Six member variables of six types at the top of the script drive six visible things.
Change a value, run, see the change. The type panel shows each variable's name, value
and type live.

```gdscript
extends Node2D

# ============================================
#  VARIABLES AND TYPES
#  Change a value below, press F5, watch what changes.
# ============================================

var ball_speed := 300.0            # float
var number_of_balls := 3           # int
var ball_size := 1.0               # float
var ball_colour := Color.RED       # Color
var player_name := "Neil"          # String
var bouncy := true                 # bool
```

Scene: `VariablesAndTypes` (Node2D) → `Arena` (ColorRect, dark, 800×600 at left) →
balls are created in `_ready()` as `ColorRect` children of `Arena`: `number_of_balls`
of them, side `40 * ball_size`, colour `ball_colour`, each with a random direction and
speed `ball_speed`; `bouncy` selects bounce-off-edges versus wrap-around. Right panel
(`CanvasLayer` → `VBoxContainer` of `Label`s, monospace) lists each variable's name,
current value and type name from `typeof()` mapped to the GDScript keyword:
`TYPE_INT → "int"`, `TYPE_FLOAT → "float"`, `TYPE_STRING → "String"`,
`TYPE_BOOL → "bool"`, `TYPE_COLOR → "Color"`, `TYPE_VECTOR2 → "Vector2"`. A greeting
label shows `"Hello, " + player_name + "!"`.

Teacher-notes moments to write up:
- `number_of_balls` → 30, then 300. `ball_speed` → 3000.0. `bouncy` → false.
- **Break it on purpose, read the error together:** `var ball_speed := "fast"`;
  `var number_of_balls := 2.5`; `"Hello, " + player_name + 5` (fix with `str(5)`).
  Each error message is quoted in the notes so Neil knows what to expect.

### 4.2 Assignment & Scope (`assignment_and_scope.gd`)

Nothing to edit; a predict-then-press demo Neil runs on the projector. Three member
variables are shown large on screen (`Panel` + name label + value label, monospace
64 px): `score: int`, `name: String`, `alive: bool`. A strip at the bottom shows the
exact statement that just ran; the value label scales briefly on change
(`create_tween()`, 0.2 s). A history list on the right keeps the last eight statements.

| Key | Statement executed | Point |
|---|---|---|
| `1` | `score = 10` | assignment replaces the value |
| `2` | `score += 1` | compound assignment |
| `3` | `score -= 1` | |
| `4` | `score *= 2` | |
| `5` | `score = score + score` | the right-hand side is evaluated first, then assigned |
| `0` | `score = 0` | |
| `Q` | `name = "Bob"` | `String` assignment |
| `W` | `name += "!"` | `+` concatenates strings |
| `E` | `name = name + " " + name` | |
| `A` | `alive = not alive` | boolean negation |
| `R` | calls `count_locally()`, a function containing `var count = 0`, `count += 1`, `print(count)` | **scope:** a local variable is created fresh on every call, so it prints `1` every time; `score` is a member variable, so it persists |
| `P` | `print(score)` | inspecting a value with `print` |

The history shows the statement, the value before, and the value after
(`score += 1   →  10 → 11`). Routine for the notes: *"Before I press 4, write down what
`score` will be."*

### 4.3 Functions (`robot_engine.gd`, `my_robot.gd`, `levels.gd`)

A robot on a grid, programmed by writing the body of `run()` and any functions the
student defines. Covers sequence, function definition and calls, parameters and
arguments, return values, and (from S6) loops. The student only ever edits `my_robot.gd`:

```gdscript
extends RobotEngine

# ============================================
#  FUNCTIONS
#  Write your program inside run().
#  Define your own functions below it.
# ============================================

var level := 1
var paint_colour := Color.SKY_BLUE


func run():
	forward()
	forward()
	forward()
```

**Grid:** 12 columns × 6 rows of 96 px = 1152 × 576, plus a 72 px status bar at the
bottom (level name · step counter · line counter · message). Floor cells are
`ColorRect`s with a 2 px gap; walls are darker rects; painted cells are filled with
`paint_colour`; coins and the star are the SVGs; the robot SVG has a pointed front so
its facing is unambiguous. The robot starts on `S` facing east.

**Levels** in `levels.gd` (`class_name RobotLevels`, `const LEVELS: Array[Dictionary]`).
Each level has `name`, `goal` (a sentence for the status bar), and either `map` (an
array of 6 strings of 12 characters) or `maps` (a list of alternative maps; the engine
picks one at random on every reset). Characters: `#` wall, `.` floor, `S` start,
`*` star, `o` coin.

```gdscript
const LEVELS: Array[Dictionary] = [
	{ "name": "1 · Sequence", "goal": "Reach the star.", "map": [
		"############",
		"#..........#",
		"#S..*......#",
		"#..........#",
		"#..........#",
		"############" ] },
]
```

**Built-in functions (the robot API).** This table goes on `FUNCTIONS_CARD.md` as
printed, with the *Returns* column — it is the first place students see that some
functions return a value and some return nothing.

| Function | Parameters | Returns | What it does |
|---|---|---|---|
| `forward(n)` | `n: int = 1` (optional) | nothing | move `n` cells in the facing direction |
| `turn_left()` | — | nothing | rotate 90° anticlockwise |
| `turn_right()` | — | nothing | rotate 90° clockwise |
| `paint()` | — | nothing | fill the current cell with `paint_colour` |
| `pick_up()` | — | nothing | pick up the coin on this cell (status message if there isn't one) |
| `say(text)` | `text: String` | nothing | speech bubble for one step (numbers need `str()` — deliberate) |
| `is_wall_ahead()` | — | `bool` | |
| `is_on_coin()` | — | `bool` | |
| `is_on_star()` | — | `bool` | |
| `coins_collected()` | — | `int` | |
| `steps_taken()` | — | `int` | |

**Execution model.** `run()` is ordinary synchronous GDScript. The engine executes it
*instantly* against a model of the level (robot cell, facing, walls, remaining coins,
painted cells) and records a **trace** of events — `move`, `turn`, `paint`, `pickup`,
`say`, `bump`. Functions that return values read the model at the moment they are
called, so they are correct inside `if` and, later, inside loops. When `run()` returns,
the engine **replays** the trace with tweens (0.25 s per event by default; `+` / `-`
change it), so students watch their program execute one statement at a time.

Two safety rules:

- **Collision:** `forward()` into a wall or off the grid records a `bump`, sets
  `crashed = true`, and every later command is ignored. The replay ends with a bump
  animation and *"Crashed into a wall after 7 steps."* Nothing throws.
- **Runaway:** after 1,000 recorded events the engine sets `overflow = true`; commands
  become no-ops and the boolean functions return loop-ending values
  (`is_wall_ahead()` → `true`, `is_on_star()` → `true`, `is_on_coin()` → `false`).
  Message: *"Your program never stopped. Check your loop's condition."* Needed from
  S6 onward, and essential before `while` in cycle 2.

**Robustness against student edits.** Someone will write `_ready()` or `_process()`
in `my_robot.gd`. So the engine does its setup in `_enter_tree()` (grid build and the
first `run()` deferred with `call_deferred()` so child nodes exist), drives the replay
with tweens and a `Timer` rather than `_process()`, and reads keys in
`_unhandled_input()`. In `_enter_tree()` it inspects
`get_script().get_script_method_list()` — which lists only methods defined in
`my_robot.gd`, not inherited ones — and if it finds `_ready`, `_process` or
`_physics_process` it shows *"Only write run() and your own functions in this file."*
A missing `run()` shows *"I can't find func run():"*.

**Runtime controls:** `SPACE` / `ENTER` reset and run again; `R` reset only;
`[` / `]` previous / next level; `+` / `-` replay speed. On success (on the star, and all
coins collected if the level has any) the status bar turns green:
*"Level complete · 9 steps · 4 lines."* The line count is the number of non-blank,
non-comment lines in `run()` and any student-defined functions, read from
`get_script().source_code` — it drives the fewest-lines race.

**Level sequence.**

| L | Name | Layout | Concept | Solution shape |
|---|---|---|---|---|
| 1 | Sequence | star 3 cells east | statements run in order | `forward()` ×3 |
| 2 | Turning | 3 east, 2 south | sequence + turns | `forward()` ×3, `turn_right()`, `forward()` ×2 |
| 3 | Defining a function | a staircase of three identical up-and-right steps | **define a function, call it three times** | `func step_up():` — `turn_left()`, `forward()`, `turn_right()`, `forward()` — then `step_up()` ×3 |
| 4 | Painting | open floor, star in the far corner | functions as reusable procedures | `func letter_l():` using `paint()`, then walk to the star |
| 5 | Arguments | corridor 5 east then 2 south, walled | **passing an argument to a built-in function** | `forward(5)`, `turn_right()`, `forward(2)` |
| 6 | Parameters | three zigzags of widths 2, 4, 3 | **defining a function with a parameter** | `func zig(width):` called with 2, 4, 3 |
| 7 | Return values | 4 coins along a corridor, star at the end | **a function that returns a value** | `pick_up()` ×4, `say(str(coins_collected()))` |
| 8 | Return values in a condition | two variants chosen at random on reset: (A) corridor 3 east then 2 more east to the star; (B) corridor 3 east, then a wall, star 2 cells north | **a boolean return value as an `if` condition** | `forward(3)`, `if is_wall_ahead(): turn_left()`, `forward(2)` |
| 9 | For loops | a square of coins, 4 per side | `for` (S6) | `func side():` … `for i in range(4): side()` |
| 10 | While loops | three variants: corridor length 4, 7, 10 | `while` (cycle 2) | `while not is_wall_ahead(): forward()` |

Level 8's randomness is the point: the only program that solves it every time is one
that *asks*. The notes tell Neil to show a hard-coded `turn_left()` first — it works
half the time, which is a better lesson than never working.

**Headless self-test** (`robot_selftest.gd`, `extends SceneTree`, run with
`godot --headless --path . --script res://functions/robot_selftest.gd`). The grid
state and the trace live in a plain `RefCounted` class (`robot_model.gd`,
`class_name RobotModel`), and the engine's API functions (`forward()`, `is_wall_ahead()`
and the rest) touch only the model and the trace — never child nodes — so a solution
script can be instantiated outside the scene tree with
`load("res://functions/solutions/level_03.gd").new()`, given a level with
`load_level(3, variant)`, and run with `run()`, then freed. For each level the
self-test does exactly that against every map variant (level 8 ×2, level 10 ×3) and
asserts: completed, not crashed, not overflowed. It prints one line per run and calls
`quit(1)` on any failure, `quit(0)` otherwise. This is how the coding session proves
the engine works without rendering anything.

### 4.4 Return Values (`return_values.gd`, `my_functions.gd`)

The student implements six functions; the scene calls each with test inputs and shows
a results table. Also makes the `print`-instead-of-`return` mistake visible.

Student script (the student copy ships with signatures, comments and `pass`):

```gdscript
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
```

Engine: `return_values.tscn` root `ReturnValues` (Control) with `my_functions.gd`
attached to a child `MyFunctions` (Node); a `GridContainer` table with columns
**function · arguments · expected · returned · result**. Test cases are a `const`
array of `{ "fn": "double", "args": [4], "expected": 8 }`; `random_spot` is tested
by calling it 20 times and checking type and range instead of a fixed value. For each
row: `not $MyFunctions.has_method(fn)` → grey *"not defined"*; else
`$MyFunctions.callv(fn, args)`; `null` →
red *"returned nothing — did you print instead of return?"*; wrong → red with the
returned value; correct → green. A **Run tests** button and `SPACE` re-run without
restarting. A small diagram (input on the left, function box in the middle, return
value on the right; `ColorRect`s and labels, 0.4 s tween) animates the current row.

### 4.5 Loops & Arrays (`loops_and_arrays.gd`)

Kept small; session 6 only needs students to *read* loops in the cookbook.

Member variables: `var how_many := 5`, `var names := ["Amy", "Ben", "Cho"]`,
`var gap := 60`. `_ready()` draws `how_many` rectangles in a row with
`for i in range(how_many)` (index shown in each) and a column of labels with
`for name in names`. Key-driven part in the §4.2 style, with the statement shown:
`1` → `names.append("Dan")`, `2` → `names.pop_back()`, `3` → `print(names.size())`,
`4` → `print(names[0])`, `5` → `print(names[99])` — the out-of-range error, read
together; `6` → `how_many += 1` and redraw.

### 4.6 Student copy rules

`concepts_student/` is `concepts_teacher/` with: `solutions/` removed; `my_robot.gd`
reduced to the banner, `var level := 1`, `var paint_colour`, and `func run():` with
`pass` and a two-line comment; `my_functions.gd` reduced to the six typed signatures
with their comment and `pass`; `variables_and_types.gd`, `assignment_and_scope.gd`,
`loops_and_arrays.gd` unchanged (teacher-driven demos students then modify). Zip as
`concepts_student.zip` without `.godot/`.

### 4.7 What Neil checks in the editor

Per scene: it opens from the menu and directly with F6; every key in the tables does
what the table says; the robot replay is readable at default speed; a crash animates
and stops; level 8 varies on reset; the return-values table turns green with the
teacher `my_functions.gd` and shows "not defined" with the student one.

---

## 5. Catcher (sessions 3–5) — spec

Built like Pong: `catcher_teacher/` finished; three student stages
`catcher_student_s3/`, `_s4/`, `_s5/`, each containing the previous session's finished
code so a missed week never strands anyone. Neil wires the trees; if the coding session
authors them, use `ColorRect` placeholders and note that Neil re-skins.

Tree at session 5:

```
Main                (Node2D)            main.gd
 ├── Background     (ColorRect)         1152×648
 ├── Basket         (Area2D)            basket.gd          ← student, S3
 │    ├── ColorRect                     120×24
 │    └── CollisionShape2D              RectangleShape2D 120×24
 ├── SpawnTimer     (Timer)             wait 1.0, autostart   ← S4
 └── UI             (CanvasLayer)
      ├── ScoreLabel  (Label)  top-left, 40 px
      ├── LivesLabel  (Label)  top-right, 40 px
      └── Message     (Label)  centred, 34 px

falling_thing.tscn  (Area2D)            falling_thing.gd   ← S4 (scene), S5 (is_bomb)
 ├── ColorRect                           40×40
 └── CollisionShape2D                    RectangleShape2D 40×40
```

Session 3's student project has a single `Apple` (Area2D) directly under `Main`; in
session 4 it becomes `falling_thing.tscn` (Neil shows Save Branch as Scene).

Input map: `left` = A and ←, `right` = D and →. `ui_accept` restarts.

Student code by session, in the order it is typed:

| S | Script | Steps (run after each) | Concepts |
|---|---|---|---|
| 3 | `basket.gd` | `var speed := 400.0`; `_process(delta)`: `if Input.is_action_pressed("left"): position.x -= speed * delta` (and `right`); `position.x = clamp(position.x, 60, 1092)` | variables, `delta`, `if` |
| 3 | `main.gd` | `var fall_speed := 250.0`; `var score := 0`; `_process`: `$Apple.position.y += fall_speed * delta`; `func reset_apple():` random x, `y = -40`; `if $Apple.position.y > 700: reset_apple()`; `_on_basket_area_entered(area)`: `score += 1`, update label, `reset_apple()` | first function definition, signal |
| 4 | `main.gd` | `var thing_scene := preload("res://falling_thing.tscn")`; `func spawn_thing():` instantiate, random x, `add_child`; `_on_spawn_timer_timeout()` → `spawn_thing()`; delete the single Apple and `reset_apple()` | instancing; extension `spawn_thing(size)` |
| 4 | `falling_thing.gd` | `var fall_speed := 250.0`; `_process`: move down; `if position.y > 700: queue_free()` | scenes as templates |
| 5 | `falling_thing.gd` | `var is_bomb := false`; `_ready()`: `if randf() < 0.2:` set `is_bomb = true` and `$ColorRect.color = Color.BLACK` | bool, `if` |
| 5 | `main.gd` | `var lives := 3`; on catch: `if area.is_bomb: lives -= 1` `else: score += 1`; `area.queue_free()`; `func is_game_over() -> bool: return lives <= 0`; `func game_over():` stop timer, show message; `_process`: `if Input.is_action_just_pressed("ui_accept") and is_game_over(): get_tree().reload_current_scene()`; `$SpawnTimer.wait_time *= 0.97` per catch | return values, `else`, comparisons |

Docs: `TEACHER_NOTES.md` covering all three sessions (one running-order table each),
`STUDENT_HANDOUT_S3.md`, `_S4.md`, `_S5.md`, `preview.png`.

---

## 5b. Space Invaders (sessions 6–7) — spec

Classic Space Invaders, built like Catcher: `06_invaders/invaders_teacher/` finished;
two student stages `invaders_student_s6/` (start of session 6) and `_s7/` (session 6
finished). Purpose: **loops and arrays in a game that needs them**, while reusing
instancing and functions with parameters.

Tree at session 7:

```
Main                (Node2D)            main.gd
 ├── Background     (ColorRect)         1152×648
 ├── Ship           (Area2D)            ship.gd            ← student, S6 (moves like the basket, SPACE shoots)
 │    ├── ColorRect                     60×24
 │    └── CollisionShape2D              RectangleShape2D 60×24
 ├── Aliens         (Node2D)            empty; aliens are added here in code
 ├── StepTimer      (Timer)             wait 0.6, autostart  ← the block steps on each timeout
 └── UI             (CanvasLayer)       ScoreLabel · LivesLabel · Message

alien.tscn   (Area2D)  alien.gd    40×32 ColorRect, colour set by row       ← S6
bullet.tscn  (Area2D)  bullet.gd   6×18 ColorRect, moves up, queue_free off-screen  ← S6
```

Input map: `left`, `right` as Catcher; `shoot` = SPACE (physical keycode); `ui_accept`
restarts after game over, so `shoot` must be ignored while the game is over.

Student code by session, in the order it is typed:

| S | Script | Steps (run after each) | Concepts |
|---|---|---|---|
| 6 | `main.gd` | `var alien_scene := preload(...)`; `var aliens := []`; `const ROWS := 3`, `const COLUMNS := 8`; `var row_colours := [Color.RED, Color.YELLOW, Color.GREEN]`; `var row_points := [30, 20, 10]`; `func spawn_alien(col: int, row: int)`: instantiate, `position = Vector2(200 + col * 96, 100 + row * 64)`, `colour = row_colours[row]`, `points = row_points[row]`, `$Aliens.add_child`, `aliens.append(alien)`; `_ready()`: `for row in range(ROWS): for col in range(COLUMNS): spawn_alien(col, row)` | **nested `for`**, **array index**, `append`, parameters |
| 6 | `main.gd` | `var direction := 1`; `var step := 16`; `_on_step_timer_timeout()`: `for alien in aliens: alien.position.x += step * direction` | **`for` over an array** |
| 6 | `ship.gd` | move as the basket; `if Input.is_action_just_pressed("shoot"): shoot()`; `func shoot()`: instantiate bullet at `position`, `get_parent().add_child(bullet)` | reuse |
| 6 | `bullet.gd` | `_process`: `position.y -= 600 * delta`; `if position.y < -20: queue_free()`; `_on_area_entered(area)`: `area.hit()` then `queue_free()` | reuse |
| 6 | `alien.gd` | `var points := 10`; `func hit()`: `get_parent().get_parent().alien_hit(self)`; `main.gd`: `func alien_hit(alien)`: `score += alien.points`, `aliens.erase(alien)`, `alien.queue_free()`, update label | **`erase`** |
| 7 | `main.gd` | in the step: find whether any alien is past an edge with a `for` loop and a flag (`var at_edge := false`); if so `direction *= -1` and `for alien in aliens: alien.position.y += 32`; if any `alien.position.y > 540`: `game_over()` | loop with a flag, `if` inside a loop |
| 7 | `main.gd` | `func is_wave_cleared() -> bool: return aliens.is_empty()`; on clear: `wave += 1`, `$StepTimer.wait_time *= 0.8`, rebuild the grid (the same two loops, now in `func spawn_wave()`); `lives`, restart on SPACE as Catcher | **`is_empty()`**, functions again |
| 7 ext | `alien.gd` / `main.gd` | aliens shoot back: a second Timer picks `aliens.pick_random()` and it drops a bomb; `aliens.size()` drives the step speed | `pick_random`, `size()` |

Docs: `TEACHER_NOTES.md` (two running orders), `STUDENT_HANDOUT_S6.md`, `_S7.md`,
`preview.png`. Definition of done as §0; add a headless behavioural test like Catcher's:
grid count = `ROWS * COLUMNS`, a step moves every alien, a hit removes one from the array
and scores its row's points, clearing the array raises the wave.

## 6. Team build kit (`05_team_kit/`) — spec

### Recipe menu

| Recipe | Player does | Loses when | Core tree | Why it's finishable |
|---|---|---|---|---|
| **Catcher+** | moves a catcher, collects good things, avoids bad | lives reach 0 | Player (Area2D), FallingThing scene, SpawnTimer, UI | Catcher with their own theme, rules and one twist |
| **Dodge** | moves in four directions; things fly across or chase | touched | Player (Area2D), Enemy scene (straight line or toward the player), SpawnTimer, survival time as score | same nodes as Catcher, different movement |
| **Whack+** | clicks targets that appear, vanish, move | time runs out | Target scene (TextureButton), Timer, UI | whack-a-mole with instancing, combos, bombs |

Each recipe card has the three build milestones and a **must-have / nice-to-have**
split; must-have equals the session-7 milestone.

### Kit contents

- `team_kit/` Godot project: `main.tscn` with `Background`, `UI` (`ScoreLabel`,
  `LivesLabel`, `Message`) and `SpawnTimer` wired; empty `player.tscn` and `thing.tscn`
  (Area2D + ColorRect + CollisionShape2D); input map `left` / `right` / `up` / `down` /
  `action`; `sounds/` (Pong's three plus four new ones); `art/` — about 30 small SVGs in
  one flat style: characters, fruit, bombs, stars, hearts, coins, a few backgrounds.
- `COOKBOOK.md` (printed; one recipe per half page, each naming the node it needs and
  giving the exact code using the kit's node names): move with keys · move toward a
  point · spawn from a timer · random position · score label · lives and game over ·
  restart on SPACE · countdown timer · play a sound · scale up / down · get faster over
  time · hide and show · second player · title screen and start button.
- `RECIPES.md` — the three cards. `SCOPE_SHEET.md`, `PEER_REVIEW.md` — A5, printable.

---

## 7. Additional layers — brainstorm

Tagged **C1** (this cycle), **C2**, or **later**.

**Tool layers (things to build)**

- **Bug Hunt** (C2, high value): a small finished game with eight planted bugs from
  typo to logic error, one error message each; fixing each one unlocks a feature.
  Reading errors as a skill, not a rescue.
- **Predict–run–explain cards** (C1): for every step in every session, three boxes —
  prediction / result / why. Two minutes each time.
- **Node-a-session cards** (C1): one node per session on an index card — its one job,
  most useful property, most useful signal. `Label`, `Timer`, `Area2D`, `Button`,
  `AudioStreamPlayer`, `Sprite2D`, `CanvasLayer`, `AnimationPlayer`.
- **Cookbook** (C1, in the kit) growing into a class-written **wiki** (C2).
- **Starter quiz deck** (C2): ten lines of code on a slide, "what does this print?", as
  a two-minute session opener.

**Concept layers**

- **Debugging as a first-class skill** (C1): `print`, the error panel, line numbers; in
  C2 breakpoints and the Remote scene tree.
- **Reading before writing** (C1): each session opens by reading one function of the
  finished game aloud and narrating it.
- **Maths bridges** (C1/C2): coordinates and the inverted y-axis (S1), negative numbers
  (S1), randomness and fairness (S2, S5), speed = distance / time and `delta` (S3),
  percentages for difficulty ramps (S5), vectors and angles (C2, Pong's ball).
- **Design** (C1 S6, C2): what makes a game fun, difficulty curves, feedback, fairness.
  One ten-minute conversation per cycle, tied to the build.
- **Naming** (C1): the only style rule this year — descriptive names. `speed` not `s`,
  `spawn_apple()` not `func1()`.
- **Custom signals** (C2): `signal caught` from the thing to the game.
- **State with `enum`** (C2): `MENU`, `PLAYING`, `GAME_OVER`.

**Game layers (menus for later cycles)**

Breakout (Pong's ball meets whack-a-mole's targets — C2), Snake (arrays — C2), Flappy
(gravity, one button — C2), space shooter (spawning both ways — C2), top-down maze with
`TileMap` (C2), endless runner (C2, needs scrolling), clicker / idle (C2, timers and big
numbers), two-player tag, memory match (arrays — C2), rhythm tap (timers — later),
platformer (`CharacterBody2D` — C2/C3).

**Classroom-routine layers**

Standups (C1 build sessions); pair programming with Driver / Navigator swaps every
15 minutes (C1); fewest-lines races (Functions, C1); two-line reflection journals (C1);
a gallery wall of screenshots and best functions (C1); a parents' / school showcase
with web exports (C3).

**Stretch layers**

HTML5 export so students play at home (C3); making their own SVG art and sounds (C2,
an art day inside the build week); a "save a dated copy of the project" ritual from
session 7 so a broken build can be recovered (C1).

---

## 8. Cycles 2 and 3 — sketch

**Cycle 2 (S11–20).** Rebuild Pong's `ball.gd` as a class over two sessions (vectors,
`move_and_collide`, `bounce`, the paddle-angle trick) — every line is readable now.
Then a scrolling game (endless runner or platformer) over three sessions introducing
`CharacterBody2D` gravity, `Camera2D`, `TileMap`, `AnimationPlayer`, custom signals,
`enum` state, `while`, dictionaries. Functions levels 9–10 and a new Signals scene in
the Concepts project land here. Toolbox day, team build 2 from a harder menu (Breakout,
runner, shooter, two-player versus), arcade day.

**Cycle 3 (S21–26).** Polish one game per team: title screens, sound, difficulty tuning,
a bug-hunt pass on each other's projects, web export, showcase.

---

## 9. Order of work for the coding session

Do these in order; each is useful on its own. Every task ends with the §0 validation
commands and the definition of done. Do not start §5 or §6 until §4 is accepted.

1. **Project skeleton.** `03_concepts/concepts_teacher/` with `project.godot` (copied
   from `02_whack_a_mole/mole_student/project.godot`, renamed), `icon.svg`,
   `.gitignore`, `.gitattributes`, `menu.tscn` / `menu.gd` with five buttons calling
   `get_tree().change_scene_to_file(...)`, and five empty scenes. Import clean.
2. **Variables & Types** (§4.1). Include the six break-it errors verbatim in the notes.
3. **Assignment & Scope** (§4.2). Key table exactly as specified.
4. **Functions** (§4.3). `robot_model.gd` first (pure logic), then `robot_selftest.gd`
   and `levels.gd` with all ten levels, then `solutions/`, then the self-test passing for
   every level and variant, and only then `robot_engine.gd` (scene, replay, status bar,
   controls, line counter) and `robot.tscn`.
5. **Return Values** (§4.4). Test table, `has_method` / `callv`, the null message, the
   `random_spot` range test, the diagram.
6. **Loops & Arrays** (§4.5).
7. **Student copy + zip** (§4.6). Import and `--quit-after` on the student copy too.
8. **Docs.** `TEACHER_NOTES.md` in the voice of `01_pong/TEACHER_NOTES.md`;
   `FUNCTIONS_CARD.md` and `RETURN_VALUES_CARD.md` in the voice of
   `02_whack_a_mole/RECIPE_CARD.md`. Include §4.7 as a checklist for Neil.
9. **Catcher** (§5): teacher project, three student stages, notes, three handouts. *(built 2026-09-15)*
9b. **Space Invaders** (§5b): teacher project, two student stages, notes, two handouts, behavioural test.
10. **Team kit** (§6): kit project, art, cookbook, cards.

Status 2026-09-15 (end of day): every task above is built and validated headlessly —
`03_concepts/` (teacher, student, zip, notes, two cards), `04_catcher/`, `06_invaders/`,
`05_team_kit/`. What remains is Neil's: editor testing of feel, fonts and layout, the
`preview.png` screenshots, and any fix-up list that comes out of testing.

Status 2026-09-18: extensions pass done. Every activity now has tiered stretch work
(**1** change a number · **2** write from a known pattern · **3** design something new):
Pong `CHALLENGES.md` (nine tier-3 items up to a computer opponent and two balls) and a
ball-trap fix in `ball.gd`; a `gravity` variable in Variables & Types; robot bonus levels
11–13 plus golf rules; two ★ bonus rows in Return Values; finished-early lists for
Catcher III and Space Invaders II with tested code in the notes; cookbook recipes 18–20
and an "if you're ahead" line per recipe; a mentor-role section in every TEACHER_NOTES.
The two Pong `.docx` files are stale against their `.md`.

Status 2026-09-18 (evening, after teaching session 1): session 1 was too much at once for
a class that had never coded, and copying the project ate the start. Fixes made:
a new **First Steps** lab (§4.0) is now session 2 — open a script, change a number, press
F5, read the red text — with `03_concepts/FIRST_STEPS_CARD.md` and a teacher section that
assumes nothing; every lab segment now runs **I do / we do / you do** and says so; §2 and
§3 renumbered to 13 sessions with each concept sitting on the game that needs it
(see the folder-to-session map in §3). Folder names keep their old suffixes.

### Kick-off prompt for the coding session

> Read `00_course/ECA_PLAN_CYCLE_1.md` in full, then the files §0 tells you to read.
> Build §9 task 1, validate it with the §0 commands, and stop for review before task 2.
> Follow the house conventions in §0 exactly; use the concept names in the spec as the
> names of scenes, files, menu buttons and headings. Ask nothing that the document
> already answers.
