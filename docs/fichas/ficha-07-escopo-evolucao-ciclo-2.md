# Ficha 7 — Escopo da evolução no Ciclo 2

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab 2.0** · Ciclo 2 · Data: 30/11/2026 · Revisada em 05/12/2026 (itens 2 e 3 adiados: A10/M03, ADR-003)

*Um incremento pequeno, testável e sustentável vale mais do que uma promessa ampla.*

**Prioridade (MoSCoW):** M = obrigatório · S = importante · C = desejável · W = fora desta entrega

| # | Mudança ou evolução | Prioridade | Critério de aceitação | Teste ou evidência |
|---|---|:---:|---|---|
| 1 | Integração contínua: a suíte existente roda no GitHub Actions a cada push e PR | **M** | Pipeline verde na `main`; um PR com teste quebrado é barrado | Workflow em `.github/workflows/`; histórico de execuções no Actions |
| 2 | Presets salvos por conta no Cloud Firestore | **W** (era M) | — (adiado para a Iteração 3 em 05/12/2026). Critério original: preset criado no navegador A aparece no B com a mesma conta | ADR-003; A10/M03 |
| 3 | Regras de segurança do Firestore | **W** (era M) | — (adiado junto com o item 2). Critério original: usuário só lê e grava os próprios presets; acesso a preset de outro usuário é negado | ADR-003; A10/M03 |
| 4 | Formulário de contato com envio real (Formspree) | **M** (era S) | Mensagem enviada pelo site chega ao e-mail cadastrado | Print da mensagem recebida; issue fechada |
| 5 | Ponte nativa por WebSocket para o overlay do OBS | **W** | — (fora desta entrega) | ADR justificando o adiamento |

## Recorte da Iteração 1

Planejamento e projeto da evolução: TAP, EAP, cronograma, riscos, backlog com MoSCoW, BPMN, arquitetura, UML e modelo de dados do Firestore. No código, só o item 1 (integração contínua), para que todo o desenvolvimento seguinte já passe pelo pipeline.

## Funcionalidades explicitamente fora do escopo

Ponte nativa por WebSocket para o overlay (item 5), presets, regras de segurança e migração no Firestore (itens 2 e 3, adiados para a Iteração 3), suporte a novos tipos de controle, versão mobile e mudanças na identidade visual.

## Risco técnico principal

Com o Firestore adiado, o incremento funcional da 2.0 é pequeno: integração contínua e formulário de contato. O risco passa a ser entregar pouca evolução; a mitigação é entregar essas duas com evidência (Actions, mensagem recebida) e documentar o projeto-alvo do Firestore para a Iteração 3. Os riscos R1 (regras mal escritas) e R2 (perda de presets na migração) ficam adiados com ele.

## Definição de pronto da evolução

Um item só está pronto quando:
- foi desenvolvido numa branch e integrado à `main` por PR;
- a suíte existente e os testes novos passam no GitHub Actions;
- o critério de aceitação desta ficha foi verificado e registrado;
- README e ADRs foram atualizados quando necessário;
- a versão está publicada no GitHub Pages.

---
*Referência: SOMMERVILLE, I. Engenharia de software. 10. ed. Pearson, 2018. Cap. 4 (gestão e priorização de requisitos) e cap. 9 (evolução de software).*
