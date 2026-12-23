-module(crowd_crawl_game_tests).

-include_lib("eunit/include/eunit.hrl").

failed_dodge_takes_counter_attack_test() ->
    {ok, State0} = crowd_crawl_game:init(#{seed => 1}),
    {ok, State1} = crowd_crawl_game:join(~"hero", State0),
    Hero = maps:get(hero, State1),
    Combat = State1#{
        phase => combat,
        hero => Hero#{hp => 1000, defense => -100},
        enemies => [#{attack => 10}]
    },
    {ok, After} = crowd_crawl_game:handle_input(~"hero", #{~"action" => ~"dodge"}, Combat),
    ?assertEqual(890, maps:get(hp, maps:get(hero, After))).
