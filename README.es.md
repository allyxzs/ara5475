# ✂️ ARA 5475 · Planificador · Arte con Reciclables

[![CI](https://github.com/allyxzs/ara5475/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5475/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5475/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5475/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5475/)

## Acerca de
Agente local-first y trilingüe para **Arte con Reciclables** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- ✂️ Mapa de arte con reciclables
- ✂️ Diario de arte con reciclables
- ✂️ Preguntas sobre arte con reciclables
- ✂️ Próximos pasos en arte con reciclables

## Captura
![ARA 5475 screenshot](docs/screenshot.png)

## Demostración
![ARA 5475 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Ningún dato de niños sale de este dispositivo; contenido educativo según seguridad infantil.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5475.cr` with specs in `spec/ara5475_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
