# Guía de Escucha Musical · ARA 6143

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6143/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6143/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Guía de Escucha Musical logo">

**Planifica sesiones de escucha y guarda un diario musical local.** Crystal, local-first, trilingual (EN/PT/ES). Family 61xx — Vacation, Leisure & Free Time; theme: Música y Escucha; role: Guía. Unique `sidebar` interface in accent #34d399.

## Qué hace

Planifica sesiones de escucha y guarda un diario musical local. The demo is offline and deterministic: same input, same output, every time.

- Un álbum escuchado de principio a fin vence a diez pistas aleatorias que apenas oyes.
- Anota la canción que te encontró esta semana; tu yo futuro lo agradecerá.
- Un ritual de escucha pide un lugar: misma silla, misma hora, teléfono en otra habitación.
- Tu historial de gustos queda en este dispositivo: exporta una copia JSON local bajo tu control.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make build    # build bin/ara6143
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:61430> — EN by default, PT/ES in the selector (preference saved). GitHub Pages serves `index.html` from `main`/root with the same trilingual page.

## Ejemplo real (demo determinista)

Inputs (see `exemplo/entrada.json`):

- **Sesiones de escucha planificadas** = `40.0`
- **Sesiones ya disfrutadas** = `14.0`
- **Sesiones por semana** = `2.0`
- **Semanas restantes** = `10.0`

Outputs:

- **Sesiones restantes**: `26.0`
- **Necesario por semana**: `2.6`
- **Sesiones proyectadas**: `34.0`
- **Progreso hasta aquí (%)**: `35.0`

```console
$ ./bin/ara6143 demo
Music Listening Guide
{"agent":"ara6143","name":"Music Listening Guide","inputs":[40.0, 14.0, 2.0, 10.0],"result":[26.0, 2.6, 34.0, 35.0]}
$ ./bin/ara6143 calculate 40.0 14.0 2.0 10.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6143","port":61430}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers. Export/import are local JSON files you control.

## Privacidad

Local-first and private: no account, no cloud, no telemetry, no external requests. Your leisure notes never leave this machine.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. En una emergencia, llama a los servicios de emergencia.
