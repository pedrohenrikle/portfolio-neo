module Main exposing (..)

import Browser
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (onClick)


-- MAIN

main : Program () Model Msg
main =
    Browser.element
        { init = init
        , update = update
        , subscriptions = subscriptions
        , view = view
        }


-- MODEL

type Section
    = About
    | Experience
    | Skills
    | Contact


type alias Model =
    { activeSection : Section
    , menuOpen : Bool
    }


init : () -> ( Model, Cmd Msg )
init _ =
    ( { activeSection = About, menuOpen = False }, Cmd.none )


-- UPDATE

type Msg
    = SetSection Section
    | ToggleMenu


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        SetSection section ->
            ( { model | activeSection = section, menuOpen = False }, Cmd.none )

        ToggleMenu ->
            ( { model | menuOpen = not model.menuOpen }, Cmd.none )


-- SUBSCRIPTIONS

subscriptions : Model -> Sub Msg
subscriptions _ =
    Sub.none


-- VIEW

view : Model -> Html Msg
view model =
    div [ class "terminal-root" ]
        [ viewScanlines
        , viewHeader model
        , viewMain model
        , viewFooter
        ]


viewScanlines : Html Msg
viewScanlines =
    div [ class "scanlines" ] []


viewHeader : Model -> Html Msg
viewHeader model =
    header [ class "terminal-header" ]
        [ div [ class "header-top" ]
            [ div [ class "window-controls" ]
                [ span [ class "dot red" ] []
                , span [ class "dot yellow" ] []
                , span [ class "dot green" ] []
                ]
            , div [ class "header-title" ]
                [ text "pedro@klein:~$ " 
                , span [ class "blink-cursor" ] [ text "▮" ]
                ]
            , button [ class "menu-toggle", onClick ToggleMenu ]
                [ text (if model.menuOpen then "✕" else "☰") ]
            ]
        , nav [ class ("terminal-nav" ++ if model.menuOpen then " open" else "") ]
            [ navItem About model.activeSection "./about"
            , navItem Experience model.activeSection "./experience"
            , navItem Skills model.activeSection "./skills"
            , navItem Contact model.activeSection "./contact"
            ]
        ]


navItem : Section -> Section -> String -> Html Msg
navItem section activeSection path =
    let
        label =
            case section of
                About -> "about.sh"
                Experience -> "experience.sh"
                Skills -> "skills.sh"
                Contact -> "contact.sh"

        isActive =
            section == activeSection
    in
    button
        [ class ("nav-item" ++ if isActive then " active" else "")
        , onClick (SetSection section)
        ]
        [ span [ class "nav-prefix" ] [ text (if isActive then "> " else "  ") ]
        , text label
        ]


viewMain : Model -> Html Msg
viewMain model =
    main_ [ class "terminal-main" ]
        [ div [ class "terminal-window" ]
            [ div [ class "terminal-prompt" ]
                [ span [ class "prompt-user" ] [ text "pedro@klein" ]
                , span [ class "prompt-sep" ] [ text ":" ]
                , span [ class "prompt-path" ] [ text ("~/" ++ sectionPath model.activeSection) ]
                , span [ class "prompt-dollar" ] [ text " $" ]
                , span [ class "prompt-cmd" ] [ text (" ./" ++ sectionPath model.activeSection ++ ".sh") ]
                ]
            , div [ class "terminal-output" ]
                [ viewSection model.activeSection ]
            ]
        ]


sectionPath : Section -> String
sectionPath section =
    case section of
        About -> "about"
        Experience -> "experience"
        Skills -> "skills"
        Contact -> "contact"


viewSection : Section -> Html Msg
viewSection section =
    case section of
        About -> viewAbout
        Experience -> viewExperience
        Skills -> viewSkills
        Contact -> viewContact


-- ABOUT SECTION

