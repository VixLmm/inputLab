# Backlog do InputLab

> Gerenciamento de Projeto · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Responsável: Lucas Maubrigades Marotti (projeto individual) · Atualizado em 04/12/2026

Este arquivo é a fonte do que será criado como *issues* no GitHub (veja `criar-issues.sh`). O número da issue no GitHub só existe depois da criação, por isso as histórias usam IDs próprios (`US-xx`, `BUG-xx`). O repositório já usa números de #1 a #8 em pull requests, então as issues novas começarão depois deles.

Prioridade **MoSCoW** conforme a Ficha 7: **M** (Must) entra no Ciclo 2; **S** (Should) entra se sobrar tempo; **W** (Won't) fica fora e tem decisão registrada.

## Resumo

| ID | Tipo | História | MoSCoW | Estado em 04/12/2026 |
|---|---|---|---|---|
| US-01 | feature | Pipeline de CI roda os testes a cada push e PR | M | Concluída em 04/12/2026 (PR #10 e #11, proteção de branch); fechar a issue com esses links |
| US-02 | feature | Presets salvos por conta no Cloud Firestore | W | Adiada para a Iteração 3 (05/12/2026, ADR-003); modelo de dados e ADR-001 prontos |
| US-03 | feature | Regras de segurança do Firestore por usuário | W | Adiada para a Iteração 3 (ADR-003) |
| US-04 | feature | Migrar presets do localStorage para a conta sem perder dados | W | Adiada para a Iteração 3 (ADR-003) |
| US-05 | feature | Testes automatizados de presets e regras (RF-12) | W | Adiada para a Iteração 3 (ADR-003) |
| US-06 | feature | Formulário de contato com envio real (Formspree) | M | Formulário de contato: único incremento funcional da 2.0; prazo 09/12 |
| US-07 | feature | Ponte WebSocket para overlay em outra janela/máquina | W | Adiada formalmente |
| US-08 | chore | Alinhar README com o que está no repositório | S | Não iniciado |
| US-09 | chore | Release v2.0 com checklist de prontidão | M | Não iniciado; fica para 12–14/12 |

**Leitura crítica.** Em 05/12/2026 o Firestore (US-02 a US-05) saiu do Ciclo 2 (A10/M03, ADR-003). O Ciclo 2 fica com US-01 (concluída), US-06 (Formspree), US-08 e US-09 (release). O risco agora é entregar pouca evolução funcional: a defesa precisa mostrar CI com evidência, o formulário real e o projeto-alvo do Firestore documentado. US-02 a US-05 continuam abertas como Iteração 3 (trabalho futuro).

## Histórias de usuário

### US-01 · Pipeline de CI roda os testes a cada push e PR

- **Tipo:** feature  |  **MoSCoW:** M  |  **Labels:** ciclo-2,must,ci
- **Rastreia:** RF-01 a RF-10; Ficha 7 item 1; Ficha 3
- **Estado:** Concluída em 04/12/2026 (PR #10 integrado, PR #11 vermelho e fechado, proteção de branch ativa)

**História.** Como mantenedor, quero que os testes automatizados rodem a cada push e pull request, para saber que uma alteração não quebrou a lógica de notação antes de publicar no GitHub Pages.

**Critérios de aceitação**

- [x] Existe `.github/workflows/testes.yml` com Node 22 e `run: node --test`
- [x] O workflow dispara em `push` e `pull_request`
- [x] Os 10 testes de `tests/notation.test.js` passam no Actions (PR #10, execução 47386454822)
- [x] Um PR com teste quebrado de propósito fica vermelho (PR #11, execução 47387190781; evidência na Ficha 4)
- [x] Proteção de branch exige o check verde antes do merge na `main` (ativada em 04/12/2026)

### US-02 · Presets salvos por conta no Cloud Firestore

- **Tipo:** feature  |  **MoSCoW:** W (adiada em 05/12/2026; A10/M03, ADR-003)  |  **Labels:** ciclo-2,wont,firestore
- **Rastreia:** RF-12; Ficha 7 item 2; ADR-001; docs/projeto/modelo-de-dados-firestore.md
- **Estado:** Modelo de dados e ADR-001 em rascunho; código não iniciado

**História.** Como jogador logado, quero que meus presets fiquem salvos na minha conta e não só neste navegador, para abrir o mesmo layout em outro computador ou no OBS de outra máquina.

**Critérios de aceitação**

- [ ] Salvar, listar e excluir preset grava em `users/{uid}/presets/{presetId}` (campos: name, configJson, schemaVersion, updatedAt)
- [ ] O mesmo preset aparece ao logar em outro navegador
- [ ] Sem login, o Lab continua funcionando com os presets locais
- [ ] `getPresets`/`savePreset`/`deletePreset` tornam-se assíncronos e `lab.js` trata o estado de carregamento e de erro
- [ ] O bundle do Firebase é refeito incluindo Firestore (hoje só app + auth)

### US-03 · Regras de segurança do Firestore por usuário

- **Tipo:** feature  |  **MoSCoW:** W (adiada em 05/12/2026; A10/M03, ADR-003)  |  **Labels:** ciclo-2,wont,seguranca,firestore
- **Rastreia:** RF-12; Risco R1; Ficha 7 item 3
- **Estado:** Rascunho das regras e dos 9 casos em docs/projeto/modelo-de-dados-firestore.md

**História.** Como jogador, quero que só eu consiga ler e alterar meus presets, para que a configuração de outra pessoa nunca seja exposta nem sobrescrita.

**Critérios de aceitação**

- [ ] Regras publicadas: leitura e escrita em `users/{uid}/presets/**` apenas com `request.auth.uid == uid`
- [ ] Qualquer outro caminho é negado por padrão
- [ ] Os 9 casos de teste do modelo de dados (acesso próprio, de outro usuário, anônimo, campo inválido…) passam no emulador
- [ ] Regras versionadas em `firestore.rules` no repositório

### US-04 · Migrar presets do localStorage para a conta sem perder dados

- **Tipo:** feature  |  **MoSCoW:** W (adiada em 05/12/2026; A10/M03, ADR-003)  |  **Labels:** ciclo-2,wont,firestore
- **Rastreia:** Risco R2; docs/projeto/modelo-de-dados-firestore.md (migração)
- **Estado:** Desenho feito; código não iniciado

**História.** Como jogador que já tem presets locais, quero que eles sejam copiados para a minha conta no primeiro login, para não refazer o layout.

**Critérios de aceitação**

- [ ] No primeiro login, presets de `inputlab:presets:<uid>` são copiados para o Firestore
- [ ] A cópia local não é apagada
- [ ] Rodar a migração duas vezes não duplica presets
- [ ] Falha de rede deixa os dados locais intactos e mostra mensagem

### US-05 · Testes automatizados de presets e regras (RF-12)

- **Tipo:** feature  |  **MoSCoW:** W (adiada em 05/12/2026; A10/M03, ADR-003)  |  **Labels:** ciclo-2,wont,testes
- **Rastreia:** RF-12; Ficha 3
- **Estado:** Não iniciado

**História.** Como mantenedor, quero testes que cubram salvar, carregar e acesso negado de presets, para que o requisito mais arriscado do Ciclo 2 tenha proteção no CI.

**Critérios de aceitação**

- [ ] Testes das regras rodam no emulador do Firestore ou, se o tempo não permitir, a lógica de serialização do preset é testada sem rede
- [ ] Os testes entram no mesmo workflow da US-01
- [ ] A matriz da Ficha 3 passa a apontar o nome do teste de RF-12

### US-06 · Formulário de contato com envio real (Formspree)

- **Tipo:** feature  |  **MoSCoW:** M (era S; passa a ser o incremento funcional da 2.0 após M03)  |  **Labels:** ciclo-2,must
- **Rastreia:** Ficha 7 item 4
- **Estado:** Candidato a corte se a linha de corte de 12/12 18h for atingida

**História.** Como visitante, quero que a mensagem do formulário de contato chegue de fato ao responsável, para poder reportar problemas ou pedir ajuda.

**Critérios de aceitação**

- [ ] `js/forms.js` envia via POST ao endpoint do Formspree
- [ ] Mensagem de teste chega ao e-mail cadastrado (print)
- [ ] Erro de rede mostra mensagem clara e não perde o texto digitado

### US-07 · Ponte WebSocket para overlay em outra janela/máquina

- **Tipo:** feature  |  **MoSCoW:** W  |  **Labels:** ciclo-2,wont
- **Rastreia:** Ficha 7 item 5; ADR-002
- **Estado:** Adiada formalmente

**História.** Como streamer, quero que o overlay receba os inputs sem depender de a janela estar em foco, para usar o OBS sem a limitação descrita no README (seção 8).

**Critérios de aceitação**

- [ ] Não será feito no Ciclo 2 (decisão registrada na ADR-002)
- [ ] A limitação atual fica documentada no README

### US-08 · Alinhar README com o que está no repositório

- **Tipo:** chore  |  **MoSCoW:** S  |  **Labels:** ciclo-2,should,docs
- **Rastreia:** Risco R6; Ficha 1; Ficha 4
- **Estado:** Não iniciado

**História.** Como avaliador ou colaborador, quero que o README descreva só o que existe no repositório, para confiar na documentação.

**Critérios de aceitação**

- [ ] Testes Playwright e axe-core citados no README são versionados ou a menção é retirada
- [ ] Células "[preencher]" da tabela de controles físicos são preenchidas ou removidas
- [ ] README descreve o pipeline de CI e como rodar `node --test`

### US-09 · Release v2.0 com checklist de prontidão

- **Tipo:** chore  |  **MoSCoW:** M  |  **Labels:** ciclo-2,must,release
- **Rastreia:** Ficha 8; Risco R5
- **Estado:** Não iniciado; fica para 12–14/12

**História.** Como mantenedor, quero publicar a versão 2.0 só depois de cumprir o checklist, para não colocar no ar uma versão que corrompe presets.

**Critérios de aceitação**

- [ ] Checklist da Ficha 8 preenchido com evidências
- [ ] CI verde na `main`
- [ ] Regras do Firestore publicadas e testadas
- [ ] Tag `v2.0` e nota de release com o que mudou e o que ficou de fora
- [ ] Procedimento de reversão descrito (voltar ao `v1.1`)

## Defeitos já corrigidos (registro retroativo)

Estes defeitos foram achados em testes manuais com DualShock 4, 8BitDo e teclado e corrigidos no Ciclo 1, mas não tinham issue. Entram no `criar-issues.sh` já fechados, com o commit de correção, para que o histórico de qualidade fique rastreável.

### BUG-01 · Analógico direito de controles genéricos (8BitDo) chegava como gatilho

- **Sintoma:** O analógico direito de controles genéricos era entregue pelo navegador como gatilho e não era reconhecido como analógico.
- **Correção:** Corrigido: o InputLab detecta o analógico direito entregue como gatilho.
- **Commit:** e971a71 (24/11/2026)
- **Estado:** fechado

### BUG-02 · Troca X/Y e A/B e mapeamento incorreto em controles genéricos

- **Sintoma:** Controles genéricos (mapeamento padrão, "cru" e evdev) tinham botões trocados e analógico direito ausente.
- **Correção:** Corrigido: analógico direito, troca X/Y e A/B e suporte a controles genéricos.
- **Commit:** cf2ab87 (24/11/2026)
- **Estado:** fechado

### BUG-03 · Overlay do OBS com mapeamento diferente do Lab

- **Sintoma:** O remapeamento feito no Lab não valia no overlay do OBS porque o navegador do OBS ordena os botões de outra forma.
- **Correção:** Corrigido: botões remapeados passam a ser guardados pelo nome físico e valem em qualquer navegador (README, Passo 8).
- **Commit:** aba67ae (30/11/2026)
- **Estado:** fechado

**Observação.** As descrições dos defeitos foram redigidas a partir das mensagens de commit e do README. Confira se refletem o que de fato aconteceu antes de criar as issues.
