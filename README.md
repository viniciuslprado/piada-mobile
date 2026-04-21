# LaughBox

Aplicativo mobile desenvolvido em Flutter para buscar piadas aleatorias, traduzir o conteudo para pt-BR e permitir que o usuario salve suas favoritas no Firebase.

## Sobre o projeto

O LaughBox consome uma API publica de piadas, exibe uma nova piada na tela inicial e oferece uma area de favoritos integrada ao Cloud Firestore. A proposta do app e entregar uma experiencia simples, leve e divertida, com foco em consumo rapido de conteudo.

## Funcionalidades

- Busca de piadas aleatorias em tempo real
- Traducao automatica das piadas para portugues do Brasil
- Exibicao da categoria da piada
- Salvamento de piadas favoritas no Firebase
- Listagem de favoritas em tempo real
- Remocao de piadas salvas
- Tratamento visual para estados de carregamento, erro e lista vazia

## Tecnologias utilizadas

- Flutter
- Dart
- HTTP
- Firebase Core
- Cloud Firestore
- JokeAPI
- MyMemory Translation API

## Estrutura principal

```text
lib/
|-- main.dart
|-- firebase_options.dart
|-- models/
|   `-- joke_model.dart
|-- screens/
|   |-- home_screen.dart
|   `-- favorites_screen.dart
`-- services/
    |-- joke_service.dart
    |-- translation_service.dart
    `-- favorites_service.dart
```

## Como executar

### 1. Instale as dependencias

```bash
flutter pub get
```

### 2. Configure o Firebase

Este projeto usa Firebase para armazenar as piadas favoritas.

- Android: adicione o arquivo `android/app/google-services.json`
- iOS: adicione o arquivo `ios/Runner/GoogleService-Info.plist`
- Web: confira se `lib/firebase_options.dart` foi gerado corretamente

Se ainda nao tiver configurado o projeto Firebase, voce pode usar o FlutterFire CLI:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

### 3. Execute o app

```bash
flutter run
```

## Comandos uteis

```bash
flutter analyze
flutter test
```

Observacao: atualmente a pasta `test/` nao possui testes implementados, entao o ideal e adicionar casos de teste conforme a evolucao do projeto.

## Como o app funciona

1. O app busca uma piada aleatoria na JokeAPI.
2. O texto e a categoria sao traduzidos para pt-BR.
3. A piada aparece na tela inicial com opcao de atualizar.
4. O usuario pode salvar a piada como favorita.
5. As favoritas ficam armazenadas no Cloud Firestore e podem ser removidas depois.

## Possiveis melhorias

- Adicionar autenticacao de usuarios
- Separar favoritas por usuario logado
- Criar filtros por categoria
- Adicionar compartilhamento de piadas
- Implementar testes unitarios e de widget
- Melhorar cache e comportamento offline

## Autor

Projeto desenvolvido para a disciplina de Desenvolvimento de Software Mobile I.
