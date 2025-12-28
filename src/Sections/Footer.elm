module Sections.Footer exposing (view)

import Html exposing (..)
import Html.Attributes exposing (..)


view : Html msg
view =
    footer [ class "py-12 text-center font-mono text-[9px] text-zinc-700 tracking-[0.3em]" ]
        [ p [] [ text "DEVCOMPUTARIA // ANAPRODEGUA // © 2025" ] ]
