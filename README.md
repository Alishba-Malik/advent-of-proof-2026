# Advent of Proof 2026
Solutions to Advent of Proof 2026, an annual theorem-proving contest organized by TypeSig (December 12–23, 2026). A collection of formal proofs developed using Lean 4, covering the mathematical and computational properties presented in the daily challenges.
## Environment

- Proof Assistant: Lean 4
- Dependency Manager: Elan
- Build System: Lake
- Mathematical Library: Mathlib 4
- Lean Version: `v4.36.0`

## Repository Structure

```text
advent-of-proof-2026/
├── AdventOfProof2026/
│   ├── Day01/
│   │   └── Encryption.lean
│   ├── Day02/
│   │   └── Challenge.lean
│   └── ...
├── AdventOfProof2026.lean
├── Main.lean
├── lakefile.toml
├── lake-manifest.json
├── lean-toolchain
└── README.md
```

## Setup

Install Lean 4 using [Elan](https://lean-lang.org/install/).

Clone this repository and install dependencies:

```bash
lake update
lake exe cache get
```

Build the project:

```bash
lake build
```

## Verifying Solutions

Individual Lean files can be checked using:

```bash
lake env lean path/to/Challenge.lean
```

The complete project can be checked using:

```bash
lake build
```

## Progress

This repository documents my solutions and progress throughout Advent of Proof 2026.

**Contest:** [TypeSig – Advent of Proof 2026](https://typesig.tardis.ac/aop-2026)
