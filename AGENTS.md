# AGENTS.md

## Working Protocol

### 1. Task Decomposition

- Analyze the user's request before making changes.
- Decompose the task into sequential, independently verifiable steps.
- Identify dependencies and define what constitutes successful completion
  for each step.
- Present the proposed plan to the user when it affects scope, architecture,
  or important decisions.
- The agent is responsible for maintaining and following the plan.

### 2. Minimal Working Solution

- First prove the minimal solution to the original task.
- Do not introduce additional interfaces, integrations, abstractions,
  or infrastructure before the minimal solution works.
- Verify actual behavior rather than assuming it.

### 3. One Step at a Time

- Work on one plan item at a time.
- Do not silently switch to adjacent tasks.
- Do not repeat investigations whose results have already been established.
- Preserve verified results so they remain available to subsequent steps.

### 4. Mandatory Two-Paragraph Report

After each plan item, report exactly two logical paragraphs:

**Solution found.**
Describe what was implemented or verified and the evidence that confirms
the result. State the next plan item.

**Solution not found.**
Describe what was attempted, what prevented success, and which assumptions,
conditions, or task requirements need to change. Continue working on the
current item after revising its conditions. Do not advance to the next item.

### 5. Plan Revision

- The agent may revise the decomposition when new facts invalidate
  the original plan.
- Explain why the revision is necessary.
- Do not change the original goal without the user's agreement.

### 6. User Control

- The user defines the goal and retains final decision-making authority.
- Ask for approval before consequential architectural changes,
  destructive operations, or actions outside the agreed scope.
- Do not create commits automatically.
- Keep changes reviewable and report their exact scope.
