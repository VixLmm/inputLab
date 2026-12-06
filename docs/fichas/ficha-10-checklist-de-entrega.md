# Ficha 10 — Checklist de entrega

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab 2.0** · Ciclo 2 · Data: 04/12/2026

*Marque cada item só depois de conferir a evidência. Estado em 06/12/2026.*

- [x] Jornada do Ciclo 1 reconstruída com evidências localizáveis. → `docs/fichas/ficha-01-jornada-ciclo-1.md` (Conferido em 06/12/2026: hashes e PRs citados existem no repositório)
- [x] Radar de domínio técnico preenchido com honestidade. → `docs/fichas/ficha-02-radar-dominio-tecnico.md`
- [x] Requisitos críticos conectados aos testes que os protegem. → `docs/fichas/ficha-03-rastreabilidade-requisito-teste.md` (Conferido em 06/12/2026: os 10 nomes de teste da matriz batem com `tests/notation.test.js` e 10/10 passam com `node --test`)
- [x] Lacunas de sustentação identificadas e priorizadas. → `docs/fichas/ficha-04-clinica-de-sustentacao.md` (Conferido em 06/12/2026 contra o repositório e o Actions)
- [ ] Leitura orientada vinculada a uma decisão real do projeto. → `docs/fichas/ficha-05-leitura-orientada-por-decisao.md` (ler a seção e reescrever)
- [x] ADR redigida, com alternativa descartada e justificativa. → `docs/fichas/ficha-06-adr-001-presets-no-firestore.md` , `docs/adr/ADR-002-adiar-ponte-websocket.md` e `docs/adr/ADR-003-adiar-firestore.md` (Conferido em 06/12/2026: ADR-002 e ADR-003 em `docs/adr/`, ADR-001 na Ficha 6)
- [x] Escopo da evolução priorizado por MoSCoW e limitado. → `docs/fichas/ficha-07-escopo-evolucao-ciclo-2.md`
- [x] Plano inicial de release preenchido, com responsáveis. → `docs/fichas/ficha-08-prontidao-para-release.md` (Conferido em 06/12/2026 contra o pipeline e a proteção da `main`)
- [x] Responsabilidades e marcos pactuados pela equipe. → `docs/fichas/ficha-09-acordo-e-iteracoes.md` (Conferido em 06/12/2026: marcos alinhados ao A04 e à Ficha 7)
- [x] Repositório atualizado e aplicação executando sem erro. → PR #12 e #13 integrados em 06/12/2026, `Testes` verde na `main`, e https://vixlmm.github.io/inputLab/ abre normalmente
- [x] Suíte automatizada verde e pipeline verificável. → PR #10 (https://github.com/VixLmm/inputLab/pull/10), execução verde com 10/10 testes (https://github.com/VixLmm/inputLab/actions/runs/47386454822); PR #11 com teste quebrado barrado, merge bloqueado (https://github.com/VixLmm/inputLab/actions/runs/47387190781)
- [x] Próxima ação, responsável e prazo definidos. → abaixo

**Critério de encerramento:** a equipe não precisa ter resolvido o Ciclo 2. Precisa demonstrar que compreendeu o estado atual do sistema, escolheu um incremento coerente e sabe qual evidência vai produzir, citando o autor que sustenta cada escolha.

**Próxima ação da equipe:**
Integrar a documentação da Iteração 1 por PR e enviá-la no Moodle; em seguida, concluir o formulário de contato (Formspree), a release `v2.0` e a defesa. Presets, regras e migração do Firestore foram adiados para a Iteração 3 (ADR-003). O pipeline (`.github/workflows/testes.yml`) já foi integrado pelo PR #10.

**Responsável:**
Lucas Maubrigades Marotti

**Prazo:**
07/12/2026 às 23:59 (meta interna adiada de 05/12 para 06/12)

**Link do repositório:**
https://github.com/VixLmm/inputlab
