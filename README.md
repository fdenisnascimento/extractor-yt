# Xfdn YT

Aplicativo macOS desenvolvido em SwiftUI para baixar vídeos e músicas do YouTube em MP3 e MP4 utilizando `yt-dlp` e `ffmpeg`.

---

# Funcionalidades

- Download de vídeos em MP4
- Download de áudio em MP3
- Fila de downloads
- Downloads simultâneos
- Barra de progresso em tempo real
- Biblioteca integrada
- Player embutido
- Fullscreen
- Picture in Picture (PiP)
- Escolha da pasta de download
- Interface moderna em SwiftUI
- Player inline na biblioteca

---

# Tecnologias

- SwiftUI
- AVKit
- yt-dlp
- ffmpeg
- Combine
- macOS Native APIs

---

# Requisitos

## macOS

Recomendado:

- macOS 14+
- Xcode 16+
- Swift 5+

---

# Dependências Externas

O app atualmente depende de:

- yt-dlp
- ffmpeg

Instale ambos utilizando Homebrew.

---

# Instalar Homebrew

Abra o Terminal e execute:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

---

# Instalar yt-dlp

```bash
brew install yt-dlp
```

Verifique:

```bash
which yt-dlp
```

Resultado esperado:

```bash
/opt/homebrew/bin/yt-dlp
```

---

# Instalar ffmpeg

```bash
brew install ffmpeg
```

Verifique:

```bash
which ffmpeg
```

Resultado esperado:

```bash
/opt/homebrew/bin/ffmpeg
```

---

# Configuração do Projeto

## IMPORTANTE

O App Sandbox deve estar desativado.

No Xcode:

```txt
TARGETS
→ Signing & Capabilities
→ App Sandbox
→ OFF
```

Sem isso:

- Process() não funciona corretamente
- yt-dlp pode falhar
- ffmpeg pode falhar
- downloads podem não salvar

---

# Como Rodar o Projeto

## 1. Abrir projeto

Abra o `.xcodeproj` no Xcode.

---

## 2. Selecionar configuração Release (opcional)

```txt
Product
→ Scheme
→ Edit Scheme
→ Run
→ Build Configuration
→ Release
```

---

## 3. Rodar

```txt
Product
→ Run
```

ou:

```txt
⌘ + R
```

---

# Como Gerar o .app

## 1. Archive

```txt
Product
→ Archive
```

---

## 2. Exportar app

No Organizer:

```txt
Distribute App
→ Copy App
→ Export
```

---

# Instalação do App

Copie:

```txt
XfdnYT.app
```

para:

```txt
/Applications
```

---

# Caso o macOS bloqueie o app

Execute:

```bash
xattr -cr /Applications/XfdnYT.app
```

---

# Estrutura do Projeto

```txt
App/
Models/
Managers/
Services/
Views/
Components/
Utils/
Resources/
```

---

# Arquitetura

O projeto utiliza:

```txt
SwiftUI + MVVM
```

Estrutura principal:

```txt
Views
  ↓
ViewModels
  ↓
Managers
  ↓
Services
  ↓
yt-dlp / ffmpeg
```

---

# Biblioteca

A biblioteca integrada permite:

- Listar arquivos baixados
- Reproduzir MP3
- Assistir MP4
- Fullscreen
- Picture in Picture
- Abrir pasta do arquivo

---

# Formatos Suportados

## Áudio

- MP3
- M4A

## Vídeo

- MP4

O app força codecs compatíveis com macOS:

- H264
- AAC

---

# Melhorias Futuras

Planejadas:

- Thumbnail dos vídeos
- Pause/Resume
- Cancelar download
- Histórico persistente
- Drag & Drop
- Playlist support
- Mini-player
- Queue de reprodução
- Sparkle Auto Update
- Empacotar yt-dlp dentro do app
- Empacotar ffmpeg dentro do app
- Assinatura Apple Developer
- Notarização Apple
- DMG profissional

---

# Licença

Projeto privado.

---

# Autor

Denis Nascimento

- CTO @ GR Assessoria Contábil e Tributária
- Founder @ Xfdn.tech

