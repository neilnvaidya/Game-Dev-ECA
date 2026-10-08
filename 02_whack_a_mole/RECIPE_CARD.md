# Whack-a-Mole — Build Card

Name: ______________________

You are going to build this game **from nothing**. Follow the card exactly.

---

## 1. The tree you are making

```
Main              (Node2D)
 ├── Mole         (TextureButton)
 ├── GameTimer    (Timer)
 └── UI           (CanvasLayer)
      ├── ScoreLabel   (Label)
      └── TimeLabel    (Label)
```

> ⚠️ **Spelling matters.** Your code finds nodes by their names.
> `ScoreLabel` is not the same as `Scorelabel` or `Score Label`.

---

## 2. Build it, node by node

`Main` is already there. For each new node: **select the parent first**, then click the **+** button (Add Child Node).

| # | Select this | Add this | Rename it to | Then set |
|---|---|---|---|---|
| 1 | `Main` | TextureButton | **Mole** | Inspector → **Texture → Normal** → drag `art/mole.svg` into the slot |
| 2 | `Main` | Timer | **GameTimer** | **Wait Time** = `30` · **One Shot** = ON · **Autostart** = ON |
| 3 | `Main` | CanvasLayer | **UI** | — |
| 4 | `UI` | Label | **ScoreLabel** | **Text** = `Score: 0` · Theme Overrides → Font Sizes → **Font Size** = `40` · drag it to the top-left |
| 5 | `UI` | Label | **TimeLabel** | **Text** = `Time: 30` · **Font Size** = `40` · drag it to the top-right |

Press **F5** now. You should see a mole and two labels. Nothing happens when you click — that's next.

---

## 3. Attach the script

Right-click **Main** → **Attach Script** → set Template to **Empty** → **Create**.

You should get a file called `main.gd` with one line in it: `extends Node2D`

---

## 4. Connect the signals

A **signal** is a node saying *"something just happened!"*

Select **Mole** → click the **Node** tab (it's next to Inspector, top right) → double-click **pressed** → pick **Main** → **Connect**.

Do the same for **GameTimer** → **timeout** → **Main** → **Connect**.

Godot writes the empty functions into your script for you. A little green icon appears next to `Mole` and `GameTimer` in the tree.

If Godot writes `-> void` after the brackets, like `func _on_mole_pressed() -> void:`, delete
the `-> void`. Your code should look like this card.

---

## 5. The code — four steps. Run it after every single one.

### Step 1 — does it even work?

```gdscript
func _on_mole_pressed():
	print("Ouch!")
```

Run it. Click the mole. Look at the **Output** panel at the bottom.

*That is a signal.* The button told your script something happened.

### Step 2 — make it a game

Swap the `print` line for this:

```gdscript
func _on_mole_pressed():
	$Mole.position = Vector2(randi_range(40, 980), randi_range(120, 480))
```

Run it. Congratulations, that's a game.

### Step 3 — keep score

```gdscript
var score = 0


func _on_mole_pressed():
	score += 1
	$UI/ScoreLabel.text = "Score: " + str(score)
	$Mole.position = Vector2(randi_range(40, 980), randi_range(120, 480))
```

`var score = 0` goes at the **top** of the file, under `extends Node2D`.

### Step 4 — add the clock

```gdscript
func _on_game_timer_timeout():
	$Mole.hide()
	$UI/TimeLabel.text = "Time's up!"


func _process(_delta):
	if not $GameTimer.is_stopped():
		$UI/TimeLabel.text = "Time: " + str(int($GameTimer.time_left))
```

Done. **Eleven lines of code and you built every part of it.**

---

## Checklist ✅

- [ ] All 6 nodes are in the tree, spelled exactly right
- [ ] The mole shows a picture
- [ ] Clicking the mole makes it jump
- [ ] The score goes up
- [ ] The clock counts down from 30
- [ ] "Time's up!" appears and the mole disappears
- [ ] I played it and beat someone's score

My best score: __________

---

## If it breaks

**Read the red text at the bottom.** It tells you what and where.

| Message | What it means |
|---|---|
| `Node not found: "UI/ScoreLabel"` | A node name is spelled wrong, or it's in the wrong parent |
| `Invalid access to property 'text'` | You're pointing at the wrong node |
| Nothing happens when I click | The signal isn't connected — check for the green icon in the tree |
| `Unindent does not match` | Use **Tab** to indent, not the space bar |
| The mole jumps off the screen | Check your two `randi_range` numbers |

---

## Finished early? Make it yours

1. Change the picture — try `art/bomb.svg` or `art/star.svg`
2. Make the mole **shrink** every hit: add `$Mole.scale *= 0.95`
3. Give yourself more or less time — change **Wait Time**
4. Make the mole worth 5 points instead of 1
5. Change the background colour: **Project → Project Settings → Rendering → Environment → Default Clear Color**
6. Add a second mole (you'll need a second signal, and a second `_on_..._pressed` function)
7. Restart with SPACE:

```gdscript
func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().reload_current_scene()
```

Write down what you changed: ______________________________________
