# Modelo de dados do Firestore (InputLab 2.0)

> Projeto do sistema · Iteração 1. É uma **proposta** para a Iteração 2: nada disto está publicado no Firebase ainda. As regras abaixo precisam ser testadas com o emulador antes de ir ao ar (risco R1 do A07).

> **Atualização de 05/12/2026:** o Firestore foi adiado para a Iteração 3 (ADR-003, A10/M03). Este documento descreve o projeto-alvo; os elementos do Firestore não serão implementados no Ciclo 2.

## Modelo

Cada usuário tem uma subcoleção de presets. O caminho carrega o `uid`, o que deixa a regra de segurança simples (o `uid` do caminho tem de ser igual ao de quem pede).

```mermaid
erDiagram
  USUARIO ||--o{ PRESET : possui
  USUARIO {
    string uid PK "Firebase Authentication, não fica no Firestore"
  }
  PRESET {
    string id PK "users/uid/presets/id"
    string name "nome mostrado ao usuário, até 60 caracteres"
    string configJson "PadConfig serializado em JSON"
    int schemaVersion "versão do formato, hoje 2"
    timestamp updatedAt "request.time na gravação"
  }
```

| Campo | Tipo | Regra | Observação |
|---|---|---|---|
| `id` (id do documento) | string | Gerado a partir do nome: minúsculas, sem acento, espaços e símbolos viram `-`, até 40 caracteres | Dois presets com o mesmo nome se sobrescrevem, igual ao comportamento atual (`savePreset` troca o preset de mesmo nome) |
| `name` | string | Obrigatório, de 1 a 60 caracteres | Nome original, com acento e maiúsculas |
| `configJson` | string | Obrigatório, até 20.000 caracteres | A configuração do controle (`PadConfig`) em JSON |
| `schemaVersion` | int | Obrigatório | Permite migrar o formato no futuro; hoje `2` (igual a `config.version`) |
| `updatedAt` | timestamp | Obrigatório, igual ao horário do servidor | Define a ordem da lista |

**Por que `configJson` e não um mapa.** A configuração tem listas de objetos dentro de objetos, e o Firestore não aceita lista dentro de lista nem valor `undefined`. Guardar o JSON como texto evita essas armadilhas e mantém a configuração idêntica à que o Lab já gera e valida (`normalizeConfig`). O preço: as regras não validam o conteúdo interno. Por isso a leitura sempre passa por `normalizeConfig` antes de usar.

## Regras de segurança (rascunho)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Cada usuário só acessa os próprios presets.
    match /users/{uid}/presets/{presetId} {
      allow read, delete: if request.auth != null && request.auth.uid == uid;

      allow create, update: if request.auth != null
        && request.auth.uid == uid
        && request.resource.data.keys().hasOnly(['name', 'configJson', 'schemaVersion', 'updatedAt'])
        && request.resource.data.name is string
        && request.resource.data.name.size() > 0
        && request.resource.data.name.size() <= 60
        && request.resource.data.configJson is string
        && request.resource.data.configJson.size() <= 20000
        && request.resource.data.schemaVersion is int
        && request.resource.data.updatedAt == request.time;
    }

    // Todo o resto é negado.
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

## Casos de teste das regras (Iteração 2)

| # | Caso | Esperado |
|---|---|---|
| 1 | Usuário A grava em `users/A/presets/x` com campos válidos | Permitido |
| 2 | Usuário A lê `users/A/presets/x` | Permitido |
| 3 | Usuário B lê `users/A/presets/x` | **Negado** |
| 4 | Usuário B grava em `users/A/presets/x` | **Negado** |
| 5 | Sem login, lê `users/A/presets/x` | **Negado** |
| 6 | Usuário A grava com um campo extra (`admin: true`) | **Negado** |
| 7 | Usuário A grava `configJson` com mais de 20.000 caracteres | **Negado** |
| 8 | Usuário A grava `name` vazio | **Negado** |
| 9 | Qualquer pessoa lê ou grava fora de `users/{uid}/presets` | **Negado** |

## Migração dos presets do `localStorage`

Hoje os presets ficam em `localStorage`, na chave `inputlab:presets:<uid>`, como uma lista de `{ name, config }`. Na primeira entrada com o Firestore ativo:

1. Ler a lista local. Se estiver vazia ou a migração já estiver marcada, parar.
2. Gravar cada preset no Firestore (o id sai do nome).
3. Conferir se a contagem na nuvem bate com a local.
4. Só então marcar a migração como feita (chave `inputlab:migrated:<uid>`). **Não apagar** a lista local.

Se a contagem não bater, os presets locais continuam valendo e o usuário é avisado (risco R2 do A07).

## Consultas previstas

| Uso | Consulta |
|---|---|
| Listar os presets do usuário | Todos os documentos de `users/{uid}/presets`, ordenados por `updatedAt` decrescente |
| Salvar ou sobrescrever | `setDoc` no documento com o id gerado do nome |
| Excluir | `deleteDoc` no documento |

Não há consulta entre usuários nem índice composto, então o plano gratuito basta.
