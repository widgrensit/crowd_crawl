-module(crowd_crawl_index_controller).

-export([index/1]).

-spec index(cowboy_req:req()) ->
    {sendfile, integer(), map(), {non_neg_integer(), non_neg_integer(), file:filename()}, binary()}.
index(_Req) ->
    Path = filename:join(code:priv_dir(crowd_crawl), "static/index.html"),
    {sendfile, 200, #{}, {0, filelib:file_size(Path), Path}, ~"text/html"}.
