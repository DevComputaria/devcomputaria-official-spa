module Sections.Projects exposing (view)

import Components.ProjectCard as ProjectCard
import Html exposing (..)
import Html.Attributes exposing (..)


projects : List ProjectCard.Project
projects =
    [ { name = "bacen-navigator"
      , description = "Navegador e consultas aos sistemas e APIs do Banco Central do Brasil"
      , language = "TypeScript"
      , stars = "0"
      , url = "https://github.com/DevComputaria/bacen-navigator"
      }
    , { name = "Iso20022Library"
      , description = "Biblioteca completa para mensagens ISO 20022 no sistema financeiro"
      , language = "C#"
      , stars = "0"
      , url = "https://github.com/DevComputaria/Iso20022Library"
      }
    , { name = "CangaceiroDevVagas"
      , description = "Agregador de vagas para devs do Nordeste - o cangaceiro digital"
      , language = "JavaScript"
      , stars = "0"
      , url = "https://github.com/DevComputaria/CangaceiroDevVagas"
      }
    , { name = "GuiaSegurancaParaDevs"
      , description = "Guia prático de segurança para desenvolvedores brasileiros"
      , language = "Markdown"
      , stars = "0"
      , url = "https://github.com/DevComputaria/GuiaSegurancaParaDevs"
      }
    , { name = "EFinanceira.Core.Package"
      , description = "Package para geração e validação de arquivos e-Financeira (Receita Federal)"
      , language = "C#"
      , stars = "0"
      , url = "https://github.com/DevComputaria/EFinanceira.Core.Package"
      }
    , { name = "devcomputaria-official-spa"
      , description = "Site oficial em Elm com design brutalista e starfield interativo"
      , language = "Elm"
      , stars = "0"
      , url = "https://github.com/DevComputaria/devcomputaria-official-spa"
      }
    ]


view : Html msg
view =
    section
        [ Html.Attributes.id "projects"
        , class "py-24 px-8 max-w-6xl mx-auto"
        ]
        [ h2 [ class "text-3xl font-bold font-mono mb-12 uppercase italic border-b border-zinc-800 pb-4" ]
            [ text "Projetos Open Source" ]
        , div [ class "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4" ]
            (List.map ProjectCard.view projects)
        ]
