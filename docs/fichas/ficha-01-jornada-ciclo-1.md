# Ficha 1 — A jornada completa do Ciclo 1

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 1 (versão inicial em 16/11/2026; tag `v1.1`, que marca o commit de 26/11/2026) · Data: 04/12/2026

*Do problema de engenharia ao sistema testado: reconstrução do percurso com evidências localizáveis.*

| Unidade | Conceito-chave | Evidência no projeto | Ponto a reforçar |
|---|---|---|---|
| **U1 · Visão geral** | Atributos de qualidade e a decisão de escopo guiada por um limite técnico (Sommerville, cap. 1) | README, Passo 1: a pesquisa indicou que o navegador tende a entregar o controle só à página em foco (relatado no Windows com OBS 31 ou superior; não reproduzido nos meus testes no CachyOS, ver ADR-002), e o escopo virou "visualizador e treinador de inputs", com o overlay como recurso secundário. README, Passo 4: acessibilidade e contraste calculado pelo WCAG. | Declarar por escrito os atributos que o InputLab promete (acessibilidade e resposta em tempo real) e como cada um é verificado. |
| **U2 · Modelos de processo** | Desenvolvimento incremental (Sommerville, cap. 2 e 3) | `COMMITS.md` (roteiro de blocos de commit) e histórico a partir de `6847736` (16/11): estrutura, tema, páginas, lógica de notação, Lab e overlay, nesta ordem. | Nenhum método foi nomeado no Ciclo 1 (Ficha 2, nota 1). Nomear o incremental com Kanban e justificar. |
| **U3 · Requisitos** | Requisito funcional, critério de aceitação e priorização (Sommerville, cap. 4) | README, seção 1 (o que o site faz) e Ficha 7 (backlog do Ciclo 2 com MoSCoW e critério de aceitação). | No Ciclo 1 os requisitos eram uma lista sem número nem critério. Numerar como issues e ligar a testes (Ficha 3). |
| **U4 · Projeto do sistema** | Separação de responsabilidades e arquitetura (Sommerville, cap. 5 e 6) | README, seção 3 (estrutura de pastas) e `js/auth.js`, que isola o login numa fachada. `js/notation.js` é lógica pura, testável sem navegador. Diagramas em `docs/projeto/`. | Os diagramas só passaram a existir na Iteração 1 do Ciclo 2. Mantê-los coerentes com o código. |
| **U5 · Implementação** | Gerência de configuração e reuso (Sommerville, cap. 7) | Tags `v1.0` e `v1.1`; dependências com versão fixa em `vendor/` (Bootstrap, Firebase JS SDK, fontes); histórico de commits de 16/11 a 26/11. | Commits concentrados em 24 a 26/11 e sem branches até 30/11. A partir do PR #1, uma branch e um PR por mudança. |
| **U6 · Teste do sistema** | Teste unitário e de usuário (Sommerville, cap. 8) | `tests/notation.test.js` (10 testes, todos passando em 04/12/2026 com `node --test`). Testes manuais com DualShock 4, 8BitDo e teclado, que levaram às correções de 24/11 (`e971a71`, `cf2ab87`) e 30/11 (`aba67ae`). | O pipeline foi criado na Iteração 1 (PR #10, verde no Actions; um PR com teste quebrado foi barrado, PR #11). A menção a testes de interface com Playwright foi retirada do README (sem scripts nem evidência). A auditoria axe-core foi refeita em 05/12/2026 e está versionada em `docs/qualidade/` (0 violações após corrigir uma lista em `index.html`). A tabela de controles físicos do README ainda tem células "[preencher]". |

**Principal evolução técnica da equipe no Ciclo 1:**
Tratar as diferenças entre controles da Gamepad API (mapeamento padrão, "cru" e evdev), guardando os botões remapeados pelo nome físico para que o mesmo remapeamento funcione no Lab e no OBS (README, Passo 8; commits `cf2ab87` e `aba67ae`).

**Evidência mais forte que a equipe consegue demonstrar hoje:**
A lógica de notação isolada em `js/notation.js`, com 10 testes automatizados passando, e o site publicado no GitHub Pages com as tags `v1.0` e `v1.1`.

**Maior lacuna a ser tratada no Ciclo 2:**
No Ciclo 1 nada rodava os testes automaticamente (o deploy publicava direto), e os requisitos não estão ligados aos testes. A primeira parte foi tratada na Iteração 1 com o workflow `.github/workflows/testes.yml` (PR #10, execução verde, e o PR #11 com teste quebrado barrado). A segunda continua aberta e é tratada na matriz da Ficha 3.

---
*Referência: SOMMERVILLE, I. Engenharia de software. 10. ed. Pearson, 2018. Cap. 1 a 8; PRESSMAN, R.; MAXIM, B. (2021), partes de processo, modelagem e qualidade.*
