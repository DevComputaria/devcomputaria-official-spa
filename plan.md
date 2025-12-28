Para transformar essa SPA da **DevComputaria** em um projeto profissional utilizando **Elm**, vamos estruturar um plano de execução para o Copilot (ou qualquer IA de código) focado em portabilidade, performance e automação total via GitHub Actions.

---

## 1. Estrutura de Pastas (Production Ready)

O Copilot deve seguir esta árvore para garantir que o Elm e o JavaScript do Canvas coexistam sem conflitos:

```text
.
├── .github/workflows/   # Automação de Build/Deploy
│   └── deploy.yml
├── assets/              # Arquivos estáticos
│   ├── js/
│   │   └── stars.js     # Motor do Canvas (Vanilla JS)
│   └── css/
│       └── main.css     # Tailwind Entry Point
├── src/                 # Código-fonte Elm
│   ├── Main.elm         # App Entry Point
│   ├── Ports.elm        # Comunicação Elm <-> JS
│   ├── Components/      # UI Reutilizável (Cards, Nav)
│   └── Sections/        # Hero, Articles, Videos
├── elm.json             # Configuração Elm
├── index.html           # Template Principal
├── package.json         # Scripts de Build (Vite/PostCSS)
└── tailwind.config.js   # Customização do Design P&B

```

---

## 2. Estratégia de Build (Vite.js)

Embora o Elm tenha seu próprio compilador, utilizaremos o **Vite** como *bundler* por ser extremamente rápido e gerar arquivos estáticos otimizados.

**Configuração do `package.json` para o Copilot:**

```json
{
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "devDependencies": {
    "vite": "^5.0.0",
    "vite-plugin-elm": "^3.0.0",
    "tailwindcss": "^3.0.0",
    "autoprefixer": "^10.0.0",
    "postcss": "^8.0.0"
  }
}

```

---

## 3. Integração Elm <-> JS (O Pulo do Gato)

O Copilot precisará configurar os **Ports** para que o efeito de estrelas não "mate" a performance do Elm.

**Em `src/Ports.elm`:**

```elm
port module Ports exposing (sendMouse)
port sendMouse : { x : Float, y : Float } -> Cmd msg

```

**Em `assets/js/stars.js`:**
O script deve exportar uma função `initStars(canvasId)` que escuta as coordenadas enviadas pelo Elm.

---

## 4. GitHub Actions (Estratégia de CI/CD)

Configuraremos o deploy automático para o **GitHub Pages**. Toda vez que você der um `push` na `main`, o site é rebuildado e publicado.

**Caminho: `.github/workflows/deploy.yml**`

```yaml
name: Deploy DevComputaria SPA
on:
  push:
    branches: [main]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: 20

      - name: Install Elm
        run: |
          curl -L -o elm.gz https://github.com/elm/compiler/releases/download/0.19.1/binary-for-linux-64.gz
          gunzip elm.gz
          chmod +x elm
          sudo mv elm /usr/local/bin/

      - name: Install Dependencies
        run: npm install

      - name: Build Project
        run: npm run build # Vite compila Elm + Tailwind + JS

      - name: Deploy to GitHub Pages
        uses: JamesIves/github-pages-deploy-action@v4
        with:
          folder: dist # Pasta gerada pelo Vite
          branch: gh-pages

```

---

## 5. Plano de Execução para o Copilot (Prompts Step-by-Step)

Você pode passar estas instruções em ordem para o Copilot:

1. **Fase 1 (Setup):** "Crie um projeto Elm 0.19.1 integrado com Vite e Tailwind CSS. Configure o `elm.json` e o `tailwind.config.js` para um tema focado em preto e branco."
2. **Fase 2 (View):** "Desenvolva o layout em Elm separando em módulos: `Sections.Hero`, `Sections.Articles` (com os 4 links do Medium fornecidos) e `Sections.Videos` (com os 4 embeds do YouTube)."
3. **Fase 3 (Efeitos):** "Implemente um Port chamado `sendMouse`. No JavaScript lateral, crie um efeito de canvas com 1500 partículas que brilham e seguem as coordenadas desse Port."
4. **Fase 4 (Deploy):** "Gere o arquivo de Workflow do GitHub Actions para buildar o projeto Vite e fazer deploy no GitHub Pages."

**O que você gostaria que eu detalhasse primeiro: a lógica matemática das estrelas no JS ou a estrutura de tipos (Types) do Elm para os artigos e vídeos?**