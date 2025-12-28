module Components.VideoEmbed exposing (view)

import Html exposing (..)
import Html.Attributes exposing (..)


view : String -> Html msg
view videoId =
    div [ class "video-container" ]
        [ iframe
            [ src ("https://www.youtube.com/embed/" ++ videoId)
            , attribute "frameborder" "0"
            , attribute "allowfullscreen" ""
            ]
            []
        ]
