# ADR-003 — Adiar para a Iteração 3 os presets no Firestore, as regras de segurança e a migração

> Projeto: **InputLab 2.0** · Ciclo 2 · Data: 05/12/2026 · Decidido por: Lucas Maubrigades Marotti (GP)

**Status:** ☐ proposta  ☒ aceita  ☐ substituída

## Contexto

A Ficha 7 colocava como obrigatórios (M) os presets por conta no Cloud Firestore (item 2) e as regras de segurança (item 3). O ADR-001 escolheu o Firestore e continua válido.

Em 05/12/2026 o plano não fecha: o A04 posicionava os presets em 12/12 e as regras em 13/12 (depois da linha de corte de 12/12 às 18h do A07/R3), com a prova de BD-2 em 08/12 e a de Álgebra Linear em 11/12. O A05 estima cerca de 2,4 dias de esforço para presets e regras, sem contar a migração nem o bundle do Firebase, que ainda não inclui o Firestore (R4). Todo o trabalho caía nos dias mais apertados.

## Decisão

Presets na nuvem, regras de segurança e migração do `localStorage` saem do Ciclo 2 e viram trabalho da Iteração 3 (issues US-02 a US-05, prioridade W). Na `v2.0` os presets continuam no `localStorage`, separados por conta.

## Alternativas analisadas

1. **Manter com a linha de corte de 12/12 às 18h.** Descartada: o próprio plano punha as regras depois do corte, e qualquer atraso empurraria a entrega para o fim de semana da defesa.
2. **Entregar os presets na nuvem sem regras testadas.** Descartada: com regras mal escritas, presets de outros usuários ficam visíveis (R1). Entregar isso é pior do que não entregar.
3. **Adiar (escolhida).** Reduz o risco de dados de usuário e libera o tempo das provas.

## Justificativa

Sommerville (2018, cap. 22) trata a escolha de estratégia de risco; aqui a estratégia é evitar o risco R1 retirando o escopo que o gera. O cap. 23 (planejamento) pede contingência de 30% a 50%, e o plano não tinha folga entre os presets e a defesa.

## Consequências

- A `v2.0` entrega CI com proteção de branch, formulário de contato real (Formspree), documentação e README alinhado ao código. A evolução funcional é pequena, e a defesa precisa assumir isso.
- Os riscos R1, R2 e R4 do A07 ficam adiados para a Iteração 3.
- O projeto-alvo (`docs/projeto/modelo-de-dados-firestore.md`, ADR-001) permanece como documentação.
- Mudança registrada no A10 (M03). Pelo A08, o professor deve ser avisado por e-mail: **pendente**.

## Como a decisão será verificada

A10/M03 e a Ficha 7 (itens 2 e 3 em W) refletem a mudança, e as issues US-02 a US-05 existem com a etiqueta `wont`. Quando a Iteração 3 começar, reavaliar com o ADR-001.

---
*Referência: SOMMERVILLE (2018), cap. 22 — Gerenciamento de riscos; cap. 23 — Planejamento de projeto.*
