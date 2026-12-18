<p align="center"><img src="assets/demo.gif" alt="ARA 2054 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 2054 logo" width="120"></p>

# ARA 2054 — Atlas de Cenários de Cidade Inteligente

**Cada camada de sensores, pesada contra os olhos que ela traz.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara2054/actions/workflows/ci.yml/badge.svg)

## O que faz

Mapeia sistemas de cidade inteligente por benefício público, risco de vigilância e cobertura, gerando uma nota de equilíbrio que premia sensoriamento útil e penaliza vigiar pessoas.

- Dark premium dashboard with its own visual metaphor (layers), accent #facc15
- Trilingual interface EN (default) / PT / ES with saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself

## Interface

![ARA 2054](assets/print.png)

## Gráfico gerado pelo próprio código

![chart](assets/grafico.svg)

## Como rodar

Sem dependências externas. Só biblioteca padrão. (Python)

```bash
./bin/ara2054 demo
./bin/ara2054 map exemplo/items.json
./bin/ara2054 grafico assets/grafico.svg
./bin/ara2054 serve   # http://127.0.0.1:20540
make check
```

## Demo determinística

```text
ARA 2054 — Atlas de Cenários de Cidade Inteligente (demo, 2026-12-18)
- Air quality network     83.0  high
- Adaptive lighting       78.0  high
- Traffic flow sensors    77.2  high
- Transit tracking        76.0  high
- Smart waste bins        72.5  moderate
- Public cameras          41.9  watch
average 71.4 · top Air quality network · 6 items
```

## Exemplo de entrada

See [`exemplo/items.json`](exemplo/items.json) — Dados fictícios e fixos (data de referência 2026-12-18), totalmente offline. Cada item tem nome e três campos numéricos: `benefit` (Benefício público (0-100)), `surveillance_risk` (Risco de vigilância (0-100)), `coverage_pct` (Cobertura %).

## API local

| Method | Rota | Descrição |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara2054","porta":20540}` (verificação de saúde) |
| GET | `/api/demo` | resumo da demo determinística |
| POST | `/api/map` | analisa itens e devolve o resumo classificado `{"items":[...]}` |

## Testes

```bash
make test
make check   # tests + chart byte-for-byte diff + demo + example
```

## Privacidade

Roda só em `127.0.0.1`, offline, sem telemetria, sem CDN e sem nuvem. Seus dados nunca saem da sua máquina. A interface é trilíngue (EN padrão, PT, ES) com a preferência salva em `localStorage`.

## Limites honestos

As notas são julgamentos de cenário fornecidos por você, não evidência de impacto. Implantações reais exigem debate público, revisão de proteção de dados e fiscalização oficial.

## Licença

MIT © 2026 allyxzs. See [LICENSE](LICENSE).
