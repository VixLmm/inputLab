# Protótipo de interface do InputLab 2.0

> Projeto do sistema · Iteração 1. O InputLab já tem interface funcionando (Ciclo 1). Esta página registra onde estão as telas existentes e prototipa só o que **muda** na 2.0.

## Telas existentes (no repositório)

| Tela | Arquivo | Imagem de referência |
|---|---|---|
| Início, com o controle que responde ao teclado | `index.html` | `img/pad_conectado.png` |
| Lab: visualizador, personalização, presets e overlay | `lab.html` | `img/pad_conectado.png`, `img/tipo_controle.png` |
| Aba OBS do Lab | `lab.html#overlay` | `img/obs.png` |
| Skins do carrossel | `index.html` | `img/skin-arcade.png`, `img/skin-leverless.png`, `img/skin-ps5.png`, `img/skin-xbox.png` |
| Glossário, Login e Contato | `glossario.html`, `login.html`, `contato.html` | Abrir o site publicado: https://vixlmm.github.io/inputLab/ |

## O que muda na 2.0

### 1. Painel "Meus presets" do Lab (presets na nuvem)

Estados do painel, em esboço (as caixas seguem o componente atual de lista de presets):

```
Sem login                        Carregando                       Com presets
┌──────────────────────────┐     ┌──────────────────────────┐     ┌──────────────────────────────┐
│ Meus presets             │     │ Meus presets             │     │ Meus presets                 │
│ Entre na conta para      │     │ Sincronizando com a      │     │ Nome do preset [__________]  │
│ salvar seus presets.     │     │ sua conta...             │     │              [Salvar]        │
│ [Entrar]                 │     │ ( barra de progresso )   │     │ ──────────────────────────── │
└──────────────────────────┘     └──────────────────────────┘     │ Treino SF6        [Abrir][🗑]│
                                                                  │ Arcade Tekken     [Abrir][🗑]│
Erro de rede                     Migração                        └──────────────────────────────┘
┌──────────────────────────┐     ┌──────────────────────────┐
│ Meus presets             │     │ Encontramos 3 presets    │
│ Não foi possível falar   │     │ salvos neste navegador.  │
│ com o servidor.          │     │ Enviar para a sua conta? │
│ [Tentar de novo]         │     │ [Enviar] [Agora não]     │
└──────────────────────────┘     └──────────────────────────┘
```

Critérios de interface:
- Todo estado tem texto visível e anunciado por leitor de tela (usa o `announce` de `js/main.js`).
- Botões com `aria-label` (como o botão de excluir já tem hoje).
- Erros em português claro, sem código técnico.
- Contraste conferido pelo WCAG, como no restante do site.

### 2. Formulário de contato com envio real

```
Contato
Nome    [______________________]
E-mail  [______________________]
Mensagem [_____________________]  0/500
         [Enviar]

Depois de enviar:
┌──────────────────────────────────────────┐
│ ✔ Mensagem enviada. Obrigado, <nome>!    │   (sucesso, role="status")
└──────────────────────────────────────────┘
┌──────────────────────────────────────────┐
│ ✖ Não foi possível enviar. Tente de novo.│   (erro, role="alert")
└──────────────────────────────────────────┘
```

Hoje a mensagem de sucesso é mostrada sem enviar nada (`js/forms.js`: "o envio é simulado"). Na 2.0 ela só aparece depois que o Formspree confirma o envio.

## Coerência com os requisitos

| Mudança | Requisito (Ficha 7) |
|---|---|
| Painel "Meus presets" sincronizado | Item 2: preset criado no navegador A aparece no B |
| Mensagem de erro de permissão | Item 3: acesso negado deve ser tratado com mensagem, sem quebrar o Lab |
| Contato com confirmação real | Item 4: mensagem enviada chega ao e-mail cadastrado |
