# halloffame

Hall-of-fame table insertion

Inserts a new `Name-Score` into a top-N hall of fame sorted by score, highest first. A new entry ranks below existing entries with the same score, and the table is cut back to N entries.

Based on: fingertipmrsnakes (hall of fame), prologgame

## Usage

```prolog
?- consult('halloffame.pl').

?- run(hof(3,[],ann-5), Out).
Out = [ann-5].

?- run(hof(1,[bo-9],ann-5), Out).
Out = [bo-9].

?- run(hof(2,[bo-5],ann-5), Out).
Out = [bo-5,ann-5].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `halloffame.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
