# Advent of Code

My solutions to [Advent of Code](https://adventofcode.com/) puzzles, across several years and languages.

| Year | Language | Days |
|------|----------|------|
| 2015 | OCaml | 1–5 |
| 2019 | Go | 1–16, 18–21, 23–25 |
| 2020 | Rust | 1–17, 19–21 |
| 2021 | Rust | 1–10 |
| 2022 | Haskell | 1–16, 18–23 |
| 2022 | Elixir | 1–4 |
| 2023 | OCaml | 5–17 |
| 2024 | Gleam | 1–9, 11, 13, 17 |
| 2025 | Picat | 1–11 (of 12) |
| 2026 | Python | 1–8 |

## Setup

Every toolchain is provided by the Nix flake:

```sh
nix develop          # all languages
nix develop .#rust   # or just one: ocaml, go, rust, haskell, elixir, gleam, picat, python
```

## Inputs

Puzzle inputs and examples aren't included, since Advent of Code asks that they aren't redistributed. Put your own in each day's directory before running; `.gitignore` keeps them out of the repository.

| Year | Input files | Run from the day's directory |
|------|-------------|------------------------------|
| 2015 | `input.txt`, `input-small.txt` | `dune exec ./main.exe` |
| 2019 | `N.in` (read from stdin) | `go run N.go < N.in` |
| 2020 | `in`, `in.small` (read from stdin) | `cargo run --release < in` |
| 2021 | `in`, `in.small` | `cargo run --release` |
| 2022 | `in`, `in.small` | `runghc main.hs` or `elixir main.exs` |
| 2023 | `input.txt`, `input.small.txt` | `dune exec ./main.exe` |
| 2024 | `src/day_N/in.txt`, `test/day_N/in.txt` | `gleam run -m day_N/main` or `gleam test`, from `2024/gleam` |
| 2025 | `in`, `in.small` | `picat main.pi` |
| 2026 | `input.txt`, `input-small.txt` | `python3 main.py` |
