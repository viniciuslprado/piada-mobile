# LaughBox

LaughBox e um aplicativo mobile desenvolvido em Flutter para buscar piadas aleatorias, traduzir o conteudo para portugues do Brasil e permitir que o usuario salve suas piadas favoritas usando Firebase.

O projeto foi desenvolvido para a disciplina de Desenvolvimento de Software Mobile I.

## Sobre o projeto

O aplicativo consome uma API publica de piadas, traduz o texto recebido e exibe o resultado em uma interface simples e responsiva. O usuario pode gerar novas piadas, salvar as que mais gostar e consultar a lista de favoritas posteriormente.

As piadas favoritas sao armazenadas no Cloud Firestore, permitindo que os dados fiquem salvos mesmo depois de fechar o aplicativo.

## Funcionalidades

- Buscar piadas aleatorias em tempo real
- Traduzir automaticamente as piadas para pt-BR
- Exibir a categoria da piada
- Salvar piadas favoritas no Firebase
- Listar favoritas em tempo real
- Remover piadas da lista de favoritas
- Exibir estados de carregamento, erro e lista vazia

## Tecnologias utilizadas

- Flutter
- Dart
- Firebase Core
- Cloud Firestore
- HTTP
- JokeAPI
- MyMemory Translation API

## Estrutura do projeto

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

## Como executar no FlutLab

1. Importe ou abra o projeto no FlutLab.
2. Aguarde o FlutLab carregar as dependencias do Flutter.
3. Confira se o arquivo `android/app/google-services.json` esta presente no projeto.
4. Execute o app pelo simulador ou gere o APK pelo proprio FlutLab.
5. Baixe o APK e instale no celular Android.

Caso o aplicativo antigo ja esteja instalado no celular, desinstale a versao anterior antes de instalar o novo APK.

## Configuracao do Firebase

O projeto utiliza Firebase para salvar as piadas favoritas.

No Android, o arquivo necessario e:

```text
android/app/google-services.json
```

O pacote Android configurado no projeto e:

```text
com.facef.mobile
```

Esse pacote deve ser o mesmo cadastrado no Firebase Console para que o app funcione corretamente.

## Permissao de internet

Como o aplicativo acessa APIs externas e o Firebase, o Android precisa da permissao de internet no arquivo `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

Essa permissao ja esta configurada no projeto.

## APIs utilizadas

### JokeAPI

Utilizada para buscar piadas aleatorias.

Endpoint usado no projeto:

```text
https://v2.jokeapi.dev/joke/Any?type=single&safe-mode&lang=en
```

### MyMemory Translation API

Utilizada para traduzir as piadas do ingles para portugues do Brasil.

## Como o app funciona

1. O app inicia e configura o Firebase.
2. A tela inicial busca uma piada aleatoria na JokeAPI.
3. O texto e a categoria da piada sao enviados para traducao.
4. A piada traduzida e exibida ao usuario.
5. O usuario pode salvar a piada como favorita.
6. As favoritas ficam armazenadas no Cloud Firestore.
7. Na tela de favoritas, o usuario pode visualizar e remover piadas salvas.

## Dependencias principais

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.1
  firebase_core: ^3.15.2
  cloud_firestore: ^5.6.12
```

## Possiveis melhorias futuras

- Adicionar login de usuarios
- Separar favoritas por usuario
- Criar filtros por categoria
- Adicionar botao de compartilhamento
- Implementar modo offline
- Adicionar testes unitarios e testes de widget

## Autor

Projeto desenvolvido para fins academicos na disciplina de Desenvolvimento de Software Mobile I.
