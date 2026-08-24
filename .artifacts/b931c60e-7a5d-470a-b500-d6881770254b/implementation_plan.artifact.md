# Plano de Correção do Erro de Build (Gradle/Android)

Este plano visa resolver a falha do Gradle `AndroidLocationsBuildService`, restaurar as versões compatíveis do Flutter 3.44 e limpar os caches do projeto.

## Propostas de Mudanças

### Configurações do Android

#### [MODIFY] [settings.gradle.kts](file:///C:/Users/furla/OneDrive/Documentos/Projetos%20Flutter/bloc_example/android/settings.gradle.kts)
- Atualizar o plugin Android para a versão estável `8.3.0`.

#### [MODIFY] [gradle-wrapper.properties](file:///C:/Users/furla/OneDrive/Documentos/Projetos%20Flutter/bloc_example/android/gradle/wrapper/gradle-wrapper.properties)
- Atualizar o Gradle para a versão `8.7`, compatível com o AGP 8.3.0.

#### [MODIFY] [build.gradle.kts (app)](file:///C:/Users/furla/OneDrive/Documentos/Projetos%20Flutter/bloc_example/android/app/build.gradle.kts)
- Restaurar o uso das variáveis `flutter.compileSdkVersion`, `flutter.minSdkVersion` e `flutter.targetSdk` para manter a consistência com o SDK do Flutter.

#### [MODIFY] [gradle.properties](file:///C:/Users/furla/OneDrive/Documentos/Projetos%20Flutter/bloc_example/android/gradle.properties)
- Garantir as flags corretas para a nova DSL do Gradle.

## Plano de Verificação

### Comandos de Limpeza e Build
1. Executar `flutter clean` para limpar artefatos antigos.
2. Executar `flutter pub get` para restaurar dependências.
3. Executar `.\gradlew clean` dentro da pasta `android`.
4. Tentar `flutter run` no emulador.

> [!IMPORTANT]
> Se o erro `AndroidLocationsBuildService` persistir após essas mudanças, a causa é o **bloqueio de arquivos pelo OneDrive**. Nesse caso, você DEVE mover a pasta `bloc_example` para fora do OneDrive (ex: `C:\src\bloc_example`) para que o Gradle consiga criar os arquivos temporários de build.
