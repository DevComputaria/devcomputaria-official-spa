module Sections.Videos exposing (view)

import Components.VideoEmbed as VideoEmbed
import Html exposing (..)
import Html.Attributes exposing (..)


videoIds : List String
videoIds =
    [ "9N30d4D-kZM"
    , "wuyUHC84_SE"
    , "MiDSQd-kgpk"
    , "_wD4cC9OcME"
    ]


view : Html msg
view =
    section
        [ Html.Attributes.id "videos"
        , class "py-24 bg-zinc-950 px-8"
        ]
        [ div [ class "max-w-7xl mx-auto" ]
            [ h2 [ class "text-sm font-mono mb-12 tracking-[0.5em] text-center uppercase text-zinc-500 font-bold" ]
                [ text "DevComputaria Soundtrack" ]
            , div [ class "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4" ]
                (List.map VideoEmbed.view videoIds)
            ]
        ]
