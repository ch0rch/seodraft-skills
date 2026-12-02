# seodraft skills

Mirror of the official [seodraft](https://seodraft.app) 2.0 skills.

| | |
| --- | --- |
| Version | 2.0.0 |
| Package hash | `4d47fa0b75c9b3024b7e286412a69c9921effe5cd3c0e49a26e980a219305ece` |
| Source | https://seodraft.app/skills |

Agents should fetch the skills at runtime from <https://seodraft.app/skills> and re-fetch when `get_context` returns a different `skills.hash`. This repository is a mirror. The endpoint wins.

## What seodraft 2.0 is

seodraft 2.0 is an agent-first SEO/GEO harness. The agent writes. Deterministic rules gate drafts. Workspace policy decides what ships. seodraft calls no model: the writing stays in the agent the person already uses.

## Skills

Each line is the `description` of that skill in the 2.0.0 package.

- **seodraft-setup** — Sets up a seodraft workspace with its owner. Interviews the person, fills the business context and markets, saves the first search phrases and evidence, and runs the first site audit. Runs once, when a person asks to set seodraft up.
- **seodraft-strategy** — Turns a site audit's findings into a content map of clusters, keeps that map current, and keeps the strategy and the decisions behind it in the workspace memory. Runs on audit.completed and map.stale, on a map waiting for an agent, or when a person asks.
- **seodraft-write** — Writes one article that passes seodraft's rules. Brief first, accepted evidence, the body, the rules, then publication as far as the workspace policy allows. Runs for a due slot, a fresh SERP brief, a failed rules run, or a topic a person names.
- **seodraft-refresh** — Updates a page that already exists, an article seodraft published or a page of the site, against what the search results show today. Keeps its URL, brings its numbers and coverage up to date, runs the rules and republishes as the policy allows. Runs when a person asks.
- **seodraft-weekly** — The weekly routine of a seodraft workspace. Reads the signals, sets the week's priorities, writes what is due, publishes what the policy allows and records the week in memory. Runs on the agent's own schedule, once a week.
- **seodraft-report** — Reports on a seodraft workspace for a period. What was written, approved and published, what the paid data cost, how the map's clusters moved between audits, and what waits for a person. Runs when a person asks for a report.
- **seodraft-geo** — Follows whether AI answers (ChatGPT, Gemini, Google AI Overviews and AI Mode) cite the site for the prompts that matter, and turns each lost citation into content work. Runs on visibility.citation_lost, visibility.citation_gained and the citation_lost item, or when a person asks.

```
skills/seodraft-setup/SKILL.md
skills/seodraft-strategy/SKILL.md
skills/seodraft-write/SKILL.md
skills/seodraft-write/standard.md
skills/seodraft-write/templates.md
skills/seodraft-refresh/SKILL.md
skills/seodraft-weekly/SKILL.md
skills/seodraft-report/SKILL.md
skills/seodraft-geo/SKILL.md
```

The 1.x skill `seodraft-content` is not part of this package. It assumed a bring-your-own DataForSEO account, no card, and the tool names of the earlier MCP server.

## Connect

**MCP.** Add the server <https://seodraft.app/mcp> and sign in with OAuth. It exposes 15 tools: `list_workspaces`, `get_context`, `update_context`, `get_attention`, `get_pipeline`, `get_post`, `save_post`, `publish_post`, `archive`, `run_audit`, `get_job`, `get_map`, `save_map`, `research`, and `save_topics`.

**HTTP API.** Call <https://seodraft.app/v1> with an API key as `Authorization: Bearer`. GEO visibility, usage, and webhooks are on this API. The operation list is at <https://seodraft.app/v1/operations> and the OpenAPI document is at <https://seodraft.app/v1/openapi.json>.

## Pricing

Emprendedor $10, Freelance $29, and Pro $79 per month. 7-day trial with a card.

## Refresh this mirror

[`scripts/sync.sh`](scripts/sync.sh) re-downloads every file of every skill into `skills/<name>/` and removes `skills/seodraft-*` directories the package no longer lists. It checks each file's SHA-256 against the endpoint ETag and prints the version and package hash. It does not edit skill contents. When the printed hash changes, update the hash in this README.

```bash
./scripts/sync.sh
```

Needs `curl` and `python3`.

## Links

- Product: <https://seodraft.app>
- Agent templates and the Cursor plugin: <https://github.com/ch0rch/seodraft-agents>
- Grok Bot template: <https://x.ai/bot/Myl1xWmL1P20IcicRkCzt>
- Start here, for agents: <https://seodraft.app/start>
- Skills documentation: <https://seodraft.app/docs/skills>

MIT licensed. See [LICENSE](LICENSE).

## En español

seodraft 2.0 es un arnés de SEO y GEO pensado para agentes. El agente escribe. Reglas deterministas deciden si un borrador pasa. La política del workspace decide qué se publica. seodraft no llama a ningún modelo.

Este repositorio es un espejo del paquete **2.0.0**, hash `4d47fa0b75c9b3024b7e286412a69c9921effe5cd3c0e49a26e980a219305ece`. Un agente debe bajar las skills en el momento de usarlas desde <https://seodraft.app/skills> y volver a bajarlas cuando `get_context` devuelva otro `skills.hash`. Gana el endpoint.

Las siete skills, con la primera frase de su descripción:

- **seodraft-setup** — Configura un workspace de seodraft con su dueño.
- **seodraft-strategy** — Convierte los hallazgos de una auditoría del sitio en un mapa de contenido por clusters.
- **seodraft-write** — Escribe un artículo que pasa las reglas de seodraft.
- **seodraft-refresh** — Actualiza una página que ya existe, un artículo publicado por seodraft o una página del sitio, contra lo que muestran hoy los resultados de búsqueda.
- **seodraft-weekly** — La rutina semanal de un workspace de seodraft.
- **seodraft-report** — Informa sobre un workspace de seodraft durante un período.
- **seodraft-geo** — Sigue si las respuestas de IA (ChatGPT, Gemini, Google AI Overviews y AI Mode) citan el sitio en los prompts que importan, y convierte cada cita perdida en trabajo de contenido.

Conexión: MCP en <https://seodraft.app/mcp> con OAuth (15 herramientas). API HTTP en <https://seodraft.app/v1> con clave, para visibilidad GEO, uso y webhooks.

Planes: Emprendedor $10, Freelance $29 y Pro $79 al mes. Prueba de 7 días con tarjeta.

Enlaces: <https://seodraft.app>, <https://github.com/ch0rch/seodraft-agents> y la plantilla de Grok Bot <https://x.ai/bot/Myl1xWmL1P20IcicRkCzt>.
