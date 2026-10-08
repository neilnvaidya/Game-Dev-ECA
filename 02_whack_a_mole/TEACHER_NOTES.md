# Session 3 — The Tree, Nodes, and Whack-a-Mole


> **Session numbers moved on 2026-09-18** when the First Steps lab became session 2.
> This game is now **session 3**. The folder and file names keep their old suffixes on purpose — don't rename them.

**Game Dev ECA · Godot 4.7 · Primary 5–6 · ~90 minutes**

Session 1 was *"type what I type."* Session 2 is *"I built this."* They add every node
themselves, attach the script themselves, connect the signals themselves, and write
eleven lines of code. Everything else this term stands on it.

---

## What's in this folder

| File | What it is |
|---|---|
| `mole_teacher/` | The finished game. Your reference and your demo. |
| `mole_student/` | Art imported, **empty scene** — just a `Main` node. They build the rest. |
| `mole_student.zip` | Same, zipped for the lab machines. |
| `RECIPE_CARD.md` | **Print one per student.** The tree, the exact node names, and the four code steps. |
| `preview.png` | What the finished game looks like. |

---

## The three ideas this session teaches

1. **A node does one job.** Godot has hundreds of nodes and each one is a specialist. `Label` only knows how to show words. `Timer` only knows how to count. You build a game by hiring a team.
2. **Children go where their parent goes.**
3. **A signal is a node shouting "something just happened!"** This is the big one. Everything from here on uses signals.

---

## Running order

The concepts come first this session, so the game gets about an hour:

| Time | What |
|---|---|
| 0–10 | **Assignment & Scope** (concepts, projector). Finish on the `R` key: `count` forgets, `score` remembers. |
| 10–25 | **Robot levels 1 and 2** (concepts). Calling functions: `forward()`, `turn_right()`. |
| 25–30 | Demo the finished mole game on the projector. Two students race for high score. |
| 30–40 | They build the tree from the card. |
| 40–50 | Attach script, connect the two signals. |
| 50–65 | The four code steps, one at a time, running after each. |
| 65–90 | **Make it yours.** |

The tree warm-up below is optional now. Use it only if time allows, and call it the
"ColorRect person", not a robot, so it doesn't get mixed up with the robot levels.

---

## The tree warm-up (optional, 10 min, no code)

Open a throwaway scene. `Node2D` root, then add `ColorRect` children — body, head, two arms.
Ugly is fine. Then add one small `ColorRect` **parented to the head** as a hat.

Now:

- **Drag the root.** Everything moves together. → *"Children go where their parent goes."*
- **Rotate the root.** The whole robot spins. Kids love this.
- **Rotate just the head.** The hat comes with it. The arms don't.
- **Ask: why did the hat move but not the arms?** Let them answer. That's the whole lesson.

Then delete it without saving. Point made in ten minutes, and everyone has already
added five nodes before it mattered.

> Worth saying out loud: *"The tree isn't a list. It's a family."*

---

## Things worth saying while they build

- **Select the parent first, then press +.** Half of all "mine's wrong" is a node added in the wrong place. Show them they can drag nodes around the tree to fix it.
- **Why `CanvasLayer` for the UI?** Because score and time shouldn't move when the game world moves. Later, when we have a camera that follows a player, this is what stops the score sliding off the screen.
- **Why `TextureButton` and not a picture?** A `Sprite2D` can't be clicked — showing a picture is its only job. A button's job is noticing clicks. Pick the node that does the job you need.
- **Naming.** Say clearly: *"Your code is going to look for a node called `ScoreLabel`. If you call it something else, the code won't find it."* This makes the later error message make sense instead of feeling random.

---

## Connecting a signal (do this slowly on the projector)

> Godot 4.7 may write `func _on_mole_pressed() -> void:` when it connects a signal. We
> don't write types this term. Either tell them to delete `-> void` (the card says so), or
> turn it off on each machine: **Editor → Editor Settings → Text Editor → Completion →
> Add Type Hints** off. Check on a lab machine before the session.

