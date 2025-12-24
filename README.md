# Ruby 4 Docker Sandbox — Ruby::Box

This repository contains a lightweight **Docker + Alpine** sandbox for experimenting with **Ruby 4.0.0-preview3** and the new **Ruby::Box** runtime.

Ruby::Box introduces isolated class and constant worlds inside a single Ruby process, making it possible to run conflicting libraries, plugins, and user code safely.

This sandbox lets you test that behavior in a clean, reproducible environment.

---

## What is Ruby::Box?

Ruby::Box creates **independent class universes** inside the same Ruby VM.

Each Box has its own:
- Classes
- Modules
- Constants
- `$LOAD_PATH`
- `require` state

But shares:
- Memory
- Threads
- Garbage Collector

This allows multiple versions of the same library to run side-by-side without collisions.

---

## What this sandbox demonstrates

This project shows how Ruby::Box can:

- Load two libraries with the same class names
- Keep them fully isolated
- Run them inside the same Ruby process
- Avoid namespace and constant collisions

This is the foundation for:
- Plugin systems
- Multi-tenant Ruby runtimes
- Safe execution of third-party code
- Ruby extension marketplaces

---

## Requirements

- Docker
- Docker Compose

No Ruby installation is required on the host machine.

---

## Running the sandbox

Build the image:

```bash
docker compose run --rm ruby4 sh
docker compose run --rm ruby4 irb