viewAbout : Html Msg
viewAbout =
    div [ class "section-content" ]
        [ div [ class "ascii-art" ]
            [ pre []
                [ text """
  ██████╗ ███████╗██████╗ ██████╗  ██████╗ 
  ██╔══██╗██╔════╝██╔══██╗██╔══██╗██╔═══██╗
  ██████╔╝█████╗  ██║  ██║██████╔╝██║   ██║
  ██╔═══╝ ██╔══╝  ██║  ██║██╔══██╗██║   ██║
  ██║     ███████╗██████╔╝██║  ██║╚██████╔╝
  ╚═╝     ╚══════╝╚═════╝ ╚═╝  ╚═╝ ╚═════╝ """ ]
            ]
        , div [ class "about-block" ]
            [ div [ class "line" ]
                [ span [ class "key" ] [ text "name        " ]
                , span [ class "value" ] [ text "Pedro Henrique Fermino Klein" ]
                ]
            , div [ class "line" ]
                [ span [ class "key" ] [ text "role        " ]
                , span [ class "value" ] [ text "Cybersecurity & DevOps Intern @ Altus" ]
                ]
            , div [ class "line" ]
                [ span [ class "key" ] [ text "education   " ]
                , span [ class "value" ] [ text "Engenharia da Computação" ]
                ]
            , div [ class "line" ]
                [ span [ class "key" ] [ text "languages   " ]
                , span [ class "value" ] [ text "Português (nativo) | English (fluent)" ]
                ]
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , div [ class "bio-block" ]
            [ p [ class "comment" ] [ text "# whoami" ]
            , p [ class "bio-text" ]
                [ text "Estudante de Engenharia da Computação com base multidisciplinar — da Mecânica Industrial ao firmware. Apaixonado por sistemas embarcados, desenvolvimento de baixo nível e a integração direta entre hardware e software." ]
            , p [ class "bio-text" ]
                [ text "Hoje atuando em P&D na Altus, com foco em cibersegurança e infraestrutura. Desenvolvedor versátil, \"mão na massa\", que gosta de entender como as coisas funcionam por dentro." ]
            ]
        ]


-- EXPERIENCE SECTION

viewExperience : Html Msg
viewExperience =
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text "# histórico de experiências profissionais" ]
        , viewExpItem
            { company = "Altus"
            , role = "Estagiário de Cibersegurança — P&D"
            , period = "02/2026 → presente"
            , tags = [ "Cybersecurity", "P&D", "DevOps" ]
            , desc = "Atuação no setor de Pesquisa e Desenvolvimento com foco em cibersegurança. Análise de vulnerabilidades, hardening de sistemas e suporte à infraestrutura do ambiente de desenvolvimento."
            , current = True
            }
        , viewExpItem
            { company = "Prefeitura de São Leopoldo"
            , role = "Estagiário de TI — Redes & Suporte Externo"
            , period = "12/2024 → 01/2026"
            , tags = [ "Redes", "Infraestrutura", "Suporte" ]
            , desc = "Atuação nos setores de redes/infraestrutura e suporte externo. Diagnóstico e solução de problemas em equipamentos e sistemas, manutenção de rede e atendimento técnico."
            , current = False
            }
        , viewExpItem
            { company = "Luedtke Comunicação Técnica"
            , role = "Estagiário — Analista de Catálogo"
            , period = "06/2023 → 12/2023"
            , tags = [ "Documentação", "Técnico", "Office" ]
            , desc = "Organização, revisão e controle de documentos técnicos: normas, especificações e certificados. Colaboração com equipes multidisciplinares para garantia de qualidade documental."
            , current = False
            }
        ]


type alias ExpItem =
    { company : String
    , role : String
    , period : String
    , tags : List String
    , desc : String
    , current : Bool
    }


viewExpItem : ExpItem -> Html Msg
viewExpItem item =
    div [ class "exp-item" ]
        [ div [ class "exp-header" ]
            [ span [ class "exp-company" ] [ text ("[ " ++ item.company ++ " ]") ]
            , span [ class "exp-period" ] [ text item.period ]
            , if item.current then span [ class "exp-badge" ] [ text "● ATIVO" ] else text ""
            ]
        , div [ class "exp-role" ]
            [ span [ class "prompt-dollar" ] [ text "$ " ]
            , text item.role
            ]
        , div [ class "exp-tags" ]
            (List.map (\tag -> span [ class "tag" ] [ text tag ]) item.tags)
        , p [ class "exp-desc" ] [ text item.desc ]
        ]


-- SKILLS SECTION