Select `Mole` → **Node** tab, top right next to Inspector → double-click **pressed** → pick `Main` → **Connect**.

Godot writes `func _on_mole_pressed():` into the script for you, and puts a small green
icon next to `Mole` in the tree. **Point at the green icon.** That icon is how they'll
check their own work for the rest of the course.

---

## The four code steps

Full code is on the recipe card. Run the game after **every** step — that's the point of
splitting it up.

**Step 1** is `print("Ouch!")` and nothing else. Resist the urge to skip it. Watching
"Ouch!" appear in the Output panel is the moment signals become real, and it's also the
first time they meet `print` — which is the debugging tool they'll use all year.

**Step 2** is one line and turns it into an actual game. Expect noise. Let it happen.

**Step 3** adds the score. `var score = 0` goes at the **top** of the file, not inside a
function — this trips people up. Point back to Assignment & Scope from the start of the
lesson: *"Remember `count` always printing 1? Inside a function it's forgotten. `score`
lives at the top so it remembers."*

**Step 4** adds the clock. Two things to flag:

- `GameTimer` must have **One Shot ON**. If it's off, the timer restarts itself and wipes the "Time's up!" message. (I hit exactly this while building it.)
- `int(...)` is there to turn `29.9847` into `29`. Ask them what it looks like without it — it's a fun thing to see once.

---

## Problems you'll actually see

| What they see | What happened | Fix |
|---|---|---|
| `Node not found: "UI/ScoreLabel"` | Name spelled wrong, or the Label is a child of `Main` instead of `UI` | Rename, or drag it onto `UI` |
| Clicking does nothing | Signal not connected | Look for the green icon next to `Mole` |
| Two `_on_mole_pressed` functions | Connected the signal twice | Delete the empty one |
| The mole is invisible | No texture in **Texture → Normal** | Drag `art/mole.svg` in |
| The mole jumps half off the screen | `randi_range` numbers too big | Max 980 across, 480 down |
| Score label never changes | Edited the Label's Text in the Inspector instead of in code | Both work — but code wins at runtime |
| `Unindent does not match` | Mixed tabs and spaces | Select all → `Ctrl/Cmd + I` |
| Timer says "Time's up!" then starts again | **One Shot** is off | Tick it |

---

## Extensions for the last 30 minutes

Ordered easiest to hardest. All on the recipe card, code here for you:

**Shrinking mole** (one line — the best value change in the whole session):

```gdscript
	$Mole.scale *= 0.95
```

**Restart with SPACE:**

```gdscript
func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().reload_current_scene()
```

**A bomb that costs points** — add a second `TextureButton` called `Bomb` using
`art/bomb.svg`, connect its `pressed` signal, and:

```gdscript
func _on_bomb_pressed():
	score -= 3
	$UI/ScoreLabel.text = "Score: " + str(score)
	$Bomb.position = Vector2(randi_range(40, 980), randi_range(120, 480))
```

This one is worth steering the confident students towards — it's the first time they
*repeat a pattern on their own*, which is exactly the player-2 move from session 1.

---

## Plant this before they leave

> *"There's only ever one mole. Next week we make them come from nowhere."*

That limitation is the hook for sessions 4–6, where instancing turns "a game I was shown
how to build" into "any game I can think of."

---

## Where this sits in the course

| Session | Focus | New idea |
|---|---|---|
| 1 | Pong paddles | keyboard input, `move_and_slide` |
| 2 | First Steps | the editor, a variable, `print`, errors |
| **3** | **Assignment & Scope, robot 1–2, Whack-a-mole** | **`+=`, scope, calling functions, the tree, signals, `Timer`** |
| 4 | Catcher I | defining a function, `delta`, `Area2D` collision |
| 5 | Catcher II | parameters, **instancing**, `queue_free()` |
| 6 | Catcher III | return values, conditionals, game over |
| 7+ | Space Invaders | loops and arrays |
