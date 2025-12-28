port module Ports exposing (sendMouse)

-- Port para enviar coordenadas do mouse para JavaScript
port sendMouse : { x : Float, y : Float } -> Cmd msg
