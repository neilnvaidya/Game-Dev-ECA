# Clicker — Card

Name: ______________________

## 1. Build the tree

- Click **Main**, then **+**, and add a **Button**.
- Click **Main**, then **+**, and add a **Label**.
- Click **Button**. In the Inspector, set **Text** to **Click me!**. Drag it to the middle.
- Click **Label**. Set **Text** to **0**.

Keep the names **Button** and **Label**.

## 2. Script and signal

- Right-click **Main** → **Attach Script** → Template **Empty** → **Create**.
- Click **Button** → **Node** tab → double-click **pressed** → **Connect**.

## 3. Count the clicks

Make your script look exactly like this:

```gdscript
extends Node2D

var clicks = 0


func _on_button_pressed():
	clicks += 1
	$Label.text = str(clicks)
```

Press **F5** and click.

`$Label.text` means: the node called **Label**, its **text**.

---

## 4. Your goals

Pick a node. Pick one of its values. Change it.

- [ ] When you click, the button's **text** changes.
- [ ] Every click, the button gets bigger. Use its **scale**.
- [ ] Every click, the button jumps somewhere new. Use its **position**.
- [ ] After 10 clicks, the button turns gold. Use its **modulate** and an **if**.
- [ ] At 50 clicks, the label says **You win!**
- [ ] My own idea: _______________________________________________

## Things you can use

| What | Example |
|---|---|
| text | `"Ouch!"` |
| a size | `Vector2(1.5, 1.5)` |
| a place | `Vector2(300, 200)` |
| a random number | `randi_range(40, 900)` |
| a colour | `Color.GOLD` |

An **if**:

```gdscript
	if clicks == 3:
		$Label.text = "Three!"
```

---

## If it breaks

| Red text says | Do this |
|---|---|
| `Node not found` | Check the name in the tree |
| Nothing happens when I click | Connect the signal. Look for the green icon next to Button |
| `Invalid assignment ... type 'int'` | Use `str(clicks)` |
| `Unindent does not match` | Use **Tab** at the start of the line |
| `Expected ":"` | `if` and `func` lines end with `:` |
| Godot wrote `-> void` | Delete it |
