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


type Lang
    = En
    | Pt


type alias Model =
    { activeSection : Section
    , menuOpen : Bool
    , lang : Lang
    }


init : () -> ( Model, Cmd Msg )
init _ =
    ( { activeSection = About, menuOpen = False, lang = En }, Cmd.none )


-- UPDATE

type Msg
    = SetSection Section
    | ToggleMenu
    | ToggleLang


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        SetSection section ->
            ( { model | activeSection = section, menuOpen = False }, Cmd.none )

        ToggleMenu ->
            ( { model | menuOpen = not model.menuOpen }, Cmd.none )

        ToggleLang ->
            let
                nextLang =
                    case model.lang of
                        En ->
                            Pt

                        Pt ->
                            En
            in
            ( { model | lang = nextLang }, Cmd.none )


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
            , div [ class "header-actions" ]
                [ button [ class "lang-toggle", onClick ToggleLang ]
                    (case model.lang of
                        En ->
                            [ span [ class "lang-active" ] [ text "EN" ]
                            , text " / PT"
                            ]

                        Pt ->
                            [ text "EN / "
                            , span [ class "lang-active" ] [ text "PT" ]
                            ]
                    )
                , button [ class "menu-toggle", onClick ToggleMenu ]
                    [ text (if model.menuOpen then "✕" else "☰") ]
                ]
            ]
        , nav [ class ("terminal-nav" ++ if model.menuOpen then " open" else "") ]
            [ navItem About model.activeSection "./about"
            , navItem Experience model.activeSection "./experience"
            , navItem Skills model.activeSection "./skills"
            , navItem Contact model.activeSection "./contact"
            ]
        ]


navItem : Section -> Section -> String -> Html Msg
navItem section activeSection _ =
    let
        label =
            case section of
                About ->
                    "about.sh"

                Experience ->
                    "experience.sh"

                Skills ->
                    "skills.sh"

                Contact ->
                    "contact.sh"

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
                [ viewSection model.lang model.activeSection ]
            ]
        ]


sectionPath : Section -> String
sectionPath section =
    case section of
        About ->
            "about"

        Experience ->
            "experience"

        Skills ->
            "skills"

        Contact ->
            "contact"


viewSection : Lang -> Section -> Html Msg
viewSection lang section =
    case section of
        About ->
            viewAbout lang

        Experience ->
            viewExperience lang

        Skills ->
            viewSkills lang

        Contact ->
            viewContact lang


-- HELPERS

t : Lang -> String -> String -> String
t lang en pt =
    case lang of
        En ->
            en

        Pt ->
            pt


-- ABOUT SECTION

viewAbout : Lang -> Html Msg
viewAbout lang =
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
                , span [ class "value" ] [ text "iXp Software Developer @ SAP" ]
                ]
            , div [ class "line" ]
                [ span [ class "key" ] [ text "education   " ]
                , span [ class "value" ]
                    [ text (t lang "Computer Engineering — Unisinos (27.01 LTS)" "Engenharia da Computação — Unisinos (27.01 LTS)") ]
                ]
            , div [ class "line" ]
                [ span [ class "key" ] [ text "languages   " ]
                , span [ class "value" ]
                    [ text (t lang "Portuguese (native) | English (professional) | French (basic)" "Português (nativo) | English (profissional) | Français (básico)") ]
                ]
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , div [ class "bio-block" ]
            [ p [ class "comment" ] [ text "# whoami" ]
            , p [ class "bio-text" ]
                [ text
                    (t lang
                        "Computer Engineering student at Unisinos with a multidisciplinary background — from Industrial Mechanics and OT cybersecurity to cloud-native software engineering. I like to understand how things work from their origin, from basic principles up to the complex systems that power our everyday lives."
                        "Estudante de Engenharia da Computação na Unisinos com base multidisciplinar — da Mecânica Industrial e cibersegurança OT ao desenvolvimento de software cloud-native. Gosto de entender como as coisas funcionam desde a origem, dos fundamentos até os sistemas complexos que sustentam o dia a dia."
                    )
                ]
            , p [ class "bio-text" ]
                [ text
                    (t lang
                        "Currently working as an iXp Software Developer at SAP on the Datasphere Integration Services team, building cloud-native data connectivity services with Go, Java, Kafka, Snowflake, BigQuery, SAP HANA, and modern CI/CD and observability practices."
                        "Atualmente atuando como iXp Software Developer na SAP, no time de Datasphere Integration Services, construindo serviços cloud-native de conectividade de dados com Go, Java, Kafka, Snowflake, BigQuery, SAP HANA e práticas modernas de CI/CD e observabilidade."
                    )
                ]
            ]
        ]


