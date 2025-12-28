module Sections.Hero exposing (view)

import Html exposing (..)
import Html.Attributes exposing (..)


view : Html msg
view =
    section [ class "h-[80vh] flex flex-col justify-center items-center text-center px-4" ]
        [ h1 [ class "text-7xl md:text-9xl font-black mb-2 uppercase leading-none italic" ]
            [ text "DEV"
            , br [] []
            , span [ class "outline-text" ] [ text "COMPUTARIA" ]
            ]
        , p [ class "font-mono text-zinc-500 text-xs tracking-[0.5em] uppercase mb-12" ]
            [ text "Extreme Go Horse & Legacy Systems" ]
        , div [ class "flex flex-wrap gap-4 justify-center" ]
            [ a
                [ href "#articles"
                , class "px-8 py-3 bg-white text-black font-bold font-mono text-[10px] uppercase hover:invert transition"
                ]
                [ text "Manifesto & Artigos" ]
            , a
                [ href "#projects"
                , class "px-8 py-3 border border-white font-bold font-mono text-[10px] uppercase hover:bg-white hover:text-black transition"
                ]
                [ text "Projetos" ]
            , a
                [ href "#videos"
                , class "px-8 py-3 border border-white font-bold font-mono text-[10px] uppercase hover:bg-white hover:text-black transition"
                ]
                [ text "The Anthems" ]
            ]
        ]
