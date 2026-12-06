#!/usr/bin/env bash
# Cria labels, marco e issues do backlog (docs/gestao/backlog.md).
# NADA é criado sem a opção --executar: por padrão apenas mostra o que faria.
# Uso:  bash docs/gestao/criar-issues.sh             # simulação
#       bash docs/gestao/criar-issues.sh --executar  # cria de verdade
# Requer: gh autenticado (gh auth status) dentro do repositório VixLmm/inputlab.
# No fish, rode com `bash docs/gestao/criar-issues.sh` (a sintaxe abaixo é bash).
set -euo pipefail
REPO="VixLmm/inputlab"
EXEC=0; [ "${1:-}" = "--executar" ] && EXEC=1
run() { if [ "$EXEC" = 1 ]; then "$@"; else printf "[simulação] "; printf "%q " "$@"; printf "\n"; fi; }

# Marco
run gh api -X POST "repos/$REPO/milestones" -f title="Ciclo 2" -f description="Evolução do InputLab: CI, presets na nuvem e regras de segurança" -f due_on="2026-12-14T23:59:00Z" || echo "(marco já existe? siga em frente)"

# Labels
run gh label create ciclo-2 --color 1d76db --force --repo "$REPO"
run gh label create must --color b60205 --force --repo "$REPO"
run gh label create should --color fbca04 --force --repo "$REPO"
run gh label create wont --color cccccc --force --repo "$REPO"
run gh label create ci --color 0e8a16 --force --repo "$REPO"
run gh label create firestore --color d93f0b --force --repo "$REPO"
run gh label create seguranca --color 5319e7 --force --repo "$REPO"
run gh label create testes --color c5def5 --force --repo "$REPO"
run gh label create docs --color 0075ca --force --repo "$REPO"
run gh label create release --color bfdadc --force --repo "$REPO"
run gh label create bug --color d73a4a --force --repo "$REPO"
run gh label create ciclo-1 --color ededed --force --repo "$REPO"
run gh label create feature --color a2eeef --force --repo "$REPO"
run gh label create chore --color fef2c0 --force --repo "$REPO"

# Issues do Ciclo 2
run gh issue create --repo "$REPO" --title 'US-01 · Pipeline de CI roda os testes a cada push e PR' --label 'ci,ciclo-2,feature,must' --milestone 'Ciclo 2' --body 'Como mantenedor, quero que os testes automatizados rodem a cada push e pull request, para saber que uma alteração não quebrou a lógica de notação antes de publicar no GitHub Pages.

**Critérios de aceitação**

