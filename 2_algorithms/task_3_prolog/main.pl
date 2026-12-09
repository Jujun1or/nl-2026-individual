:- initialization(main).
meeting(9,10). meeting(10,12). meeting(11,13). meeting(13,14). meeting(14,16). meeting(15,17).
select_meetings([], _, []).
select_meetings([meeting(S,E)|T], Last, R) :-
    (S >= Last -> R=[meeting(S,E)|Rest], select_meetings(T,E,Rest)
    ; select_meetings(T,Last,R)).
main :- findall(meeting(S,E),meeting(S,E),M), sort(2,@=<,M,Sorted),
    select_meetings(Sorted,0,Chosen), writeln('Непересекающиеся встречи:'), maplist(writeln,Chosen), halt.
