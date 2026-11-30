---
alias:
data:
  - "[[2026-11-30]]"
professor: Felipe Batista
tags:
  - Faculdade
  - Desenvolvimento-de-interfaces
---
# Ficha 2 — Radar de domínio técnico

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 2 · Data: 30/11/2026

**Escala:** 0 = não consigo explicar · 1 = explico com ajuda · 2 = aplico no projeto · 3 = aplico e justifico citando autor e evidência

| Dimensão                       | Nota (0–3) | Evidência ou ação de melhoria                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------ | :--------: | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Método e processo              |     1      | Não foi usado nenhum Método para organização do projeto                                                                                                                                                                                                                                                                                                                                                               |
| Requisitos e rastreabilidade   |            | Existe uma lista de objetivos do projeto (site funcionando, detecção do controle e dos especiais, personalização e link do OBS), transcrita em docs/todo-ciclo1.md, mas sem numeração, critérios de aceite nem ligação com testes. Ação: numerar os requisitos e ligar cada um a código e teste na matriz da Ficha 3                                                                                                  |
| Projeto e arquitetura          |     3      | Projeto possui toda explicação no arquivo readme do repositório do github                                                                                                                                                                                                                                                                                                                                             |
| Implementação e Git            |     2      | Reuso de componentes (Bootstrap, Firebase, Trailpad CC0), dependências com versão fixa em `vendor/` e tags v1.0/v1.1 (gerência de configuração, Sommerville cap. 7). Falta: branches e PRs; commits concentrados nos dias 24 a 26/11. Ação no Ciclo 2: uma branch e um PR por funcionalidade, com mensagens no padrão "tipo: descrição".                                                                              |
| Qualidade e testes             |     2      | 2 — 10 testes unitários da lógica de notação (`tests/notation.test.js`) e testes manuais e de usuário (beta) com DualShock 4, 8BitDo e arcade stick, que revelaram defeitos corrigidos nos commits de 24/11 (analógico direito, troca X/Y). Falta: registro dos testes manuais, defeitos como issues e execução em pipeline (Sommerville, cap. 8). Ação: `docs/testes-ciclo1.md`, issues retroativas e GitHub Actions |
| Ambiente e integração contínua |     1      | Ambiente reproduzível (site estático, dependências locais com versão fixa em `vendor/`, instruções no README), mas sem integração contínua: o deploy automático do GitHub Pages publica sem rodar testes. Ação: workflow no GitHub Actions executando `node --test` a cada push e PR (Sommerville, cap. 25), até 05/12.                                                                                               |

> Exemplo do professor: *Qualidade e testes = 2. "Suíte cobre login e transição de estado; falta justificar a estratégia com Sommerville, cap. 8."*
> Sempre que der, a evidência deve ser **localizável**: um link para um arquivo, commit, PR ou issue do repositório.

## Competência mais consolidada e a prova disso

Projeto e arquitetura. O sistema foi separado em módulos com responsabilidades distintas: `notation.js` (lógica pura), `pad.js` (leitura do controle e desenho em SVG) e `lab.js` (interface). Essa separação permite testar a lógica de forma isolada (10 testes em `tests/notation.test.js`), seguindo o princípio de separação de responsabilidades do Sommerville, cap. 6. As decisões estão documentadas no README, com justificativa: mudança de escopo por causa da limitação de foco da Gamepad API (Passo 1) e o controle representado como modelo de dados (Passo 7).

## Competência prioritária para a próxima iteração

Ambiente e integração contínua. Hoje o deploy no GitHub Pages publica sem rodar testes, então um erro pode chegar ao site sem ser detectado.

## Ação concreta, responsável e prazo

- **Ação:** criar `.github/workflows/testes.yml` no GitHub Actions para rodar `node --test` a cada push e pull request, e documentar no README a versão do Node e como servir o site localmente.
- **Responsável:** Lucas Maubrigades Marotti
- **Prazo:** 05/12/2026

---
*Referência: PRESSMAN, R.; MAXIM, B. (2021). Prática profissional e princípios que orientam o trabalho de engenharia.*
