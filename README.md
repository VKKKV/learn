# Learn

Public learning index and practice repository: code exercises, small projects, and links to
external material.

Everything here is public-safe. Do not commit secrets, credentials, API keys, tokens, personal
notes, host inventory, machine paths, or operational details. Long-form private notes live in a
separate private repository, not here.

## Index

### Algorithms and problem solving

- `leetCode/hot100/` — LeetCode Hot 100, one file per problem named by slug: 100 Python
  solutions and 54 C solutions. `README.md` is the problem index (title / slug / category /
  difficulty).
- `leetCode/` — seven earlier solutions (C++/C/Python) for two-sum, add-two-numbers,
  longest-substring, longest-palindrome, and median-of-two-arrays, kept as alternative
  implementations.
- `number-theory/` — 34 Typst notes, from congruence basics through CRT, Möbius inversion,
  Du Jiao sieve, and Pell equations. Rendered with the shared layout in `typst/template.typ`.

### Low-level and systems

- `assemble/` — x86-64 assembly practice: AT&T-syntax register/memory exercises, a hello-world
  build, and Intel-syntax examples.
- `c/` — C basics (`p1`–`p5`) plus two small vulnerability labs under `c/vuln/`.
- `rust/` — Rust experiments: ownership, pointers, formatting, doc-comments, minigrep, and two
  larger scratch crates.
- `zig/` — Ziglings 0.16 (108 finished exercises, 8 still unsolved under `exercises/unsolved/`)
  and a language-feature scratchpad.
- `angr_ctf/` — 17 angr symbolic-execution challenges, each directory holding the upstream
  binary, scaffold, and solution script.

### Web, backend, and smart contracts

- `go/` — Go language exercises, a Gin hello-world, and a URL-shortener experiment.
- `javascript/` — mouse-follower cursor effect extracted from a theme; see its own README for
  the source and behaviour notes.
- `solidity/` — Ethereum contract exercises: storage, structs, inheritance, and a fund-me
  example.

### Python and security practice

- `python/` — CryptoHack scripts, Scapy experiments, Z3 examples, and a small Flask upload demo.
- `forge/` — Minecraft Forge mod: blocks, items, entities with animations, datagen, custom
  recipes, and a polishing-station GUI.

### Graphics, documents, and media

- `glsl/` — fragment and compute shader experiments (triangle, noise, weather effects).
- `matplotlib/` — plotting examples.
- `latex/`, `typst/` — document experiments; `typst/template.typ` and
  `typst/install-template.sh` provide the shared math-note layout used by `number-theory/`.
- `strudel/` — live-coding music experiment.

### Language scratchpads

- `java/` — concurrency experiment.
- `lisp/`, `lua/` — language basics.

## External cheat sheets

- Bash: https://github.com/skywind3000/awesome-cheatsheets
- Pwntools: https://github.com/Gallopsled/pwntools
- tshark: https://gist.github.com/githubfoam/6c9e07f95c2eb03ec4ae9709252c713f

## Repository policy

- Keep filenames and directory names public-safe.
- Prefer English filenames and directory names.
- Write README files as indexes, not private journals.
- Anything mentioning private infrastructure, credentials, unpublished writing, personal
  workflow details, or machine-specific configuration belongs in the private knowledge base,
  not here.
- Generated caches and build outputs stay untracked; only sources are committed.

## Quick checks

```bash
# Show repo state
git status --short --branch

# Check for common secret-looking strings before publishing
git grep -n -E 'secret|token|api[_-]?key|password|passwd|BEGIN .*PRIVATE|github_pat|AKIA' -- .

# Verify Hot 100 Python syntax
python -m py_compile leetCode/hot100/*.py

# Verify Hot 100 C syntax
for f in leetCode/hot100/*.c; do gcc -std=c11 -fsyntax-only "$f" || exit 1; done
```
