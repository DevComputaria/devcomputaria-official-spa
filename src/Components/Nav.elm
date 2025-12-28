module Components.Nav exposing (view)

import Html exposing (..)
import Html.Attributes exposing (..)


view : Html msg
view =
    nav
        [ class "fixed top-0 w-full z-50 flex justify-between items-center p-6 mix-blend-difference"
        ]
        [ div [ class "flex items-center gap-4" ]
            [ img
                [ src "https://avatars.githubusercontent.com/u/78062339?s=400"
                , alt "Logo"
                , class "w-10 h-10 rounded-full border border-white"
                ]
                []
            , div [ class "flex flex-col" ]
                [ span [ class "text-xl font-bold tracking-tighter uppercase font-mono leading-none" ]
                    [ text "DevComputaria" ]
                , span [ class "text-[8px] font-mono text-zinc-400 tracking-[0.2em] mt-1 uppercase" ]
                    [ text "ANAPRODEGUA: Analista + Programador + Fi duma Égua" ]
                ]
            ]
        , div [ class "hidden md:flex gap-6 text-[10px] uppercase tracking-widest font-mono" ]
            [ a [ href "https://github.com/DevComputaria", target "_blank", class "hover:line-through" ]
                [ text "GitHub" ]
            , a [ href "https://t.me/DevComputaria", target "_blank", class "hover:line-through" ]
                [ text "Telegram" ]
            , a [ href "https://www.youtube.com/@devcomputaria8192", target "_blank", class "hover:line-through" ]
                [ text "YouTube" ]
            ]
        ]
