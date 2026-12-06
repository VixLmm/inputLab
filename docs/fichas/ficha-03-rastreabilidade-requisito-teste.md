# Ficha 3 — Matriz de rastreabilidade requisito-teste

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 2 · Data: 04/12/2026

*Todo teste protege um requisito; todo requisito crítico tem um teste.*

Os IDs `RF-xx` são novos (o Ciclo 1 não numerava requisitos). Cada um corresponde a um comportamento que já existe no código. O resultado foi obtido rodando `node --test` (Node 22) em 04/12/2026: **10 de 10 testes passando**. A suíte também roda no CI a cada push e PR (`.github/workflows/testes.yml`, job `node-test`): verde no PR #10 (execução 47386454822) e vermelha, de propósito, no PR #11 (execução 47387190781), que ficou bloqueado.

## Requisitos com teste automatizado

| ID | História ou regra | Código relacionado | Teste automatizado | Resultado / evidência |
|---|---|---|---|---|
| RF-01 | Como jogador, quero ver a direção do controle em notação numpad (5 neutro, 6 frente, 2 baixo…) para ler o input como na comunidade | `js/notation.js` · `toNumpad` | `direções básicas viram números do numpad (lado P1)` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-02 | O lado P2 espelha esquerda e direita | `js/notation.js` · `toNumpad(d, p2Side)` | `lado P2 espelha esquerda e direita` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-03 | Esquerda+direita resulta em neutro e cima+baixo resulta em cima (limpeza SOCD) | `js/notation.js` · `toNumpad` | `limpeza SOCD: esquerda+direita = neutro, cima+baixo = cima` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-04 | O analógico só vira direção fora da zona morta | `js/notation.js` · `axesToDirections` | `zona morta do analógico` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-05 | O site detecta o movimento 236 (meia-lua para frente) | `js/notation.js` · `detectMotion` | `detecta 236 (QCF)` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-06 | Quando 623 e 236 aparecem juntos, vale o 623 (o mais específico) | `js/notation.js` · `detectMotion` | `prioriza 623 (DP) sobre 236 quando os dois aparecem` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-07 | Quando 41236 e 236 aparecem juntos, vale o 41236 | `js/notation.js` · `detectMotion` | `prioriza meia-lua 41236 sobre 236` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-08 | Movimentos fora da janela de tempo não contam | `js/notation.js` · `detectMotion` | `ignora movimento fora da janela de tempo` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-09 | Segurar baixo não conta como 22; baixo, neutro, baixo conta | `js/notation.js` · `detectMotion` | `segurar baixo não conta como 22` | Verde em 04/12/2026 (local e CI, PR #10) |
| RF-10 | A direção pode ser mostrada em setas ou em números | `js/notation.js` · `formatDir` | `formata em setas` | Verde em 04/12/2026 (local e CI, PR #10) |

## Requisitos críticos ainda sem teste automatizado

| ID | História ou regra | Código relacionado | Situação |
|---|---|---|---|
| RF-11 | Cadastro, login e sessão persistente com Firebase Authentication | `js/auth.js`, `js/firebase-auth.js` | Sem teste. Conferido só à mão. |
| RF-12 | Presets salvos por conta | `js/auth.js` (`getPresets`, `savePreset`, `deletePreset`), `js/lab.js` | Sem teste. Hoje os presets ficam no `localStorage`; o teste de nuvem vem com o Firestore, adiado para a Iteração 3 (ADR-003). |
| RF-13 | Botões remapeados valem em qualquer navegador (guardados por nome físico) | `js/pad.js` | Só testes manuais com DualShock 4, 8BitDo e teclado. |
| RF-14 | O link do overlay leva uma cópia da configuração | `js/lab.js` (`encodeConfig`), `js/overlay.js` | Sem teste. |
| RF-15 | Acessibilidade (contraste, foco, leitor de tela) | `css/style.css`, `js/main.js` | O README cita auditoria com axe-core, mas o teste não está no repositório. |

**Requisito crítico ainda sem teste:**
RF-12 (presets por conta). Continua sem teste. O trecho mais arriscado (Firestore, dados de usuário) foi adiado para a Iteração 3.

**Teste que não aponta requisito identificado:**
Nenhum dos 10 testes está solto: todos protegem RF-01 a RF-10, que só foram numerados agora.

**Correção de rastreabilidade a ser realizada e responsável:**
As issues seguem as histórias de usuário do backlog (US-01 a US-09, `docs/gestao/backlog.md`) e cada uma declara os RF que rastreia, em vez de uma issue por requisito. Escrever os testes de RF-12 (salvar, carregar e acesso negado) na Iteração 3 (US-05). Responsável: Lucas Maubrigades Marotti.

**Requisito → issue (conforme o backlog):**

| Requisito | Issue | Situação |
|---|---|---|
| RF-01 a RF-10 | US-01 (CI) | Concluída em 04/12/2026 |
| RF-12 | US-02, US-03 e US-05 | Adiadas para a Iteração 3 (ADR-003) |
| RF-11, RF-13, RF-14, RF-15 | Nenhuma | Sem issue: decidir se viram issue ou ficam registrados aqui como dívida conhecida |

---
*Referência: SOMMERVILLE (2018), cap. 4 — Engenharia de requisitos; cap. 8 — Teste de software.*
