# The Lab

A static sketchbook for early mechanic tests, rough game prototypes, and proof-of-concept experiments.

## Running Locally

```sh
./scripts/serve.sh
# or
npx -y serve -l 3000
# or
python3 -m http.server 3000
```

Then open `http://localhost:3000/`.

## Validation

Before committing changes, run:

```sh
python3 scripts/check.py
```

## Contributing (for AI Agents)

See [AGENTS.md](AGENTS.md) for isolation rules, conventions, and when to graduate a project to its own repository.
