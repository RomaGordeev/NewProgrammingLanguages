edge(a,b). edge(a,c). edge(b,d). edge(c,d). edge(d,e). edge(d,b).
path(From, To, Path) :- walk(From, To, [From], Reverse), reverse(Reverse, Path).
walk(To, To, Seen, Seen).
walk(From, To, Seen, Path) :-
    dif(From, To), edge(From, Next), \+ memberchk(Next, Seen),
    walk(Next, To, [Next|Seen], Path).
main :-
    findall(P, path(a,e,P), Paths), writeln(Paths),
    (path(e,a,_) -> writeln(unexpected) , halt(1) ; writeln(no_reverse_path)),
    Paths = [[a,b,d,e],[a,c,d,e]].
