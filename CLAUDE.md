# Project: [PROJECT NAME]

<!-- 
    Fill this in when you start a new project.
    Claude Code reads this file automatically when you work in this repo.
    Keep it short and factual — this is context, not documentation.
-->

## What This Project Does

[One paragraph. What problem does it solve? Who uses it?]

## Architecture

[How is it structured? What are the main components?]

Example:
- `src/ingest/`   — pulls market data from [source]
- `src/models/`   — pricing logic
- `src/api/`      — FastAPI endpoints

## Key Design Decisions

[Why did you make the major choices you made? Reference decisions.md for detail.]

## Stack

- Language: Python 3.x
- Framework: [e.g. FastAPI / none]
- Key libraries: [e.g. pandas, pydantic]
- Data: [e.g. PostgreSQL / CSV files / API]

## Environment Variables

See `.env.example` for all required variables.

## How to Run

```bash
docker compose up          # start dev environment
docker compose up -d       # start detached (background)
docker compose logs -f     # follow logs
```

## Current Status

[What works? What is in progress? What is not started?]

## Known Issues / TODOs

- [ ] [Issue or task]
- [ ] [Issue or task]
