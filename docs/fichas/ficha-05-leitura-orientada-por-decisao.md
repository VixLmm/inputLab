# Ficha 5 — Leitura orientada por decisão

> Caderno de Dinâmicas · Engenharia de Software · Prof. Uender Amaral · 2026/2
> Projeto: **InputLab** · Ciclo 2 · Data: 04/12/2026

> **Rascunho para revisar.** Os campos "conceito com minhas palavras" e "página consultada" só valem depois de você ler a seção no seu exemplar e reescrever. A paginação varia por edição.

**Autor:**
Ian Sommerville.

**Obra, edição, editora e ano:**
*Engenharia de software*, 10. ed., São Paulo: Pearson, 2018.

**Capítulo ou seção consultada:**
Cap. 25 (Gerenciamento de configuração), seção 25.2, Construção de sistemas, com o tema da integração contínua (no mapa do Kit, p. 704 a 709, figuras 25.10 a 25.13). Confirmar as páginas no exemplar.

**Conceito identificado:**
Integração contínua.

**Conceito com minhas palavras:**
Cada vez que alguém integra uma mudança ao código principal, o sistema é construído e a suíte de testes roda sozinha, e o resultado aparece na hora. Assim, uma quebra é achada na mudança que a causou, e não dias depois, misturada com outras. *(Reescrever depois da leitura.)*

**Decisão do projeto relacionada:**
Rodar `node --test` no GitHub Actions a cada push e pull request (`.github/workflows/testes.yml`), e só integrar um PR à `main` com o pipeline verde.

**Alternativa considerada e motivo do descarte:**
Rodar os testes à mão antes do `git push`. Foi descartada porque depende só de disciplina: hoje o GitHub Pages publica a `main` sem rodar nada, e nada barra uma mudança que quebra os testes.

**Critério usado para escolher:**
Barrar o PR vermelho sem custo extra: o GitHub Actions é gratuito para repositório público, não exige servidor e já está no mesmo lugar do código.

**Evidência esperada após a decisão:**
Obtida em 04/12/2026: execução verde do workflow no PR #10 (https://github.com/VixLmm/inputLab/actions/runs/47386454822) e PR #11 com teste quebrado de propósito, vermelho e com merge bloqueado (https://github.com/VixLmm/inputLab/actions/runs/47387190781).

---
*Referência: obra escolhida pela equipe entre as indicadas no plano de ensino da disciplina.*
