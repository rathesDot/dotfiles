# Terminal apps

The `flow` skills use the same steps whatever terminal app is in use. Only the commands below change. The machine profile names the app.

| Step | Rex | None |
| --- | --- | --- |
| Create a task window | `ztask <name>` from the main worktree | Create the worktree yourself and start the agent by hand |
| Send instructions to a window | `rex send -b <block> "<text>"`, then `rex send-key -b <block> enter` | Not available. Put the instructions in the plan record and tell me. |
| Report back to the orchestrator | `zreport "<message>"` | Write `Needs <me>:` in the plan record |
| Open a pane for a sub-agent | `rex split -b <block> -c <worktree> -- <agent command>` | Not available. Run the agent in a second terminal and tell me. |
| Close a task window | `rex window close <window-id>` | Close the terminal yourself |

Rules that hold for every app:

- Send one line at a time.
- Don't answer trust or permission prompts in another session. Report them and wait.
- Record every window and pane you open in `~/.local/state/flow/in-flight`, so cleanup can find it.
