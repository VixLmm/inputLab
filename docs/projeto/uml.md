# Diagramas UML do InputLab 2.0

> Projeto do sistema · Iteração 1. O código é JavaScript sem classes; as "classes" abaixo representam os **objetos e módulos** do sistema (por exemplo, o objeto `config` de `js/pad.js` e a fachada `window.InputLabAuth`). Os elementos marcados como **NOVO 2.0** serão criados na Iteração 2.

> **Atualização de 05/12/2026:** o Firestore foi adiado para a Iteração 3 (ADR-003, A10/M03). Este documento descreve o projeto-alvo; os elementos do Firestore não serão implementados no Ciclo 2.

## 1. Diagrama de classes

```mermaid
classDiagram
  class PadConfig {
    +int version
    +string layout
    +string notation
    +string side
    +bool history
    +string preset
    +string buttonStyle
    +string padTheme
    +dirKeys
  }
  class Button {
    +string id
    +string label
    +string color
    +int x
    +int y
    +int r
    +string gp
    +string key
  }
  class GamePreset {
    +string name
    +top
    +bot
  }
  class Preset {
    +string name
    +PadConfig config
  }
  class PresetNuvem {
    <<NOVO 2.0>>
    +string id
    +int schemaVersion
    +timestamp updatedAt
  }
  class SiteUser {
    +string uid
    +string email
    +string name
  }
  class InputLabAuth {
    <<fachada>>
    +current() SiteUser
    +onChange(callback)
    +login(email, password)
    +register(name, email, password)
    +logout()
    +resetPassword(email)
    +getPresets() Preset
    +savePreset(preset)
    +deletePreset(name)
  }
  class PresetStore {
    <<interface 2.0>>
    +list(uid)
    +save(uid, preset)
    +remove(uid, id)
  }
  class LocalPresetStore {
    <<hoje>>
    localStorage por uid
  }
  class FirestorePresetStore {
    <<NOVO 2.0>>
    users/uid/presets
  }
  class InputReader {
    +read() InputState
  }
  class History {
    +push(dir, buttons, now, dt)
  }
  class Notation {
    <<módulo>>
    +toNumpad(dirs, p2Side)
    +axesToDirections(x, y, deadzone)
    +detectMotion(history, now, windowMs)
    +formatDir(n, style)
  }

  PadConfig "1" *-- "many" Button : contém
  GamePreset ..> PadConfig : applyPreset
  Preset "1" o-- "1" PadConfig : guarda cópia
  PresetNuvem --|> Preset
  SiteUser "1" -- "many" Preset : possui
  InputLabAuth --> SiteUser : usuário atual
  InputLabAuth --> PresetStore : usa
  PresetStore <|.. LocalPresetStore
  PresetStore <|.. FirestorePresetStore
  InputReader --> PadConfig : lê
  InputReader ..> Notation : usa
  History ..> Notation : usa
```

**Leitura do diagrama.** O `PadConfig` é o centro do sistema: o Lab edita, o overlay recebe uma cópia pela URL e o preset guarda uma cópia. `InputLabAuth` é a única porta de entrada para login e presets; hoje ele usa o armazenamento local, e na 2.0 passa a usar o Firestore pela interface `PresetStore`, sem que o `lab.js` mude de contrato além de trocar chamadas síncronas por assíncronas.

## 2. Diagrama de sequência: salvar um preset (2.0)

```mermaid
sequenceDiagram
  actor J as Jogador
  participant L as lab.js
  participant A as InputLabAuth
  participant S as FirestorePresetStore
  participant F as Cloud Firestore

  J->>L: informa o nome e clica em Salvar
  L->>A: savePreset(name, config)
  A->>S: save(uid, preset)
  S->>F: setDoc em users/uid/presets/id
  alt regras permitem (uid igual ao do caminho)
    F-->>S: gravado
    S-->>A: ok
    A-->>L: ok
    L-->>J: "Preset salvo" e lista atualizada
  else regras negam
    F-->>S: permission-denied
    S-->>A: erro
    A-->>L: erro
    L-->>J: mensagem de erro, preset mantido na tela
  end
```

## 3. Diagrama de sequência: primeira entrada com migração dos presets locais (2.0)

```mermaid
sequenceDiagram
  actor J as Jogador
  participant A as InputLabAuth
  participant LS as localStorage
  participant S as FirestorePresetStore
  participant F as Cloud Firestore

  J->>A: entra na conta
  A->>LS: lê inputlab:presets:uid
  alt há presets locais e a migração ainda não foi feita
    loop para cada preset local
      A->>S: save(uid, preset)
      S->>F: setDoc
    end
    A->>S: list(uid)
    S->>F: getDocs
    F-->>A: presets na nuvem
    alt contagem na nuvem igual à local
      A->>LS: marca a migração como feita (o original fica)
    else contagem diferente
      A-->>J: avisa e mantém os presets locais
    end
  else nada a migrar
    A-->>J: segue com os presets da nuvem
  end
```
