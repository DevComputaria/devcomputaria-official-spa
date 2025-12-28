module Main exposing (main)

import Browser
import Components.Nav as Nav
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (on)
import Json.Decode as Decode
import Ports
import Sections.Articles as Articles
import Sections.Footer as Footer
import Sections.Hero as Hero
import Sections.Projects as Projects
import Sections.Videos as Videos


main : Program () Model Msg
main =
    Browser.element
        { init = init
        , view = view
        , update = update
        , subscriptions = subscriptions
        }


type alias Model =
    { mouseX : Float
    , mouseY : Float
    }


type Msg
    = MouseMove Float Float


init : () -> ( Model, Cmd Msg )
init _ =
    ( { mouseX = -1000
      , mouseY = -1000
      }
    , Cmd.none
    )


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        MouseMove x y ->
            ( { model | mouseX = x, mouseY = y }
            , Ports.sendMouse { x = x, y = y }
            )


subscriptions : Model -> Sub Msg
subscriptions _ =
    Sub.none


view : Model -> Html Msg
view model =
    div
        [ on "mousemove" mouseDecoder
        ]
        [ Nav.view
        , Hero.view
        , Articles.view
        , Projects.view
        , Videos.view
        , Footer.view
        ]


mouseDecoder : Decode.Decoder Msg
mouseDecoder =
    Decode.map2 MouseMove
        (Decode.field "clientX" Decode.float)
        (Decode.field "clientY" Decode.float)
