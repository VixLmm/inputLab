# Ficha 8 — Prontidão para release

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab 2.0** · Ciclo 2 · Data: 04/12/2026

*Como o sistema será publicado, observado e recuperado. Onde a informação ainda não existe, está registrado quem a define e até quando.*

| Elemento | Definição atual | Responsável | Evidência ou local |
|---|---|---|---|
| Ambiente de publicação | GitHub Pages, publicado a partir da branch `main` (README, seção 7), em https://vixlmm.github.io/inputLab/ | Lucas Maubrigades Marotti | Configuração do Pages no repositório |
| Versão e tag da release | `v2.0` na `main` depois da suíte verde no pipeline; já existem `v1.0` e `v1.1` | Lucas Maubrigades Marotti | Tag e nota de versão em GitHub Releases (até 14/12) |
| Configurações e segredos | `js/firebase-config.js`: valores públicos por desenho; na `v2.0` não há Firestore, então não há regras de dados a versionar (adiadas para a Iteração 3, ADR-003). O endereço do formulário do Formspree também é público. Nenhum segredo no repositório | Lucas Maubrigades Marotti | README, seção 5; busca por chaves e senhas antes da `v2.0` |
| Banco e dados iniciais | Sem banco na `v2.0`: os presets continuam no `localStorage` do navegador, separados por conta (`inputlab:presets:<uid>`). O Cloud Firestore foi adiado (ADR-003) | Lucas Maubrigades Marotti | `docs/projeto/modelo-de-dados-firestore.md` (projeto-alvo da Iteração 3) |
| Pipeline de implantação | O Pages publica a `main` a cada push. O workflow `.github/workflows/testes.yml` roda `node --test`, mas o Pages não espera por ele. Mitigação ativa desde 04/12/2026: a `main` exige PR e o check `node-test` verde, inclusive para o dono (`enforce_admins`), sem aprovações obrigatórias | Lucas Maubrigades Marotti | Execuções do workflow no Actions (PR #10, execução 47386454822; PR #11 vermelho, execução 47387190781); regra da branch `main` em Settings → Branches |
| Log e verificação de saúde | Site estático, sem servidor. Verificação por checklist de fumaça: abrir o site, entrar, salvar e carregar um preset, gerar o link do overlay e enviar uma mensagem de contato. Falhas aparecem no console do navegador e no painel do Firebase | Lucas Maubrigades Marotti | Checklist registrado nas notas da versão (14/12) |
| Rollback e recuperação | Reverter o PR na `main` (o Pages republica em 1 ou 2 minutos) ou voltar à tag `v1.1` | Lucas Maubrigades Marotti | Histórico do Git e tags |
| Riscos conhecidos | Prazo apertado (R3), que levou ao adiamento do Firestore (ADR-003); R1, R2 e R4 ficam para a Iteração 3. Os testes só cobrem `js/notation.js`. Detalhes no A07 | Lucas Maubrigades Marotti | `docs/gestao/Kit_GP_InputLab.xlsx`, aba A07 |

**Roteiro mínimo para publicar o sistema:**
1. Integrar à `main` por PR, com o pipeline verde.
2. Conferir o checklist de fumaça no site publicado (Pages).
3. Criar a tag `v2.0` e as notas de versão (o que mudou, riscos conhecidos e como voltar atrás).
4. Atualizar o README e registrar o resultado no A09 e no A11.

**Critério para declarar a release disponível:**
O site da `main` publicado, a tag `v2.0` criada, o pipeline verde, o checklist de fumaça sem falhas e a limitação do overlay (foco da janela) documentada no README.

---
*Referência: SOMMERVILLE (2018), cap. 25 — Gerenciamento de configuração; cap. 9 — Evolução de software.*
