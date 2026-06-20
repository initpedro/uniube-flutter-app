# Minhas Tarefas (Uniube)

Aplicativo de lista de tarefas por dia, desenvolvido em Flutter. O usuário se
cadastra, faz login, escolhe um dia no calendário e gerencia as tarefas daquele
dia: adicionar, remover e marcar como concluída.

## Telas

1. **Login**: campos de email e senha, com link para o cadastro.
2. **Cadastro**: nome, email e senha, com login automático ao concluir.
3. **Início**: saudação com o nome do usuário e um calendário mensal para
   escolher o dia.
4. **Tarefas do dia**: lista das tarefas daquele dia, com botão flutuante para
   adicionar uma nova tarefa por meio de uma janela.

## Regras de funcionamento

- Toda tarefa nova nasce como pendente.
- As tarefas pertencem ao dia escolhido no calendário.
- A lista mostra primeiro as pendentes e depois as concluídas, e dentro de cada
  grupo a ordem é alfabética.
- O login e as tarefas ficam salvos localmente no aparelho com shared_preferences,
  sem Firebase. Os dados continuam lá mesmo depois de fechar e abrir o app.

## Identidade visual

A paleta foge do comum: verde esmeralda como cor principal, com um coral vivo nos
destaques e detalhes. Cabeçalhos em degradê, cantos bem arredondados e um
calendário desenhado do zero, sem pacotes externos.

## Estrutura do código

```
lib/
  main.dart                  ponto de entrada e tema do app
  theme.dart                 cores, degradês e estilo dos componentes
  app_info.dart              RA e nome do aluno
  models/task.dart           modelo de uma tarefa
  services/store.dart        estado e persistência local (contas e tarefas)
  widgets/
    auth_shell.dart          base visual das telas de login e cadastro
    month_calendar.dart      calendário mensal próprio
    task_tile.dart           item da lista de tarefas
  screens/
    login_screen.dart        tela de login
    register_screen.dart     tela de cadastro
    home_screen.dart         saudação e calendário
    day_tasks_screen.dart    tarefas do dia escolhido
```

O estado fica num `ChangeNotifier` único e as telas reagem a ele, então adicionar,
remover ou concluir uma tarefa atualiza a interface na hora.

## Como rodar

Pré requisitos: Flutter instalado e, para rodar como app de desktop no Linux, os
pacotes de build do sistema:

```
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev
```

Como o repositório guarda apenas o código Dart, gere as pastas de plataforma uma
vez e rode. Dentro da pasta do projeto:

```
mv lib lib_bak && mv pubspec.yaml pubspec_bak.yaml
flutter create . --project-name uniube_tarefas --org br.com.pedro --platforms=linux
rm -rf lib pubspec.yaml
mv lib_bak lib && mv pubspec_bak.yaml pubspec.yaml
flutter pub get
flutter run -d linux
```

Antes de entregar, troque o RA em `lib/app_info.dart` pelo seu número real.

## Criado por Pedro Henrique Ferreira Fonseca
