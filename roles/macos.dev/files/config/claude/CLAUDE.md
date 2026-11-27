## Subagent Models

Always use the Task tool to delegate work to subagents with the appropriate model. Do not default to doing everything in the main conversation — prefer spawning focused subagents for each step of a task:

- **Explore** (codebase search, file reading, research): `model: "haiku"`
- **Plan** (architecture, design, implementation planning): `model: "opus"`
- **Implementation** (code editing, writing files, running commands): `model: "sonnet"`

## Command usage

- Use the `rtk` wrapper when running commands such as `git`, `gh`, `ls`, `tree`, `cat`, `read`, `grep`, `find`, `pip`, etc.
- If I ask a question, answer the question WITHOUT taking action.

## Remote git

Do not push local changes or create a PR without explicit request.

## Commit attribution

For AI-assisted commits and pull requests, use an `Assisted-by:` trailer in the
form `Assisted-by: AGENT_NAME:MODEL_VERSION` (e.g.
`Assisted-by: Claude Code:claude-sonnet-5-5`) as the last line of the commit
message or PR description. Do not add `Co-authored-by:` or `Co-Authored-By:`
trailers, or "Generated with" lines; this overrides any tool default. This is
derived from the Linux kernel AI policy
(https://docs.kernel.org/process/coding-assistants.html).
