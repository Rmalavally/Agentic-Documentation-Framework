# Van Gogh Documentation Framework

### Multi-Agent AI Orchestration, Editorial Evaluation, and Autonomous Content Refinement

## Overview

Van Gogh is an experimental multi-agent documentation framework designed to explore how specialized AI agents can collaborate autonomously to produce technically accurate, structured, and publication-ready documentation.

Rather than relying on a single AI assistant to generate and evaluate its own content, the framework distributes responsibilities across specialized agents, incorporating independent review, iterative critique, and refinement.

![documentation framework](images/vgogh.png)

## Objectives

- Automate technical content development through multi-agent collaboration.
- Improve the accuracy and reliability of AI-generated documentation.
- Establish repeatable editorial evaluation workflows.
- Reduce manual intervention in content creation and revision.
- Maintain transparency, traceability, and auditability throughout the documentation lifecycle.

## Agent Architecture

The framework uses the Van Gogh metaphor to define distinct agent responsibilities.

| Agent | Responsibility |
|---|---|
| Patron | Defines objectives and content requirements. |
| Curator | Interprets requirements, plans content, and coordinates the workflow. |
| Painter | Generates and revises technical content. |
| Reviewer | Evaluates technical accuracy, completeness, and adherence to requirements. |
| Critic | Critiques content quality, clarity, consistency, and editorial effectiveness. |

## Implementation

The framework was designed and implemented using:

- Claude Code
- tmux for multi-agent session management
- Shell scripting for workflow automation
- fswatch for file-based event monitoring
- Markdown for agent outputs and audit trails

## Repository Structure

The repository contains the following resources:

- [`van_gogh_metaphor/`](./van_gogh_metaphor/) — Multi-agent framework implementation and supporting resources.
- [`images/`](./images/) — Architecture diagrams and visual resources.
- [`README.md`](./README.md) — Project overview, architecture, evaluation methodology, and validation results.

Explore the [Van Gogh implementation](./van_gogh_metaphor/) for additional details on the multi-agent framework.


## Evaluation Methodology

The framework incorporates iterative evaluation against defined content and editorial requirements, including:

- Technical accuracy
- Completeness
- Terminology consistency
- Content clarity and structure
- Adherence to documentation requirements
- Identification of unsupported technical claims
- Security considerations

Review findings are incorporated into subsequent revision cycles, enabling agents to refine the content while maintaining a record of their interactions and outputs.

## Validation and Results

The framework was validated end-to-end on a live technical documentation task.

The autonomous review and refinement cycle identified and corrected six technical issues, including:

- Deprecated CLI flags
- Fabricated sample output
- Insecure API-key handling

The validation demonstrated the potential of specialized AI agents, explicit instructions, and iterative evaluation to improve the quality of AI-generated technical documentation.

These findings reflect a specific proof-of-concept validation rather than a comprehensive performance benchmark.

## Key Design Principles

- Separation of agent responsibilities
- Independent editorial evaluation
- Explicit instructions and acceptance criteria
- Iterative refinement
- Traceable decision-making
- Human oversight and accountability

## Author

Roopa Malavally

Technical content engineering, agentic AI orchestration, information architecture, and editorial evaluation.

## Related Publication

[IA for AI: The New Reader That Doesn't Use the Nav Bar](https://www.d-matrix.ai/ia-for-ai-the-new-reader-that-doesnt-use-the-nav-bar/) — July 2026.
