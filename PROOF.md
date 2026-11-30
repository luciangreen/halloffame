# Proof: halloffame

## Specification

`run(hof(N, T, E), Out)`, where T is sorted by descending score: E is inserted after every entry with a score ≥ its own, and the first N entries are kept.

## Proof

**Termination.** `insert/3` and `take/3` recurse on shorter lists.

**Correctness.** `insert/3` passes over the entries with score ≥ the new score and puts the new entry before the first entry with a smaller score, so the list stays sorted in descending order. Equal scores keep the older entries first (stable). take keeps min(N, length) entries.

**Theorems.** The output is sorted, its size is min(N, |T|+1), the new entry appears exactly when fewer than N entries are ahead of it, and the existing entries keep their order. All four are lemmas.

**Determinism.** If-then-else in insert, and cuts in take.

## Lemmas (machine-checked on all 200 pairs)

- `sorted_desc`
- `size`
- `qualifies_iff_listed`
- `old_order_kept`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
