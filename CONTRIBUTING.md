# Contributing to ARA 4020 Planner

Obrigado por contribuir! / ¡Gracias por contribuir! / Thanks for contributing!

## Principles / Princípios / Principios

- **Crystal first:** keep the core logic in `src/ara4020.cr` with specs in `spec/`.
- **Local-first:** `index.html` must work offline with no account, server, or tracking; user data stays on the device.
- **Trilingual:** every user-facing string ships in English, Português (Brasil), and Español.

## Development / Desenvolvimento / Desarrollo

```sh
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```

Open `index.html` directly in a browser to try the Planner (countdown toast, resolutions, white outfit, fireworks spot).

## Pull requests

1. Keep changes small and focused, with a detailed commit message.
2. Update `README.md`, `README.pt-BR.md`, and `README.es.md` together when behavior changes.
3. Add or update Crystal specs for core changes and keep `tests/run.mjs` green.
4. Note user-visible changes in `CHANGELOG.md`.

## License / Licença / Licencia

By contributing, you agree that your contributions are licensed under the MIT License (see `LICENSE`).
