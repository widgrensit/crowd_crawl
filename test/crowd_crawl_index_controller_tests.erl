-module(crowd_crawl_index_controller_tests).

-include_lib("eunit/include/eunit.hrl").

index_matches_nova_sendfile_contract_test() ->
    Req = crowd_crawl_test_typing:ill_typed(#{}),
    {sendfile, 200, Headers, {0, Size, Path}, Mime} = crowd_crawl_index_controller:index(Req),
    ?assertEqual(#{}, Headers),
    ?assertEqual(~"text/html", Mime),
    ?assertEqual(filelib:file_size(Path), Size),
    ?assert(Size > 0).
