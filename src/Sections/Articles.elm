module Sections.Articles exposing (view)

import Components.ArticleCard as ArticleCard
import Html exposing (..)
import Html.Attributes exposing (..)


articles : List ArticleCard.Article
articles =
    [ { category = "Foundational"
      , title = "Manifesto XGIAH (Xtreme Go-IA Horse)"
      , description = "A evolução brutalista da metodologia que rege o caos e a IA."
      , url = "https://medium.com/@devcomputaria/manifesto-xgiah-xtreme-go-ia-horse-868d2c948181"
      }
    , { category = "Stories"
      , title = "Hotfix: Natal no Compliance e outros Bugs"
      , description = "Compliance vs Espírito Natalino: O desespero do deploy."
      , url = "https://medium.com/@devcomputaria/hotfix-natal-no-compliance-e-outros-bugs-71b76618df34"
      }
    , { category = "Incident Report"
      , title = "Branch PROD em Chamas V2.1"
      , description = "Relatos técnicos de quando o servidor decidiu parar."
      , url = "https://medium.com/@devcomputaria/branch-prod-em-chamas-v2-1-5045a851e6c2"
      }
    , { category = "Philosophy"
      , title = "Branch, Hotfix, Legado: Viva a conciliação"
      , description = "Sobrevivendo ao código que paga as contas."
      , url = "https://medium.com/@devcomputaria/branch-hotfix-legado-viva-a-conciliacao-8e7078adbb3a"
      }
    ]


view : Html msg
view =
    section
        [ Html.Attributes.id "articles"
        , class "py-24 px-8 max-w-6xl mx-auto"
        ]
        [ h2 [ class "text-3xl font-bold font-mono mb-12 uppercase italic border-b border-zinc-800 pb-4" ]
            [ text "DevComputaria Insights" ]
        , div [ class "grid grid-cols-1 md:grid-cols-2 gap-6" ]
            (List.map ArticleCard.view articles)
        ]
