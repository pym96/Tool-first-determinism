# Tool-First Determinism

Tool-First Determinism is an agent skill that makes exact, checkable work go through deterministic tools instead of long-form language-model reasoning.

The rule is simple: do not ask an AI to count letters in `strawberry`, do arithmetic in its head, manually compare strings, or verbally execute an algorithm when an agent can run a script, REPL, shell utility, NumPy, Octave, parser, or test runner.

## Why this skill exists

LLMs are useful coordinators, but exact computation should be delegated to tools. Humans use calculators because they are faster, more accurate, and more reliable than mental arithmetic. Agents should do the same.

This skill helps an agent switch from "reason harder" to "call the right tool" for tasks such as:

- Counting letters, characters, words, rows, tokens, fields, or matches.
- Arithmetic, matrix math, statistics, numerical methods, and unit conversions.
- String search, comparison, transcription, normalization, extraction, sorting, and diffing.
- Evaluating concrete algorithms, functions, parsers, serializers, hashes, or encodings.
- Verifying exact claims with a short deterministic program.

## Installation

### One-line install

```sh
curl -fsSL https://raw.githubusercontent.com/pym96/Tool-first-determinism/main/install.sh | sh
```

By default, this installs the skill to:

```text
~/.codex/skills/tool-first-determinism/SKILL.md
```

Restart your agent after installing so it can discover the skill.

### Install into a custom skills directory

For agents that load skills from `~/.agents/skills`, run:

```sh
curl -fsSL https://raw.githubusercontent.com/pym96/Tool-first-determinism/main/install.sh | sh -s -- --dest ~/.agents/skills
```

### Install from a local clone

```sh
git clone https://github.com/pym96/Tool-first-determinism.git
cd Tool-first-determinism
./install.sh
```

Or install to a custom directory:

```sh
./install.sh --dest ~/.agents/skills
```

To overwrite an existing installation:

```sh
./install.sh --force
```

## Manual installation

Copy `SKILL.md` into a skill directory named `tool-first-determinism`:

```text
~/.codex/skills/tool-first-determinism/SKILL.md
```

or:

```text
~/.agents/skills/tool-first-determinism/SKILL.md
```

Then restart your agent.

## How to use it

Once installed, the skill is model-invoked. You do not need to mention it explicitly. It should trigger when a task asks for exact computation, exact string handling, or the output of a concrete algorithm/function.

Example prompts:

```text
How many r's are in strawberry?
```

```text
Compute this matrix product exactly.
```

```text
Compare these two strings and tell me whether they differ only by whitespace.
```

```text
What does this function return for input X?
```

Expected agent behavior:

1. Identify the deterministic subproblem.
2. Choose the smallest reliable tool.
3. Run the tool.
4. Read the answer from tool output.
5. Report the result and method briefly.

## Repository layout

```text
.
├── README.md
├── SKILL.md
└── install.sh
```

## Publishing to GitHub

From this repository directory:

```sh
git init
git add README.md SKILL.md install.sh
git commit -m "Add tool-first determinism skill"
git branch -M main
git remote add origin https://github.com/pym96/Tool-first-determinism.git
git push -u origin main
```

## License

Add a license before publishing if you want others to reuse, modify, or redistribute this skill.
