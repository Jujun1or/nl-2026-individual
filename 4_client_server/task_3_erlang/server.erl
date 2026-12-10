-module(server).
-export([start/0, session/2]).
send_utf8(Socket, Text) -> gen_tcp:send(Socket, unicode:characters_to_binary(Text)).
start() ->
  io:setopts(standard_io, [{encoding, unicode}]),
  {ok,L}=gen_tcp:listen(5053,[binary,{packet,line},{active,false},{reuseaddr,true},{ip,{127,0,0,1}}]),
  io:format("Сервер слушает порт 5053~n"),
  accept(L).
accept(L) -> {ok,S}=gen_tcp:accept(L), spawn(?MODULE,session,[S,[]]), accept(L).
session(S,Done) ->
  case gen_tcp:recv(S,0) of
    {ok,B} -> Cmd=string:trim(binary_to_list(B)), All=[{a,[]},{b,[a]},{c,[a]},{d,[b,c]}],
      case Cmd of
        "NEXT" -> Ready=[K || {K,Deps} <- All, not lists:member(K,Done), lists:all(fun(X)->lists:member(X,Done) end,Deps)], send_utf8(S,io_lib:format("Можно выполнить: ~p~n",[Ready])), session(S,Done);
        "DONE "++Name -> Key=list_to_atom(Name), case lists:keyfind(Key,1,All) of
          {Key,Deps} -> case lists:all(fun(X)->lists:member(X,Done) end,Deps) of true -> send_utf8(S,"Шаг выполнен\n"), session(S,[Key|Done]); false -> send_utf8(S,"Сначала выполните зависимости\n"), session(S,Done) end;
          false -> send_utf8(S,"Неизвестный шаг\n"), session(S,Done)
        end;
        _ -> send_utf8(S,"Команды: NEXT или DONE a|b|c|d\n"), session(S,Done)
      end;
    _ -> gen_tcp:close(S)
  end.
