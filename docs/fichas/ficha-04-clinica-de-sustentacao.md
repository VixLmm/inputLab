# Ficha 4 — Clínica de sustentação

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 2 · Data: 04/12/2026

*Sair de "funciona na minha máquina" para "outra pessoa assume o sistema".*

Diagnóstico do estado em 04/12/2026, sem confundir intenção com resultado.

| Critério | Atende | Parcial | Não atende | Evidência ou lacuna |
|---|:---:|:---:|:---:|---|
| Clonar e executar sem apoio oral | | ✔ | | O README tem "Como executar" (servidor local com Python e teste com Node). Nunca foi conferido em um clone limpo por outra pessoa. |
| Arquitetura e decisões documentadas | | ✔ | | Decisões no README (Passos 1 e 7) e diagramas em `docs/projeto/`. Os ADRs só começam agora (ADR-001 na Ficha 6 e ADR-002 em `docs/adr/`). |
| Suíte automatizada verde | | ✔ | | 10 de 10 testes passando em 04/12/2026, mas só cobrem `js/notation.js`. |
| Pipeline executado a cada push | ✔ | | | O workflow `.github/workflows/testes.yml` (Node 22, `node --test`) está na `main` desde o PR #10 e roda em push e pull request. A `main` exige o check `node-test` e PR (proteção ativada em 04/12/2026). |
| Configuração separada do código | | ✔ | | `js/firebase-config.js` guarda a configuração do Firebase no código. Os valores são públicos por desenho (README, seção 5), então não há segredo, mas também não há arquivo de exemplo de ambiente. |
| Release identificável e rastreável | | ✔ | | Tags `v1.0` e `v1.1`. Faltam notas de versão (GitHub Releases). |
| Log e verificação de saúde | | | ✔ | Site estático, sem servidor: só o console do navegador. Substituto: checklist de fumaça na Ficha 8. |
| Plano de manutenção e handover | | | ✔ | Não existe roteiro de retomada. Está na EAP (item 5.2) para a Iteração 3. |

**Risco de sustentação mais crítico:**
Antes de 04/12/2026, uma mudança podia entrar na `main` e ser publicada pelo GitHub Pages sem passar por nenhum teste. Hoje o PR precisa do check verde, mas os testes existentes só cobrem a notação.

**Menor ação capaz de reduzir esse risco:**
Integrar o workflow `.github/workflows/testes.yml` (Node 22, `node --test`) e exigir que o pipeline esteja verde antes de integrar um PR à `main`. **Feito em 04/12/2026** (PR #10 e proteção de branch). Resta o risco de cobertura: os testes só cobrem `js/notation.js`.

**Como a equipe provará a melhoria:**
Execução verde do workflow no PR #10 (execução 47386454822) e PR #11 com um teste quebrado de propósito, que ficou vermelho e bloqueado (execução 47387190781). O PR #11 foi fechado sem merge.

---
*Referência: SOMMERVILLE (2018), cap. 9 — Evolução de software; cap. 25 — Gerenciamento de configuração.*
