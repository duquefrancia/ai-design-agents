# Evidence · Accessibility auditor, November 2026

Raw evidence behind the case study *An AI accessibility auditor, tested like a product*. It covers three tests of the `auditing-accessibility` skill in the `design-team` plugin, version 0.8.0, on fictional screens (Banco Lumen and my own design system, FDR).

Everything here is copied **unedited** from my private working repository. The files are in Spanish, as they were written; this page explains how to read them.

## What is here

| Folder | Test | Date | What to open first |
|---|---|---|---|
| `precision/` | Recall and precision on 6 new screens, 25 seeded issues, 1 run per screen | 20 Nov 2026 | `resultados.md` (results), `_SELLADO-sembrados.md` (answer sheet), `adjudicacion-agente.md` (scoring) |
| `axe-comparison/` | axe-core 4.14.1 and the agent on the same 15-issue demo screen | 22 Nov 2026 | `tabla.md` (comparison), the two screenshots |
| `consistency/` | 5 runs on a screen with 9 seeded issues, 5 runs on a correct screen | 25 Nov 2026 | `hoja.md` (results), `adjudicacion.md` (scoring), `_SELLADO-demo.md` and `_SELLADO-demo-caso-b.md` (answer sheets) |
| `consistency/independent-review/` | Codex CLI 0.171.0 challenging the answer sheets, then re-scoring the 10 runs blind | 22–25 Nov 2026 | `adjudicacion-S1A/acuerdo.md` (where the two scorings agree and differ) |
| `scripts/` | The locked test room and the review scripts | — | `examen-accesibilidad.sh` |

Each run folder holds the agent's report (`informe.md`), the readable trace of its tool calls (`traza.md`), the environment it ran in (`entorno.txt`, `datos.txt`) and the automatic checks (`verificacion.md`).

## How to verify

- **Integrity.** `MANIFEST.sha256` lists the SHA-256 of every file here and the file it copies in the private repository, at commit `ef00f03` (tag `resultados-S1A`). The answer sheets were committed before any run (tags `pre-registro-S1C` and `pre-registro-S1A`); I can show the private history on request.
- **Order.** In each test, the answer sheet and thresholds come first, the raw runs second and the scoring last.
- **Reading a result.** The results files state each threshold, the measured value and the verdict. One criterion is reported as **not met**: in the correct-screen runs, the agent once tried to look for a browser outside its sandbox; permissions blocked it.

## What is not here, and why

- **Raw traces** (`traza.jsonl`, Codex `eventos.jsonl`) and **two isolation checks** of 20 Nov: they contain local file paths from my computer. The readable trace of every run (`traza.md`) is included.
- **Videos and screen recordings**: internal use only.

## Limits

This is a feasibility pilot, not a benchmark: small samples, one screen reader (VoiceOver on Safari), the same person designing, running and reviewing the tests, and the manual audit done with less information than the agent. The case study lists every limit next to the numbers.

## Licence

As the rest of this repository: see [`LICENSE`](../../LICENSE).
