---
name: math-to-code
description: Turn a mathematical model, equation, derivation, or numerical algorithm into a runnable experiment with explained computations and independent correctness checks. Use when the user wants to implement, explore, or validate mathematics in code.
---

# Math to Code

Connect the mathematical idea to the actual values computed by the program. Aim for a small experiment the user can understand, run, and modify.

## Derive the computation

- State the objective, variables, assumptions, and relevant units or tensor shapes. Include conventions that affect the result, such as axis order, normalization, reduction, and indexing.
- Derive the equation needed for the implementation, keeping its notation consistent with the code. Show a small hand-calculated example or a useful intermediate value before introducing a larger input.
- Identify the main numerical assumptions and failure modes when they matter (for example, floating-point precision, singularity, overflow, or convergence).

## Implement the experiment

- Respect the user's requested language, framework, and level of detail. If unspecified, choose the simplest environment that makes the computation observable. Use a framework as a reference when that helps explain or validate an implementation from scratch.
- Keep sample data small and deterministic. Use the same data and mathematical conventions when comparing implementations. Introduce vectorization, GPU execution, or additional dependencies when they advance the experiment's purpose.
- Map the important lines or functions to the equations. Show meaningful intermediate results, such as a prediction, residual, gradient, update, or matrix shape, when these make the behavior understandable.

## Verify and interpret

- Check the result using an independently derived reference: a known analytic solution, a small hand calculation, a trusted library, or a numerical check. For gradients, use finite differences at differentiable points or compare against automatic differentiation. Use checks that can expose shared mistakes in the implementation.
- State the tolerance and explain discrepancies when comparing numerical results. Test a relevant boundary case or changed parameter and connect the observed behavior to the equation when possible. For iterative methods, show how the objective or error changes and distinguish reaching the stopping tolerance, exhausting the update budget, and divergence.
- Run the experiment when execution is available and appropriate to the request. Include the command and observed result. When execution is unavailable, identify the checks the user can run and label the expected results.

Finish with a concise interpretation of what the experiment demonstrates and a small self-check or variation that the user can reason through. If the request is a focused question about a single computation, answer that question directly and keep the experiment proportional to it.
