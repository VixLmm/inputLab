# ADR-002 — Adiar a ponte nativa por WebSocket do overlay do OBS

> Projeto: **InputLab 2.0** · Status: **aceita** · Data: 30/11/2026 (revisada em 04/12/2026) · Responsável: Lucas Maubrigades Marotti
> Origem: item 5 da Ficha 7 (prioridade W) e mudança M01 do A10.

## Contexto e problema

Navegadores tendem a entregar os inputs do controle apenas à página em foco. Há relatos de usuários do **Windows** de que a fonte de navegador do OBS deixou de atualizar overlays de controle quando o OBS perde o foco, a partir do OBS 31 (issues #14083 e #14139 do repositório obsproject/obs-studio e tópicos do fórum do OBS). Nesse cenário, com o jogo em foco, o overlay pode parar de atualizar. A solução conhecida é um programa nativo que lê o controle e envia os inputs por WebSocket, como faz o plugin *input-overlay* do OBS.

**Teste próprio.** A limitação foi testada no ambiente do projeto, sem reprodução do problema:

| Item | Valor |
|---|---|
| Sistema | CachyOS (Arch Linux, rolling release), kernel linux-cachyos 7.3.6-3|
| OBS Studio | 32.2.2 (64 bit), versão padrão |
| Página testada | Overlay do InputLab, como fonte de navegador |
| Jogo em primeiro plano | Ultimate Marvel vs. Capcom 3 (rodando pelo proton) |
| Modo de tela do jogo | Tela cheia |
| OBS em foco | Não |
| Duração | 3 horas |
| Resultado | O overlay continuou atualizando; o problema **não foi reproduzido** |

**Limites desta evidência:** um único sistema, uma versão do OBS e um jogo. O Windows, onde os relatos ocorrem, **não foi testado**. A ausência do problema neste ambiente não prova que ele não exista em outros.

## Decisão

Não construir a ponte nativa nesta entrega. O overlay continua lendo o controle pelo navegador, e a limitação conhecida fica documentada no README, com o resultado do teste próprio e a indicação de que ela foi relatada no Windows.

## Alternativas analisadas

| Alternativa | Por que foi descartada |
|---|---|
| Programa nativo (ponte WebSocket) agora | Exige outro projeto, outro ambiente de build e outro tipo de distribuição. Não cabe no prazo (defesa em 14/12) e fugiria de um incremento "pequeno, testável e sustentável" (Ficha 7). |
| Usar o plugin *input-overlay* do OBS no lugar do overlay do InputLab | Tira do InputLab o seu diferencial (controle personalizável e notação em tempo real) e deixa o projeto sem entrega própria. |
| Manter só o overlay no navegador, documentando a limitação | **Escolhida.** Custo zero, e o Lab continua funcionando. No ambiente testado, o overlay também seguiu atualizando com o jogo em foco. |

## Justificativa

Sommerville (2018, cap. 6) trata a arquitetura como um conjunto de decisões de alto impacto sobre desempenho, segurança, disponibilidade e manutenibilidade. Uma ponte nativa mudaria a arquitetura do sistema (de site estático para site mais programa instalado), então a decisão merece registro próprio e uma entrega futura, não um remendo no fim do ciclo. A decisão não depende de o problema ser universal: ela se sustenta por custo, arquitetura e prazo.

## Consequências

- **Positivas:** escopo da 2.0 fica sustentável; a arquitetura continua sendo um site estático hospedado no GitHub Pages.
- **Negativas:** em ambientes afetados (relatado no Windows com OBS 31 ou superior), o overlay no OBS pode parar de atualizar com o jogo em foco. Nesses casos, o usuário que joga em tela cheia pode ver o overlay parado. Esse risco é conhecido e não foi verificado no Windows.

## Como será verificado

O item permanece como issue com o rótulo `fora-do-escopo`, e o README descreve a limitação, o teste próprio e a solução futura. Se houver acesso a um computador com Windows durante a entrega, repetir o teste lá e registrar o resultado na tabela acima.

## Fontes

- obsproject/obs-studio, issue #14083: "Controller inputs not being read in browser source after OBS loses focus".
- obsproject/obs-studio, issue #14139: "Controller input detection in browser on Windows when out of focus is unreliable" (rótulo `platform/windows`).
- Fórum do OBS: "Websource for controller inputs overlay does not work in background since version 31.0.0".
