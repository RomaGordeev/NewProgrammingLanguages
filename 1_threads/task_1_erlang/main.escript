#!/usr/bin/env escript
main(_) ->
    N = 200000, Workers = 4,
    {T1, Serial} = timer:tc(fun() -> count(2,N) end),
    {T2, Parallel} = timer:tc(fun() -> parallel(N,Workers) end),
    true = (Serial =:= Parallel),
    true = (Serial =:= 17984),
    io:format("serial=~B parallel=~B~nserial_us=~B parallel_us=~B~n", [Serial,Parallel,T1,T2]).
prime(2) -> true;
prime(N) when N < 2; N rem 2 =:= 0 -> false;
prime(N) -> trial(N,3).
trial(N,D) when D*D > N -> true;
trial(N,D) when N rem D =:= 0 -> false;
trial(N,D) -> trial(N,D+2).
count(A,B) -> lists:foldl(fun(X,S) -> case prime(X) of true -> S+1; false -> S end end,0,lists:seq(A,B)).
parallel(N,W) ->
    Parent = self(), Ref = make_ref(),
    [spawn(fun() -> A = 2 + (N-1)*I div W,
                    B = 1 + (N-1)*(I+1) div W,
                    Parent ! {Ref,count(A,B)} end) || I <- lists:seq(0,W-1)],
    collect(Ref,W,0).
collect(_,0,S) -> S;
collect(Ref,N,S) -> receive {Ref,K} -> collect(Ref,N-1,S+K) after 30000 -> error(worker_timeout) end.
