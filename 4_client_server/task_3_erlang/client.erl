-module(client).
-export([main/1]).
main([Cmd]) ->
    io:setopts(standard_io, [{encoding, unicode}]),
    {ok,S}=gen_tcp:connect({127,0,0,1},5053,[binary,{packet,line},{active,false}]),
    gen_tcp:send(S,atom_to_list(Cmd)++"\n"),
    {ok,Reply}=gen_tcp:recv(S,0),
    io:format("~ts~n",[unicode:characters_to_list(Reply)]),
    gen_tcp:close(S);
main(_) -> io:format("Использование: client NEXT | client 'DONE a'~n").