viewSkills : Html Msg
viewSkills =
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text "# stack e competências" ]
        , div [ class "skills-grid" ]
            [ viewSkillGroup "Linguagens de Programação"
                [ ( "Go", 80 )
                , ( "Python", 75 )
                , ( "C", 70 )
                , ( "Java", 65 )
                ]
            , viewSkillGroup "Ferramentas & DevOps"
                [ ( "Git", 85 )
                , ( "Docker", 75 )
                , ( "Linux", 80 )
                , ( "Power BI", 60 )
                ]
            , viewSkillGroup "Engenharia & Design"
                [ ( "SolidWorks", 65 )
                , ( "Autodesk", 60 )
                , ( "Pacote Office", 80 )
                ]
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , p [ class "comment" ] [ text "# competências transversais" ]
        , div [ class "soft-skills" ]
            [ viewSoftSkill "⟩" "Diagnóstico e solução de problemas técnicos complexos"
            , viewSoftSkill "⟩" "Documentação e controle de documentos técnicos"
            , viewSoftSkill "⟩" "Comunicação eficaz em equipes multidisciplinares"
            , viewSoftSkill "⟩" "Integração hardware/software — sistemas embarcados"
            , viewSoftSkill "⟩" "Inglês fluente para ambientes técnicos"
            ]
        ]


viewSkillGroup : String -> List ( String, Int ) -> Html Msg
viewSkillGroup title skills =
    div [ class "skill-group" ]
        [ p [ class "skill-group-title" ] [ text ("// " ++ title) ]
        , div []
            (List.map viewSkillBar skills)
        ]


viewSkillBar : ( String, Int ) -> Html Msg
viewSkillBar ( name, level ) =
    let
        filled = level // 10
        empty = 10 - filled
        bar = String.repeat filled "█" ++ String.repeat empty "░"
    in
    div [ class "skill-bar" ]
        [ span [ class "skill-name" ] [ text name ]
        , span [ class "skill-track" ] [ text ("[" ++ bar ++ "]") ]
        , span [ class "skill-pct" ] [ text (String.fromInt level ++ "%") ]
        ]


viewSoftSkill : String -> String -> Html Msg
viewSoftSkill icon label =
    div [ class "soft-skill" ]
        [ span [ class "soft-icon" ] [ text icon ]
        , text label
        ]


-- CONTACT SECTION

viewContact : Html Msg
viewContact =
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text "# canais de contato" ]
        , div [ class "contact-list" ]
            [ viewContactItem "email     " "pedro.klein.sl@gmail.com" "mailto:pedro.klein.sl@gmail.com"
            , viewContactItem "github    " "github.com/pedrohenrikle" "https://github.com/pedrohenrikle"
            , viewContactItem "linkedin  " "linkedin.com/in/pedro-klein" "https://www.linkedin.com/in/pedro-klein/"
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , div [ class "contact-msg" ]
            [ p [ class "comment" ] [ text "# mensagem" ]
            , p [ class "bio-text" ]
                [ text "Aberto a oportunidades, colaborações e conversas técnicas. Se quiser trocar ideia sobre cibersegurança, sistemas embarcados ou engenharia, é só chamar." ]
            , div [ class "prompt-line" ]
                [ span [ class "prompt-user" ] [ text "pedro@klein" ]
                , span [ class "prompt-sep" ] [ text ":" ]
                , span [ class "prompt-path" ] [ text "~/contact" ]
                , span [ class "prompt-dollar" ] [ text " $ " ]
                , span [ class "typing" ] [ text "echo \"Vamos construir algo juntos?\"" ]
                ]
            , p [ class "output-text" ] [ text "Vamos construir algo juntos?" ]
            ]
        ]


viewContactItem : String -> String -> String -> Html Msg
viewContactItem label display url =
    div [ class "contact-item" ]
        [ span [ class "key" ] [ text label ]
        , a [ href url, class "contact-link", target "_blank" ] [ text display ]
        ]


-- FOOTER

viewFooter : Html Msg
viewFooter =
    footer [ class "terminal-footer" ]
        [ span [] [ text "pedro@klein:~$ " ]
        , span [ class "footer-text" ] [ text "built with Elm — 2026" ]
        , span [ class "blink-cursor" ] [ text "▮" ]
        ]
