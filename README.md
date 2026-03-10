# Pedro Klein — Personal Page

Página pessoal com tema terminal/retro, construída em **Elm** e pronta para hospedar no **GitHub Pages**.

## Estrutura

```
/
├── index.html        ← versão standalone (sem build necessário)
├── elm.json          ← projeto Elm
└── src/
    └── Main.elm      ← código-fonte Elm
```

---

## Opção 1 — Deploy direto (sem compilar Elm)

O `index.html` já está pronto e funciona sem nenhuma dependência.  
Basta fazer push no seu repositório e ativar o GitHub Pages:

1. Suba os arquivos para um repositório público no GitHub
2. Vá em **Settings → Pages**
3. Em *Source*, selecione `Deploy from a branch` → `main` → `/ (root)`
4. Aguarde alguns minutos — sua página estará em `https://<usuario>.github.io/<repo>/`

---

## Opção 2 — Compilar o Elm (recomendado para manutenção)

### Pré-requisitos

- [Node.js](https://nodejs.org/) instalado
- Instalar o compilador Elm:

```bash
npm install -g elm
```

### Compilar

```bash
elm make src/Main.elm --output=elm.js --optimize
```

Então adicione no seu `index.html`:

```html
<script src="elm.js"></script>
<script>
  var app = Elm.Main.init({ node: document.getElementById('app') });
</script>
```

---

## Personalização

Edite o `index.html` (ou `src/Main.elm`) para atualizar:

- **Nome e dados pessoais** — seção `about`
- **Experiências** — seção `experience`
- **Skills e percentuais** — seção `skills`
- **Links de contato** — seção `contact`

---

## Tecnologias

- [Elm 0.19.1](https://elm-lang.org/)
- JetBrains Mono (Google Fonts)
- CSS puro com variáveis customizadas
- Tema: terminal verde retro 🟩