- [x] Existe `.github/workflows/testes.yml` com Node 22 e `run: node --test`
- [x] O workflow dispara em `push` e `pull_request`
- [x] Os 10 testes de `tests/notation.test.js` passam no Actions (PR #10, execução 47386454822)
- [x] Um PR com teste quebrado de propósito fica vermelho (PR #11, execução 47387190781; evidência na Ficha 4)
- [x] Proteção de branch exige o check verde antes do merge na `main` (ativada em 04/12/2026)

**Rastreia:** RF-01 a RF-10; Ficha 7 item 1; Ficha 3
**MoSCoW:** M

Fonte: docs/gestao/backlog.md (US-01)'
run gh issue create --repo "$REPO" --title 'US-02 · Presets salvos por conta no Cloud Firestore' --label 'ciclo-2,feature,firestore,wont' --milestone 'Ciclo 2' --body 'Como jogador logado, quero que meus presets fiquem salvos na minha conta e não só neste navegador, para abrir o mesmo layout em outro computador ou no OBS de outra máquina.

**Critérios de aceitação**

- [ ] Salvar, listar e excluir preset grava em `users/{uid}/presets/{presetId}` (campos: name, configJson, schemaVersion, updatedAt)
- [ ] O mesmo preset aparece ao logar em outro navegador
- [ ] Sem login, o Lab continua funcionando com os presets locais
- [ ] `getPresets`/`savePreset`/`deletePreset` tornam-se assíncronos e `lab.js` trata o estado de carregamento e de erro
- [ ] O bundle do Firebase é refeito incluindo Firestore (hoje só app + auth)

**Rastreia:** RF-12; Ficha 7 item 2; ADR-001; docs/projeto/modelo-de-dados-firestore.md
**MoSCoW:** W (adiada em 05/12/2026; ADR-003)

Fonte: docs/gestao/backlog.md (US-02)'
run gh issue create --repo "$REPO" --title 'US-03 · Regras de segurança do Firestore por usuário' --label 'ciclo-2,feature,firestore,wont,seguranca' --milestone 'Ciclo 2' --body 'Como jogador, quero que só eu consiga ler e alterar meus presets, para que a configuração de outra pessoa nunca seja exposta nem sobrescrita.

**Critérios de aceitação**

- [ ] Regras publicadas: leitura e escrita em `users/{uid}/presets/**` apenas com `request.auth.uid == uid`
- [ ] Qualquer outro caminho é negado por padrão
- [ ] Os 9 casos de teste do modelo de dados (acesso próprio, de outro usuário, anônimo, campo inválido…) passam no emulador
- [ ] Regras versionadas em `firestore.rules` no repositório

**Rastreia:** RF-12; Risco R1; Ficha 7 item 3
**MoSCoW:** W (adiada em 05/12/2026; ADR-003)

Fonte: docs/gestao/backlog.md (US-03)'
run gh issue create --repo "$REPO" --title 'US-04 · Migrar presets do localStorage para a conta sem perder dados' --label 'ciclo-2,feature,firestore,wont' --milestone 'Ciclo 2' --body 'Como jogador que já tem presets locais, quero que eles sejam copiados para a minha conta no primeiro login, para não refazer o layout.

**Critérios de aceitação**

- [ ] No primeiro login, presets de `inputlab:presets:<uid>` são copiados para o Firestore
- [ ] A cópia local não é apagada
- [ ] Rodar a migração duas vezes não duplica presets
- [ ] Falha de rede deixa os dados locais intactos e mostra mensagem

**Rastreia:** Risco R2; docs/projeto/modelo-de-dados-firestore.md (migração)
**MoSCoW:** W (adiada em 05/12/2026; ADR-003)

Fonte: docs/gestao/backlog.md (US-04)'
run gh issue create --repo "$REPO" --title 'US-05 · Testes automatizados de presets e regras (RF-12)' --label 'ciclo-2,feature,wont,testes' --milestone 'Ciclo 2' --body 'Como mantenedor, quero testes que cubram salvar, carregar e acesso negado de presets, para que o requisito mais arriscado do Ciclo 2 tenha proteção no CI.

**Critérios de aceitação**

- [ ] Testes das regras rodam no emulador do Firestore ou, se o tempo não permitir, a lógica de serialização do preset é testada sem rede
- [ ] Os testes entram no mesmo workflow da US-01
- [ ] A matriz da Ficha 3 passa a apontar o nome do teste de RF-12

**Rastreia:** RF-12; Ficha 3
**MoSCoW:** W (adiada em 05/12/2026; ADR-003)

Fonte: docs/gestao/backlog.md (US-05)'
run gh issue create --repo "$REPO" --title 'US-06 · Formulário de contato com envio real (Formspree)' --label 'ciclo-2,feature,must' --milestone 'Ciclo 2' --body 'Como visitante, quero que a mensagem do formulário de contato chegue de fato ao responsável, para poder reportar problemas ou pedir ajuda.

**Critérios de aceitação**

- [ ] `js/forms.js` envia via POST ao endpoint do Formspree
- [ ] Mensagem de teste chega ao e-mail cadastrado (print)
- [ ] Erro de rede mostra mensagem clara e não perde o texto digitado

**Rastreia:** Ficha 7 item 4
**MoSCoW:** M

Fonte: docs/gestao/backlog.md (US-06)'
run gh issue create --repo "$REPO" --title 'US-07 · Ponte WebSocket para overlay em outra janela/máquina' --label 'ciclo-2,feature,wont' --milestone 'Ciclo 2' --body 'Como streamer, quero que o overlay receba os inputs sem depender de a janela estar em foco, para usar o OBS sem a limitação descrita no README (seção 8).

**Critérios de aceitação**

- [ ] Não será feito no Ciclo 2 (decisão registrada na ADR-002)
- [ ] A limitação atual fica documentada no README

**Rastreia:** Ficha 7 item 5; ADR-002
**MoSCoW:** W

Fonte: docs/gestao/backlog.md (US-07)'
run gh issue create --repo "$REPO" --title 'US-08 · Alinhar README com o que está no repositório' --label 'chore,ciclo-2,docs,should' --milestone 'Ciclo 2' --body 'Como avaliador ou colaborador, quero que o README descreva só o que existe no repositório, para confiar na documentação.

**Critérios de aceitação**

- [ ] Testes Playwright e axe-core citados no README são versionados ou a menção é retirada
- [ ] Células "[preencher]" da tabela de controles físicos são preenchidas ou removidas
- [ ] README descreve o pipeline de CI e como rodar `node --test`

**Rastreia:** Risco R6; Ficha 1; Ficha 4
**MoSCoW:** S

Fonte: docs/gestao/backlog.md (US-08)'
run gh issue create --repo "$REPO" --title 'US-09 · Release v2.0 com checklist de prontidão' --label 'chore,ciclo-2,must,release' --milestone 'Ciclo 2' --body 'Como mantenedor, quero publicar a versão 2.0 só depois de cumprir o checklist, para não colocar no ar uma versão que corrompe presets.

**Critérios de aceitação**

- [ ] Checklist da Ficha 8 preenchido com evidências
- [ ] CI verde na `main`
- [ ] Regras do Firestore publicadas e testadas
- [ ] Tag `v2.0` e nota de release com o que mudou e o que ficou de fora
- [ ] Procedimento de reversão descrito (voltar ao `v1.1`)

**Rastreia:** Ficha 8; Risco R5
**MoSCoW:** M

Fonte: docs/gestao/backlog.md (US-09)'

# Defeitos retroativos (criados e fechados)
URL=$(run gh issue create --repo "$REPO" --title 'BUG-01 · Analógico direito de controles genéricos (8BitDo) chegava como gatilho' --label 'bug,ciclo-1' --body '**Sintoma.** O analógico direito de controles genéricos era entregue pelo navegador como gatilho e não era reconhecido como analógico.

**Correção.** Corrigido: o InputLab detecta o analógico direito entregue como gatilho.

**Commit:** e971a71 (24/11/2026)

Registro retroativo (defeito achado em teste manual no Ciclo 1).')
[ "$EXEC" = 1 ] && gh issue close "$URL" --repo "$REPO" --comment 'Corrigido em e971a71 (24/11/2026).' || true
URL=$(run gh issue create --repo "$REPO" --title 'BUG-02 · Troca X/Y e A/B e mapeamento incorreto em controles genéricos' --label 'bug,ciclo-1' --body '**Sintoma.** Controles genéricos (mapeamento padrão, "cru" e evdev) tinham botões trocados e analógico direito ausente.

**Correção.** Corrigido: analógico direito, troca X/Y e A/B e suporte a controles genéricos.

**Commit:** cf2ab87 (24/11/2026)

Registro retroativo (defeito achado em teste manual no Ciclo 1).')
[ "$EXEC" = 1 ] && gh issue close "$URL" --repo "$REPO" --comment 'Corrigido em cf2ab87 (24/11/2026).' || true
URL=$(run gh issue create --repo "$REPO" --title 'BUG-03 · Overlay do OBS com mapeamento diferente do Lab' --label 'bug,ciclo-1' --body '**Sintoma.** O remapeamento feito no Lab não valia no overlay do OBS porque o navegador do OBS ordena os botões de outra forma.

**Correção.** Corrigido: botões remapeados passam a ser guardados pelo nome físico e valem em qualquer navegador (README, Passo 8).

**Commit:** aba67ae (30/11/2026)

Registro retroativo (defeito achado em teste manual no Ciclo 1).')
[ "$EXEC" = 1 ] && gh issue close "$URL" --repo "$REPO" --comment 'Corrigido em aba67ae (30/11/2026).' || true

echo "Concluído. Confira: gh issue list --repo $REPO --state all"
