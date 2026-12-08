# Quizzada de terminal v2

Quiz de bandeiras desenvolvido em Dart. O jogo funciona no terminal e possui cinco perguntas com quatro alternativas cada.

Na v2, as perguntas e o ranking são fornecidos por um servidor falso assíncrono. O serviço demora para responder, pode falhar e transmite os jogadores que entram na sala.


## Como executar

É necessário ter o Dart SDK instalado.

Clone o repositório:

```bash
git clone https://github.com/GuDMCruz/quizzada_terminal.git
cd quizzada_terminal
```

Execute o jogo:

```bash
dart run
```

## Como jogar

Informe seu nome e responda às perguntas digitando A, B, C ou D.

O jogo aceita letras maiúsculas e minúsculas e ignora espaços antes e depois da resposta. Entradas inválidas mostram um aviso e permitem tentar novamente.

Cada acerto soma pontos conforme a dificuldade:

- Fácil: 10 pontos.
- Média: 20 pontos.
- Difícil: 30 pontos.

Ao errar, o jogo informa a alternativa correta. No final, o placar mostra o nome do jogador, os pontos conquistados, o total possível e a quantidade de acertos.

## Organização

- `bin/quizzada_terminal.dart`: entrada do programa e interação pelo terminal.
- `lib/pergunta.dart`: classe `Pergunta` e conversão dos mapas em objetos.
- `lib/jogador.dart`: nome e pontuação do jogador.
- `lib/partida.dart`: perguntas da partida, validação, correção e placar.
- `lib/dificuldade.dart`: dificuldades e suas pontuações.
- `lib/resposta_invalida_exception.dart`: exceção própria para respostas inválidas.
- `lib/data/quiz_service.dart`: contrato abstrato do serviço de quiz.
- `lib/data/fake_quiz_service.dart`: servidor falso com atrasos, falhas e jogadores entrando.
- `lib/data/servidor_indisponivel_exception.dart`: exceção de indisponibilidade do servidor.

## Verificação do código

Análise:

```bash
dart analyze
```

Formatação:

```bash
dart format .
```

## Funcionamento da v2

- As perguntas e o ranking são carregados pelo `FakeQuizService`.
- As duas buscas são feitas juntas usando `Future.wait`.
- O servidor falso demora para responder e falha na primeira tentativa.
- O programa tenta carregar os dados novamente até três vezes.
- Os jogadores entram na sala por meio de um `Stream`.
- O ranking final é ordenado do maior para o menor.

Para testar a desistência após três tentativas, altere temporariamente a criação do serviço em `bin/quizzada_terminal.dart`:

```dart
final QuizService servico = FakeQuizService(
  falhasAntesDeResponder: 5,
);

## Bônus

Nenhum bônus foi implementado nesta versão.

## Apresentação

Assista ao vídeo com a explicação do código e as demonstrações da v2:

https://drive.google.com/drive/folders/1a6jR9x1WbsqYrUOLBGT9HDRXmVFoJ1vl?usp=sharing