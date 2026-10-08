# First Steps — Card

Name: ______________________     Machine: ______

---

## Get to the code

1. In the **Scene** panel (top left), click **FirstSteps**.
2. Click the little **scroll icon** 📜 next to it. The code appears.
3. Press **F5**. An orange square slides across. Press **F8** to stop.

**Rule for the whole term:** change one thing, press F5, look. Then change the next thing.

---

## We do (together)

```gdscript
var speed = 100.0
```

`speed` is a **variable**: a name with a value inside. Change `100.0` to `400.0`. F5.

```gdscript
	print("hello")
```

`print` writes in the **Output** panel at the bottom. Remove the `#` in front of it. F5.
Find the word hello at the bottom of the screen.

Now break it on purpose: take the quotes away, `print(hello)`. F5. **Read the red text.**
It tells you the line. Put the quotes back.

---

## You do (three tasks)

1. Change the colour. Try `Color.RED`, `Color.SKY_BLUE`, `Color.LIME`.
2. Change the speed. What does `-100.0` do?
3. The square comes back on the left when it leaves on the right. Make it come back on
   the **right** when it leaves on the **left**. Find the `if` that does the right edge.
   Copy its two lines underneath and change two things.

---

## If it goes wrong

| Red text says | It means |
|---|---|
| `Identifier "hello" not declared` | You forgot the quotes |
| `Function "Print()" not found` | Capital P. It's `print` |
| `Expected closing ")"` | A bracket or a quote is missing |
| `Used tab character for indentation` | Use the **Tab** key at the start of the line, not spaces |
| `Node not found: "..."` | Spelt differently from the Scene panel |

Nothing happens at all? Look at the **bottom** of the screen. The line number is there.

---

I changed: _______________________________________________________
