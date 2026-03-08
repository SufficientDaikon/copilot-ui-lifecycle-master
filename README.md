# copilot-ui-lifecycle-master

> **Part of [sdd-vscode-agents](https://github.com/SufficientDaikon/sdd-vscode-agents)** — install the full collection for the complete SDD pipeline + UI/UX lifecycle.

A VS Code Copilot agent plugin that orchestrates the complete 7-phase UI/UX design lifecycle from research to production.

## What it does

The **ui-lifecycle-master** agent orchestrates all 7 phases:
1. **UX Research** — personas, journey maps, competitive analysis
2. **Information Architecture** — sitemaps, navigation, user flows
3. **Wireframing** — low-fidelity layouts for all screens
4. **UX Design** — interactions, states, transitions, accessibility
5. **UI Design** — visual design system with tokens and components
6. **Frontend Implementation** — production code from designs
7. **UX Testing** — end-to-end testing and quality validation

Each phase includes a **design review** quality gate before proceeding.

## Hooks included

| Hook | Event | What it does |
|------|-------|-------------|
| **Lifecycle state detection** | `SessionStart` | Scans for all 7 phase artifacts to determine current pipeline progress and resume from where you left off |
| **Pipeline progress** | `Stop` | Saves pipeline progress summary so you can resume later |

## Install

### Via Copilot CLI
```bash
copilot plugin install SufficientDaikon/copilot-ui-lifecycle-master
```

### Via VS Code settings

Clone the repo and add to your `settings.json`:
```json
"chat.plugins.paths": {
    "/path/to/copilot-ui-lifecycle-master": true
}
```

### Via local path
```bash
git clone https://github.com/SufficientDaikon/copilot-ui-lifecycle-master.git
copilot plugin install ./copilot-ui-lifecycle-master
```

## Usage

Switch to the **ui-lifecycle-master** agent in VS Code chat, then:
```
Run the full UI/UX lifecycle for this project
```
**Expected output**: All 7 phase artifacts, each reviewed by the design-reviewer, culminating in production-ready frontend code.

## Pipeline position

```
**ui-lifecycle-master** coordinates: ux-research -> info-arch -> wireframe -> ux-design -> ui-design -> frontend-impl -> ux-testing
```

## Full collection

This agent works best as part of the full SDD + UI/UX pipeline. Install all 13 agents:

```bash
copilot plugin install SufficientDaikon/sdd-vscode-agents
```

See the [full collection](https://github.com/SufficientDaikon/sdd-vscode-agents) for documentation and the complete agent list.

## License

MIT
