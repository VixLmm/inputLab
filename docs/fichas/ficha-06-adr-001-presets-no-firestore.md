# Ficha 6 — Registro de decisão de arquitetura (ADR)

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 2 · Data: 04/12/2026

**Título da decisão (ADR-001):**
Guardar os presets de cada conta no Cloud Firestore, em vez de no `localStorage` do navegador.

**Status:** ☐ proposta  ☒ aceita  ☐ substituída

> **Atualização de 05/12/2026:** a decisão de arquitetura continua válida, mas a implementação foi adiada para a Iteração 3 (ADR-003, A10/M03). Na `v2.0` os presets continuam no `localStorage`.

**Contexto e problema:**
Hoje o login é real (Firebase Authentication), mas os presets ficam no navegador, separados pelo `uid` (`js/auth.js`, chave `inputlab:presets:<uid>`). Em outro computador a conta entra, mas os presets não aparecem (README, seção 8). O item 2 da Ficha 7 exige que um preset criado no navegador A apareça no B com a mesma conta.

**Decisão tomada:**
Guardar cada preset como um documento em `users/{uid}/presets/{presetId}` no Cloud Firestore, com regras de segurança que só deixam o dono ler e gravar. A fachada `window.InputLabAuth` continua sendo o único ponto de contato do resto do site: `getPresets`, `savePreset` e `deletePreset` trocam a implementação, mas o `js/lab.js` não conhece o Firestore. O modelo de dados está em `docs/projeto/modelo-de-dados-firestore.md`.

**Alternativas analisadas:**
1. **Manter o `localStorage` e oferecer exportar e importar JSON.** Descartada: o passo é manual e não cumpre o critério dos dois navegadores com a mesma conta.
2. **Firebase Realtime Database.** Descartada: guarda os dados numa única árvore JSON, e as regras por documento e a modelagem por coleção ficam mais claras no Firestore.
3. **Servidor próprio (API e banco).** Descartada: o site é estático no GitHub Pages, e manter um servidor traz custo, segurança e operação que o projeto não precisa.
4. **Cloud Firestore.** Escolhida: já usamos o Firebase para o login, o plano gratuito atende e as regras podem comparar `request.auth.uid` com o `uid` do caminho.

**Justificativa com autor, obra e capítulo:**
Sommerville (2018, cap. 6) trata a arquitetura como um conjunto de decisões de alto impacto sobre segurança, disponibilidade e manutenibilidade; guardar dados de usuário em um serviço externo é uma dessas decisões. O cap. 9 (evolução de software) apoia mudar o sistema isolando o ponto de mudança: a fachada `InputLabAuth` limita o impacto a `js/auth.js` e às chamadas em `js/lab.js`.

**Consequências positivas:**
- Os presets acompanham a conta em qualquer navegador.
- A segurança fica no servidor (regras), e não no código do navegador.
- O site continua estático e hospedado no GitHub Pages.

**Riscos e consequências negativas:**
- As funções `getPresets` e `savePreset` hoje são síncronas; com o Firestore passam a ser assíncronas, e o `js/lab.js` precisa mudar (`renderPresets`, salvar e excluir).
- O bundle do Firebase em `vendor/firebase/firebase-bundle.js` só tem app e auth, e precisa ser regerado com o Firestore (risco R4 do A07).
- Regras mal escritas expõem presets de outros usuários (risco R1).
- Os presets que já estão no `localStorage` precisam ser migrados sem apagar o original (risco R2).
- Dependência de um serviço externo e das cotas do plano gratuito.

**Como a decisão será verificada na prática (quando for implementada, Iteração 3):**
- Teste automatizado de salvar e carregar um preset (Ficha 3, RF-12).
- Demonstração com dois navegadores e a mesma conta.
- Teste de acesso negado: outra conta não lê nem grava o preset.
- Conferência da contagem de presets antes e depois da migração.

---
*Referência: SOMMERVILLE (2018), cap. 6 — Projeto de arquitetura; cap. 9 — Evolução de software. PRESSMAN e MAXIM (2021) — conceitos de projeto.*
