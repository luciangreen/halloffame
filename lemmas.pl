% Machine-checked lemmas for halloffame: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(sorted_desc).
lemma_name(size).
lemma_name(qualifies_iff_listed).
lemma_name(old_order_kept).

lemma(sorted_desc, _, Out) :- pairs_values(Out, Vs), msort(Vs, A), reverse(A, D), D == Vs.
lemma(size, hof(N, T, _), Out) :- length(T, L), length(Out, K), K =:= min(N, L + 1).
lemma(qualifies_iff_listed, hof(N, T, New), Out) :- New = _-S, length(T, L), aggregate_all(count, (member(_-S2, T), S2 >= S), Ahead),
    ( (L < N ; Ahead < N) -> memberchk(New, Out) ; true ).
lemma(old_order_kept, hof(_, T, New), Out) :- ( selectchk(New, Out, O2) -> true ; O2 = Out ), append(O2, _, T).
