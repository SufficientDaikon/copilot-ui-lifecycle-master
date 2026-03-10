<div align="center">

<img src="https://img.shields.io/badge/VS%20Code%20Copilot%20Agent-UI%20Lifecycle%20Orchestrator-A177FE?style=for-the-badge&logo=github-copilot&logoColor=white" />

# copilot-ui-lifecycle-master

*Manages the complete frontend design pipeline from idea to production UI.*

[![Part of SDD Agent Suite](https://img.shields.io/badge/Part%20of-SDD%20Agent%20Suite-A177FE?style=flat-square)](https://github.com/SufficientDaikon/sdd-vscode-agents)

</div>

---

## What It Does

The **UI Lifecycle Master** is the orchestrator of the entire frontend design pipeline. It coordinates 7 specialized phase agents — from UX research through to final testing — managing automatic handoffs and quality gates between each phase.

Think of it as a project manager for your UI development process. It ensures each phase completes to quality standards before handing off to the next agent, tracks progress across the pipeline, and handles the complexity of multi-agent coordination so you don't have to.

Simply describe what you want to build, and the UI Lifecycle Master will guide it through research, information architecture, wireframing, visual design, UX design, frontend implementation, and testing — producing production-ready UI at the end.

## Features

- ✅ 7-phase pipeline coordination (research → testing)
- ✅ Quality gates between each lifecycle phase
- ✅ Automatic handoffs between specialized agents
- ✅ Pipeline progress tracking and state management

## Installation

1. Install the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) extension
2. Open VS Code Copilot Chat
3. Use `@ui-lifecycle-master` to invoke this agent

## Usage

```
@ui-lifecycle-master Design and build a dashboard for project management
```

## Part of the SDD Agent Suite

This agent is one of 13 specialized Copilot Chat participants in the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) ecosystem.

| Agent | Role |
|---|---|
| **spec-writer** | Specification Architect |
| **implementer** | Implementation Engineer |
| **reviewer** | Compliance Reviewer |
| **packager** | Package Engineer |
| **ui-lifecycle-master** | UI Lifecycle Orchestrator |
| **ux-research** | UX Researcher |
| **info-arch** | Information Architect |
| **wireframe** | Wireframe Designer |
| **ui-design** | Visual Designer |
| **ux-design** | UX Designer |
| **frontend-impl** | Frontend Engineer |
| **design-reviewer** | Design Reviewer |
| **ux-testing** | UX Tester |

## License

MIT
