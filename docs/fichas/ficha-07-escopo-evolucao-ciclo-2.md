# Ficha 7 — Escopo da evolução no Ciclo 2

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab 2.0** · Ciclo 2 · Data: 30/11/2026

*Um incremento pequeno, testável e sustentável vale mais do que uma promessa ampla.*

**Prioridade (MoSCoW):** M = obrigatório · S = importante · C = desejável · W = fora desta entrega

| # | Mudança ou evolução | Prioridade | Critério de aceitação | Teste ou evidência |
|---|---|:---:|---|---|
| 1 | Integração contínua: a suíte existente roda no GitHub Actions a cada push e PR | **M** | Pipeline verde na `main`; um PR com teste quebrado é barrado | Workflow em `.github/workflows/`; histórico de execuções no Actions |
| 2 | Presets salvos por conta no Cloud Firestore | **M** | Preset criado no navegador A aparece no navegador B ao entrar com a mesma conta | Teste automatizado de salvar e carregar; demonstração com dois navegadores |
| 3 | Regras de segurança do Firestore | **M** | Usuário só lê e grava os próprios presets; acesso a preset de outro usuário é negado | Regras versionadas no repositório; teste de acesso negado |
| 4 | Formulário de contato com envio real (Formspree) | **S** | Mensagem enviada pelo site chega ao e-mail cadastrado | Print da mensagem recebida; issue fechada |
| 5 | Ponte nativa por WebSocket para o overlay do OBS | **W** | — (fora desta entrega) | ADR justificando o adiamento |

## Recorte da Iteração 1

Planejamento e projeto da evolução: TAP, EAP, cronograma, riscos, backlog com MoSCoW, BPMN, arquitetura, UML e modelo de dados do Firestore. No código, só o item 1 (integração contínua), para que todo o desenvolvimento seguinte já passe pelo pipeline.

## Funcionalidades explicitamente fora do escopo

Ponte nativa por WebSocket para o overlay (item 5), suporte a novos tipos de controle, versão mobile e mudanças na identidade visual.

## Risco técnico principal

Configurar mal as regras de segurança do Firestore e expor os presets de outros usuários. Um risco secundário é migrar os presets que hoje estão no `localStorage` sem que o usuário perca o que já salvou.

## Definição de pronto da evolução

Um item só está pronto quando:
- foi desenvolvido numa branch e integrado à `main` por PR;
- a suíte existente e os testes novos passam no GitHub Actions;
- o critério de aceitação desta ficha foi verificado e registrado;
- README e ADRs foram atualizados quando necessário;
- a versão está publicada no GitHub Pages.

---
*Referência: SOMMERVILLE, I. Engenharia de software. 10. ed. Pearson, 2018. Cap. 4 (gestão e priorização de requisitos) e cap. 9 (evolução de software).*
