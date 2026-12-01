# Advent of Code 2026

Advent of Code 2026 solutions written in [Gleam](https://gleam.run/) — a friendly, statically typed functional language that compiles to Erlang/BEAM and JavaScript.

## Why Gleam?

- **Modern and gaining momentum**: Gleam has a growing ecosystem, excellent tooling, and an active community.
- **Friendly functional programming**: immutable data, pattern matching, and a strong type system without heavy ceremony.
- **Great fit for puzzles**: expressive pipelines, algebraic types, and reliable refactors make AoC-style problem solving pleasant.
- **Practical runtime**: runs on the BEAM, known for robustness and great concurrency (useful beyond AoC too).

## Layout

```text
.
├── gleam.toml
├── inputs/                 # Puzzle inputs (gitignored), example inputs allowed
│   └── day_01.example.txt
├── src/
│   ├── aoc2026.gleam       # Main entry point / dispatcher
│   └── days/
│       └── day_01.gleam    # Day 01 solution template
└── test/
    └── aoc2026_test.gleam  # Tests
```

## Setup

Install Gleam: https://gleam.run/getting-started/installing/

Then fetch dependencies:

```sh
gleam deps download
```

## Usage

Run tests:

```sh
gleam test
```

Run a specific day (after wiring it up in `src/aoc2026.gleam`):

```sh
gleam run -- 1
```

## Inputs

Place your personal puzzle inputs in `inputs/` as `day_01.txt`, `day_02.txt`, etc.  
Puzzle inputs are gitignored by default; example inputs (`*.example.txt`) can be committed.
