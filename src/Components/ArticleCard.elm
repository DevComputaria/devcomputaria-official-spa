module Components.ArticleCard exposing (Article, view)

import Html exposing (..)
import Html.Attributes exposing (..)


type alias Article =
    { category : String
    , title : String
    , description : String
    , url : String
    }


view : Article -> Html msg
view article =
    a
        [ href article.url
        , target "_blank"
        , class "content-card p-8 group"
        ]
        [ span [ class "text-[10px] font-mono text-zinc-500 uppercase" ]
            [ text article.category ]
        , h3 [ class "text-2xl font-bold my-4 group-hover:italic uppercase tracking-tighter" ]
            [ text article.title ]
        , p [ class "text-zinc-400 text-sm italic" ]
            [ text article.description ]
        ]
