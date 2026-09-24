# Recipe Menu — pick one

**Game Dev ECA · team build · three sessions**

Each recipe is a game you already know how to build, with your own theme, rules and one
twist. The **must-have** list is session 9's milestone. Everything else is a bonus.

---

## Recipe A — Catcher+

*Move a catcher. Collect good things. Avoid bad things.*

| | |
|---|---|
| Player does | moves left and right (or all four ways) |
| Loses when | lives reach 0 |
| Tree | `Player` (Area2D) · `thing.tscn` · `SpawnTimer` · `UI` |
| You already built it as | Catcher (sessions 3–5) |

**Must-have (session 9 — playable):** player moves · things fall from the timer ·
catching one scores · score shows

**Session 10 — a game:** bad things cost a life · game over · restart on SPACE · it gets
faster

**Session 11 — yours:** title screen · a sound on catch and on hurt · your art · tuned
speeds · **one twist**

Twist ideas: a golden thing worth 10 · things that drift sideways · a power-up that makes
the player wider for five seconds · two players sharing the screen

**If you're ahead (session 11+):** a power-up that wears off (recipe 18) · a boss thing
that takes 10 catches to fill your basket (19) · a high score across restarts (20) · a
second level: after 20 points, new colours and double speed

Cookbook recipes: 1 · 3 · 5 · 6 · 7 · 8 · 10 · 12 · 16

---

## Recipe B — Dodge

*Move in four directions. Things fly across the screen, or chase you. Don't get touched.*

| | |
|---|---|
| Player does | moves in four directions |
| Loses when | touched (three touches, or one) |
| Wins / scores | survives — the score is time, or things dodged |
| Tree | `Player` (Area2D) · `thing.tscn` (straight line, or toward the player) · `SpawnTimer` · `UI` |
| You already built it as | Catcher's nodes, with different movement |

**Must-have (session 9 — playable):** player moves four ways · things come in from the
edges · touching one costs a life · a score that counts up

**Session 10 — a game:** game over · restart · more things over time · a chaser

**Session 11 — yours:** title · sounds · art · a safe zone, a shield, or a dash · **one
twist**

Twist ideas: things that bounce off the walls · a bomb that clears the screen once ·
survive 60 seconds to win (recipe 9) · two players, last one standing

**If you're ahead (session 11+):** a shield power-up that wears off (18) · a boss chaser
that takes three dashes to kill (19) · best time across restarts (20) · a second player
(15), last one standing

Cookbook recipes: 1 · 2 · 3 · 4 · 5 · 6 · 7 · 8 · 9 · 12

---

## Recipe C — Whack+

*Click targets that appear, vanish, and move.*

| | |
|---|---|
| Player does | clicks |
| Loses when | time runs out (or misses three) |
| Tree | `thing.tscn` as a `TextureButton` · `SpawnTimer` · `GameTimer` · `UI` |
| You already built it as | Whack-a-Mole (session 2), now with instancing |

**Must-have (session 9 — playable):** targets appear from the timer at random places ·
clicking one removes it and scores · score shows

**Session 10 — a game:** targets vanish after a moment if you miss them · a 30-second
clock · game over · restart · faster over time

**Session 11 — yours:** title · sounds · art · bombs that cost points · **one twist**

Twist ideas: combos (three in a row doubles the points) · targets that shrink · a golden
target · a target that moves while you chase it

**If you're ahead (session 11+):** a frenzy mode for five seconds (18) · a boss target
that needs five clicks (19) · high score across restarts (20) · targets that move while
you chase them

Cookbook recipes: 3 · 4 · 5 · 9 · 12 · 13 · 14 · 16

---

## Whatever you pick

- **Name it** on the scope sheet before you write a line of code.
- **Run after every step.** Nobody types more than four lines without pressing F5.
- **Roles rotate** every session: Driver (types) · Navigator (reads the cookbook, checks
  the plan) · Designer (art, sounds, tuning, the instruction card).
- **Save a dated copy** of the project folder at the end of every session.
