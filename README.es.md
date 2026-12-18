<p align="center"><img src="assets/demo.gif" alt="ARA 2054 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 2054 logo" width="120"></p>

# ARA 2054 — Atlas de Escenarios de Ciudad Inteligente

**Cada capa de sensores, pesada contra los ojos que trae.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara2054/actions/workflows/ci.yml/badge.svg)

## Qué hace

Mapea sistemas de ciudad inteligente por beneficio público, riesgo de vigilancia y cobertura, generando una nota de equilibrio que premia sensar útil y penaliza vigilar personas.

- Dark premium dashboard with its own visual metaphor (layers), accent #facc15
- Trilingual interface EN (default) / PT / ES with saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself

## Interfaz

![ARA 2054](assets/print.png)

## Gráfico generado por el propio código

![chart](assets/grafico.svg)

## Cómo ejecutar

Sin dependencias externas. Solo biblioteca estándar. (Python)

```bash
./bin/ara2054 demo
./bin/ara2054 map exemplo/items.json
./bin/ara2054 grafico assets/grafico.svg
./bin/ara2054 serve   # http://127.0.0.1:20540
make check
```

## Demo determinística

```text
ARA 2054 — Atlas de Escenarios de Ciudad Inteligente (demo, 2026-12-18)
- Air quality network     83.0  high
- Adaptive lighting       78.0  high
- Traffic flow sensors    77.2  high
- Transit tracking        76.0  high
- Smart waste bins        72.5  moderate
- Public cameras          41.9  watch
average 71.4 · top Air quality network · 6 items
```

## Ejemplo de entrada

See [`exemplo/items.json`](exemplo/items.json) — Datos ficticios y fijos (fecha de referencia 2026-12-18), totalmente sin conexión. Cada elemento tiene nombre y tres campos numéricos: `benefit` (Beneficio público (0-100)), `surveillance_risk` (Riesgo de vigilancia (0-100)), `coverage_pct` (Cobertura %).

## API local

| Method | Ruta | Descripción |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara2054","porta":20540}` (comprobación de salud) |
| GET | `/api/demo` | resumen de la demo determinística |
| POST | `/api/map` | analiza elementos y devuelve el resumen clasificado `{"items":[...]}` |

## Pruebas

```bash
make test
make check   # tests + chart byte-for-byte diff + demo + example
```

## Privacidad

Funciona solo en `127.0.0.1`, sin conexión, sin telemetría, sin CDN y sin nube. Tus datos nunca salen de tu máquina. La interfaz es trilingüe (EN por defecto, PT, ES) con la preferencia guardada en `localStorage`.

## Límites honestos

Las notas son juicios de escenario que aportas, no evidencia de impacto. Los despliegues reales exigen debate público, revisión de protección de datos y supervisión oficial.

## Licencia

MIT © 2026 allyxzs. See [LICENSE](LICENSE).
