# Next Session — Functions Play Time

More functions, less pressure. No game to finish today. Everything is in **Concepts 1**.

| Time | What | You do |
|---|---|---|
| 0–5 | Open Concepts 1, press **F5** | Show the bar: goal, what the robot can do, the keys. Press **L** to show the levels. |
| 5–45 | **Robot.** Carry on from their level | Teach at a new idea (levels 7, 10, 13, 16, 19, 22, 25, 28): press **H** on the projector, read the example aloud. Then walk round. |
| 45–55 | **Puppet: build.** Double-click `puppet/puppet.tscn` | In the editor: add an arm (ColorRect). Drag a hat **onto Head**. Rotate Head — the hat comes too. **F6** runs it. |
| 55–85 | **Puppet: play.** Write functions | Open `puppet/my_puppet.gd`. Write one function together. It appears as a button. Then let them play. |
| 85–90 | Show and tell | Two puppets on the projector. |

**Say at the start:** *"Today is play time. Write as many little functions as you can."*

**On the board:** `func`, `$Head.rotation`, `$Head.scale`, `.visible`, `.color`

---

## The robot in one line

Double-click **my_robot.gd**, write inside `run()`, press **F5**. **N** next level,
**L** all levels, **H** example. Their functions stay in the file — that's the point.

## The puppet in one line

Every function in **my_puppet.gd** becomes a button. Each one is
**a node, a dot, a value**: `$Head.rotation += 0.3`.

---

## Before class

- Copy the new Concepts 1 to every student (it replaces their old copy — their old
  level files are gone, so they press **L** and pick up where they were):

  `node copy-to-students.js 03_concepts/concepts_1_student --go --overwrite`

- Open it on one lab machine: **F5** should open the robot. Edit `my_robot.gd`, F5 again —
  the new code should run.

**Levels with several maps** (16–18, 25–27, 29–30) run the same code on every map side by side — it only counts when every map gets a ✓. That's what makes them use `if`.

**Teaching `if` or functions?** Open the **Code Blocks Demo** (`03_concepts/code_blocks_demo/`) on the projector first: SPACE steps through the code, each block in its own colour.

**The Clicker** waits until they are comfortable writing functions on their own.

Answers: `concepts_1_teacher/functions/solutions/`. The teacher copy's puppet has ten
example functions to show on the projector.
