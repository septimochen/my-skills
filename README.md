# My AI Skills

Personal Codex skills for software engineering, technical learning, and project work.

## Skills

| Skill | Use it for |
| --- | --- |
| [`architecture-reviewer`](architecture-reviewer/SKILL.md) | Review system designs, component boundaries, dependencies, and tradeoffs. |
| [`math-to-code`](math-to-code/SKILL.md) | Derive mathematical computations, implement experiments, and verify results. |
| [`first-principles-tutor`](first-principles-tutor/SKILL.md) | Understand specific algorithms, arithmetic, and math-to-code steps through small traces. |
| [`leetcode-recommendation`](leetcode-recommendation/SKILL.md) | Track LeetCode progress and choose practice problems. |
| [`git-commit`](git-commit/SKILL.md) | Review changes and create conventional commits. |

## Install

Run `make install` to copy the skills to `~/.agents/skills` (override `SKILLS_DIR` to use another destination). Codex can discover the installed skills automatically, or you can invoke one explicitly by name.

## Example requests

- `$architecture-reviewer` Review the design of this project's data transfer flow and recommend the highest-impact improvements.
- `$math-to-code` Derive gradient descent for linear regression, implement a small experiment, and verify the gradient numerically.
- `$first-principles-tutor` Explain why this gradient update uses the negative derivative with a small numeric example.
