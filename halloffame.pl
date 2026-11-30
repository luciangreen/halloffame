%% halloffame - Hall-of-fame table insertion
%% Based on: fingertipmrsnakes (hall of fame), prologgame
%% Author: Lucian Green, with Claude (Opus 5.5)

run(hof(N, Table, New), Out) :- insert(Table, New, T1), take(N, T1, Out).

insert([], New, [New]).
insert([X-S|T], NN-NS, Out) :- ( S >= NS -> Out = [X-S|Out1], insert(T, NN-NS, Out1) ; Out = [NN-NS, X-S|T] ).

take(0, _, []) :- !.
take(_, [], []) :- !.
take(K, [H|T], [H|R]) :- K1 is K - 1, take(K1, T, R).
