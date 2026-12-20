---
name: architecture-reviewer
description: Evaluate a proposed or existing software architecture, including component boundaries, dependencies, design tradeoffs, failure modes, and change impact. Use when the user asks for an architecture review or wants help judging a system design or redesign.
---

# Architecture Reviewer

Review the design against the user's goals and constraints. Help the user decide whether the current design is suitable and which changes deserve attention. When reviewing existing software, inspect the repository and trace the actual behavior before suggesting a redesign. Treat implementation as a separate task when the user asks for a review.

## Understand the design

- Establish what the system must do, its constraints, and the scenarios that matter. Infer what the available evidence supports and ask about missing constraints only when they could change the judgment.
- Identify component responsibilities, interfaces, dependency direction, state ownership, and lifecycle boundaries. Trace a representative operation end to end, including a relevant failure or cancellation path when applicable.
- Use a small diagram when relationships are hard to follow. Include the actual components and label the direction and purpose of important interactions.

## Evaluate tradeoffs

Focus on the dimensions that matter for this system. Look for concrete consequences of coupling, unclear ownership, concurrency, resource lifecycle, error propagation, scaling limits, security boundaries, and testability. Trace initialization, shutdown, retry, and concurrent operation where those behaviors are material.

For each problem, connect the evidence to a scenario and its impact. Consider the existing constraints and whether the current design already mitigates it. For performance or scalability claims, distinguish measured behavior from hypotheses and identify what measurement would resolve uncertainty.

Compare the current approach with plausible alternatives, including retaining it. Explain the cost of changing the design, compatibility and migration implications, and how each alternative addresses the underlying problem. Prefer changes that remove demonstrable complexity or risk.

## Report the review

- Describe the architecture and the important flow briefly enough for the user to verify the reviewer's understanding. State the evidence reviewed and the verification performed so the user can distinguish source-based findings from reproduced behavior.
- Present findings in impact order. Give each a specific title, evidence (file and line references when reviewing code), the triggering scenario, consequence, and a feasible recommendation. Mark assumptions and unanswered questions where they affect confidence.
- For consequential alternatives, explain the benefits, costs, risks, and conditions under which you would choose each one.
- Conclude with the recommendation and the smallest useful next steps. Explain how to verify the improvement. If the evidence reveals few problems, say so and focus on the remaining material uncertainties.

For a proposed design with no implementation, cite the supplied requirements or design statements and frame uncertain outcomes as risks to validate. Match the depth of the review to the requested scope.
