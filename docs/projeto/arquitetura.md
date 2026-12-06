# Arquitetura do InputLab 2.0

> Projeto do sistema · Iteração 1 · Critério 3 da avaliação. Os blocos marcados como **NOVO 2.0** ainda não existem no código; o resto descreve o que está na `main`.

> **Atualização de 05/12/2026:** o Firestore foi adiado para a Iteração 3 (ADR-003, A10/M03). Este documento descreve o projeto-alvo; os elementos do Firestore não serão implementados no Ciclo 2.

## Visão geral

O InputLab é um **site estático** (HTML, CSS e JavaScript sem build) hospedado no GitHub Pages. Toda a lógica roda no navegador. Os únicos serviços externos são o Firebase (login e, na 2.0, presets) e o Formspree (contato, 2.0). O OBS não conversa com um servidor: ele abre `overlay.html` com a configuração inteira no parâmetro `?c=` da URL.

```mermaid
flowchart LR
  subgraph JOG["Jogador"]
    PAD["Controle ou teclado"]
    OBS["OBS: fonte de navegador"]
  end

  subgraph NAV["Navegador: site estático servido pelo GitHub Pages"]
    subgraph APR["Apresentação"]
      PAG["Páginas HTML: index, lab, glossário, login, contato, overlay"]
      MAIN["main.js: tema e acessibilidade"]
      LAB["lab.js e home.js: interface"]
      OVL["overlay.js"]
    end
    subgraph DOM["Domínio"]
      PADJS["pad.js: configuração, leitura do controle e desenho SVG"]
      NOT["notation.js: numpad, SOCD e golpes especiais"]
    end
    subgraph SRV["Acesso a serviços"]
      AUTH["auth.js: fachada window.InputLabAuth"]
      FBA["firebase-auth.js"]
      FBP["firebase-presets.js: NOVO 2.0"]
      FRM["forms.js"]
    end
  end

  FA[("Firebase Authentication")]
  FS[("Cloud Firestore: NOVO 2.0")]
  FMS["Formspree: NOVO 2.0"]

  REPO["Repositório GitHub: branch main"]
  GHP["GitHub Pages"]
  CI["GitHub Actions: node --test"]

  PAD -->|"Gamepad API e teclado"| PADJS
  LAB --> PADJS
  LAB --> NOT
  LAB --> AUTH
  OVL --> PADJS
  PADJS --> NOT
  MAIN --> AUTH
  FRM --> AUTH
  AUTH --> FBA
  AUTH --> FBP
  FBA -->|"HTTPS"| FA
  FBP -->|"HTTPS e regras de segurança"| FS
  FRM -->|"HTTPS"| FMS
  OBS -->|"overlay.html?c=configuração"| OVL
  REPO -->|"push na main"| GHP
  REPO -->|"push e pull request"| CI
  GHP -->|"serve os arquivos"| NAV
```

## Camadas e responsabilidades

| Camada | Arquivos | Responsabilidade | Depende de |
|---|---|---|---|
| Apresentação | `*.html`, `css/style.css`, `js/main.js`, `js/home.js`, `js/lab.js`, `js/overlay.js`, `js/gallery.js`, `js/glossario.js` | Telas, tema claro/escuro, acessibilidade, formulários | Domínio e fachada de serviços |
| Domínio | `js/pad.js`, `js/pad-assets.js`, `js/notation.js` | Modelo do controle, leitura do controle e do teclado, desenho SVG, conversão para numpad e detecção de golpes | Só a Gamepad API; `notation.js` não depende de nada (por isso é testável em Node) |
| Acesso a serviços | `js/auth.js`, `js/firebase-auth.js`, `js/firebase-presets.js` (2.0), `js/forms.js` | Login, presets por conta e envio do contato | Firebase, Formspree |
| Hospedagem e qualidade | GitHub Pages, GitHub Actions | Publicar a `main` e rodar a suíte a cada push e PR | Repositório |

## Decisões que sustentam a arquitetura

| Decisão | Justificativa | Onde está registrada |
|---|---|---|
| Site estático, sem servidor próprio | Custo zero, publicação a cada `git push` e menos superfície de ataque | README, seções 4 e 7 |
| `notation.js` sem dependência do navegador | Permite testar a lógica com `node --test` | `tests/notation.test.js`; Ficha 2 |
| Fachada `window.InputLabAuth` entre o site e o Firebase | O resto do código não conhece o Firebase; trocar a implementação não mexe nas telas | Comentário de `js/auth.js` |
| Presets por conta no Cloud Firestore | Preset acompanha a conta em qualquer navegador | ADR-001 (`docs/fichas/ficha-06-adr-001-presets-no-firestore.md`) |
| Overlay com a configuração dentro da URL | O OBS não precisa de servidor nem de login | `js/lab.js` (`encodeConfig`), `js/overlay.js` |
| Ponte nativa por WebSocket fica fora da 2.0 | Mudaria a arquitetura (site mais programa instalado) | `docs/adr/ADR-002-adiar-ponte-websocket.md` |

## Atributos de qualidade

| Atributo | Como a arquitetura responde | Como se verifica |
|---|---|---|
| Segurança | Dados do usuário só no Firestore, protegidos por regras por `uid`; nenhum segredo no repositório | Teste de acesso negado (Iteração 2) |
| Manutenibilidade | Camadas separadas; fachada de serviços; dependências fixas em `vendor/` | Suíte no pipeline |
| Acessibilidade | Contraste calculado pelo WCAG; painel de acessibilidade | README, Passo 4 |
| Disponibilidade | Depende do GitHub Pages e do Firebase; o Lab continua funcionando sem login | Checklist de fumaça (Ficha 8) |

## Limitação conhecida

Os navegadores só entregam o controle à página em foco, e o OBS segue a mesma regra. Com o jogo em foco, o overlay pode parar de atualizar. Está registrado no README (seção 8) e no ADR-002.