-- EXPERIENCE SECTION

viewExperience : Lang -> Html Msg
viewExperience lang =
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text (t lang "# professional experience history" "# histórico de experiências profissionais") ]
        , viewExpItem lang
            { company = "SAP"
            , role = "iXp Software Developer — Datasphere Integration Services"
            , period = t lang "09/2026 → present" "09/2026 → presente"
            , tags = [ "Go", "Java", "Kafka", "Cloud-Native", "SAP HANA", "CI/CD" ]
            , desc =
                t lang
                    "Building cloud-native data connectivity services on the Datasphere Integration Services team. Working with Go, Java, Kafka, Confluent Cloud, Snowflake, BigQuery, SAP HANA, GitHub Actions, Azure Pipelines, and Grafana."
                    "Desenvolvimento de serviços cloud-native de conectividade de dados no time de Datasphere Integration Services. Atuação com Go, Java, Kafka, Confluent Cloud, Snowflake, BigQuery, SAP HANA, GitHub Actions, Azure Pipelines e Grafana."
            , current = True
            }
        , viewExpItem lang
            { company = t lang "Altus | Industrial Automation" "Altus | Automação Industrial"
            , role = t lang "Data Analyst & Cybersecurity — R&D" "Analista de Dados & Cibersegurança — P&D"
            , period = "03/2026 → 09/2026"
            , tags = [ "Cybersecurity", "OT/ICS", "IEC 62443", "Go", "Python", "rsyslog" ]
            , desc =
                t lang
                    "Conducted penetration testing and security validation on industrial PLCs and UCPs, comparative IEC 62351 analysis across IEDs/RTUs (SEL, Siemens, ABB, Schneider), OT/ICS security checklists and threat modeling for FPSO/offshore environments (IEC 62443), centralized OT log management with rsyslog, and security test automation in Go and Python."
                    "Testes de penetração e validação de segurança em CLPs e UCPs industriais, análise comparativa IEC 62351 em IEDs/RTUs (SEL, Siemens, ABB, Schneider), checklists e threat modeling OT/ICS para ambientes FPSO/offshore (IEC 62443), centralização de logs com rsyslog e automação de testes de segurança em Go e Python."
            , current = False
            }
        , viewExpItem lang
            { company = t lang "São Leopoldo City Hall" "Prefeitura de São Leopoldo"
            , role = t lang "IT Intern — Computer Infrastructure & Networks" "Estagiário de TI — Infraestrutura & Redes"
            , period = "12/2024 → 01/2026"
            , tags =
                case lang of
                    En ->
                        [ "Networking", "VLANs", "Linux", "Infrastructure", "Firewall" ]

                    Pt ->
                        [ "Redes", "VLANs", "Linux", "Infraestrutura", "Firewall" ]
            , desc =
                t lang
                    "Designed and implemented VLANs for network segmentation and security, maintained and configured switches and routers, diagnosed hardware and network issues, and configured DHCP, DNS, and firewall services on routers, switches, and Linux VMs."
                    "Projeto e implementação de VLANs para segmentação e segurança de rede, manutenção e configuração de switches e roteadores, diagnóstico de hardware e rede, e configuração de DHCP, DNS e firewall em roteadores, switches e VMs Linux."
            , current = False
            }
        , viewExpItem lang
            { company = t lang "Luedtke Technical Communication" "Luedtke Comunicação Técnica"
            , role = t lang "Intern — Catalog Analyst" "Estagiário — Analista de Catálogo"
            , period = "06/2023 → 12/2023"
            , tags =
                case lang of
                    En ->
                        [ "Documentation", "Python", "Power BI", "R&D" ]

                    Pt ->
                        [ "Documentação", "Python", "Power BI", "P&D" ]
            , desc =
                t lang
                    "Resolved support requests from CNH Industrial dealers, performed manufacturing and modeling changes in product part catalogs, pioneered R&D initiatives in the catalog sector, and built interactive maintenance solutions using Python and Power BI."
                    "Atendimento a demandas de concessionárias CNH Industrial, alterações de manufatura e modelagem em catálogos técnicos de peças, apoio à frente de P&D no setor e desenvolvimento de soluções interativas de manutenção com Python e Power BI."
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


viewExpItem : Lang -> ExpItem -> Html Msg
viewExpItem lang item =
    div [ class "exp-item" ]
        [ div [ class "exp-header" ]
            [ span [ class "exp-company" ] [ text ("[ " ++ item.company ++ " ]") ]
            , span [ class "exp-period" ] [ text item.period ]
            , if item.current then
                span [ class "exp-badge" ] [ text (t lang "● ACTIVE" "● ATIVO") ]
              else
                text ""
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

viewSkills : Lang -> Html Msg
viewSkills lang =
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text (t lang "# stack & competencies" "# stack e competências") ]
        , div [ class "skills-grid" ]
            [ viewSkillGroup (t lang "Languages" "Linguagens")
                [ ( "Go", 85 )
                , ( "Java", 80 )
                , ( "Python", 75 )
                , ( "C / C++", 70 )
                ]
            , viewSkillGroup (t lang "Data & Cloud" "Dados & Cloud")
                [ ( "Kafka", 75 )
                , ( "Confluent", 70 )
                , ( "Snowflake", 70 )
                , ( "BigQuery", 70 )
                , ( "SAP HANA", 70 )
                ]
            , viewSkillGroup (t lang "DevOps & Observability" "DevOps & Observabilidade")
                [ ( "Git / GHA", 85 )
                , ( "Linux", 85 )
                , ( "Docker", 80 )
                , ( "Azure CI", 75 )
                , ( "Grafana", 70 )
                ]
            , viewSkillGroup (t lang "Infra & Engineering" "Infra & Engenharia")
                [ ( "Cluster Orch", 75 )
                , ( "OT/ICS Sec", 75 )
                , ( t lang "Networking" "Redes/VLAN", 75 )
                ]
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , p [ class "comment" ] [ text (t lang "# core competencies" "# competências transversais") ]
        , div [ class "soft-skills" ]
            [ viewSoftSkill "⟩" (t lang "Cloud-native services & data connectivity" "Serviços cloud-native e conectividade de dados")
            , viewSoftSkill "⟩" (t lang "Cluster orchestration, CI/CD & observability" "Orquestração de clusters, CI/CD e observabilidade")
            , viewSoftSkill "⟩" (t lang "OT/ICS cybersecurity (IEC 62443 / IEC 62351) & networking" "Cibersegurança OT/ICS (IEC 62443 / IEC 62351) e redes")
            , viewSoftSkill "⟩" (t lang "Complex technical troubleshooting & problem solving" "Diagnóstico e solução de problemas técnicos complexos")
            , viewSoftSkill "⟩" (t lang "Native Portuguese, professional English & basic French" "Inglês profissional (e francês básico) em ambientes técnicos")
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
        filled =
            level // 10

        empty =
            10 - filled

        bar =
            String.repeat filled "█" ++ String.repeat empty "░"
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

viewContact : Lang -> Html Msg
viewContact lang =
    let
        echoMsg =
            t lang "Let's build something together?" "Vamos construir algo juntos?"
    in
    div [ class "section-content" ]
        [ p [ class "comment" ] [ text (t lang "# contact channels" "# canais de contato") ]
        , div [ class "contact-list" ]
            [ viewContactItem "email     " "pedro.klein.sl@gmail.com" "mailto:pedro.klein.sl@gmail.com"
            , viewContactItem "github    " "github.com/pedrohenrikle" "https://github.com/pedrohenrikle"
            , viewContactItem "linkedin  " "linkedin.com/in/pedro-klein" "https://www.linkedin.com/in/pedro-klein/"
            ]
        , div [ class "divider" ] [ text "────────────────────────────────────────────────" ]
        , div [ class "contact-msg" ]
            [ p [ class "comment" ] [ text (t lang "# message" "# mensagem") ]
            , p [ class "bio-text" ]
                [ text
                    (t lang
                        "Open to collaborations and technical conversations. If you'd like to talk about software engineering, cloud-native data, DevOps, or cybersecurity, feel free to reach out."
                        "Aberto a colaborações e conversas técnicas. Se quiser trocar ideia sobre engenharia de software, dados cloud-native, DevOps ou cibersegurança, é só chamar."
                    )
                ]
            , div [ class "prompt-line" ]
                [ span [ class "prompt-user" ] [ text "pedro@klein" ]
                , span [ class "prompt-sep" ] [ text ":" ]
                , span [ class "prompt-path" ] [ text "~/contact" ]
                , span [ class "prompt-dollar" ] [ text " $ " ]
                , span [ class "typing" ] [ text ("echo \"" ++ echoMsg ++ "\"") ]
                ]
            , p [ class "output-text" ] [ text echoMsg ]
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
