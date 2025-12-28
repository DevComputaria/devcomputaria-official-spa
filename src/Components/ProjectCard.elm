module Components.ProjectCard exposing (Project, view)

import Html exposing (..)
import Html.Attributes exposing (..)


type alias Project =
    { name : String
    , description : String
    , language : String
    , stars : String
    , url : String
    }


view : Project -> Html msg
view project =
    a
        [ href project.url
        , target "_blank"
        , class "content-card p-6 group"
        ]
        [ div [ class "flex justify-between items-start mb-3" ]
            [ h3 [ class "text-xl font-bold group-hover:italic uppercase tracking-tight" ]
                [ text project.name ]
            , span [ class "text-[10px] font-mono text-zinc-500" ]
                [ text ("⭐ " ++ project.stars) ]
            ]
        , p [ class "text-zinc-400 text-sm mb-4" ]
            [ text project.description ]
        , span [ class "text-[9px] font-mono uppercase tracking-widest text-zinc-600" ]
            [ text project.language ]
        ]
