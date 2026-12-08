import 'dart:async';
import 'dart:io';

import 'package:quizzada_terminal/jogador.dart';
import 'package:quizzada_terminal/partida.dart';
import 'package:quizzada_terminal/pergunta.dart';
import 'package:quizzada_terminal/resposta_invalida_exception.dart';
import 'package:quizzada_terminal/data/fake_quiz_service.dart';
import 'package:quizzada_terminal/data/quiz_service.dart';
import 'package:quizzada_terminal/data/servidor_indisponivel_exception.dart';

void main() async {
  final QuizService servico = FakeQuizService();

  String? nome;
  Jogador jogador;
  var jogadoresNaSala = 1;
  List<Map<String, dynamic>> dadosPerguntas = [];
  List<Map<String, dynamic>> dadosRanking = [];

  print('Bem-vindo ao Quizzada!');

  while (nome == null || nome == '') {
    stdout.write('Seu nome: ');
    nome = stdin.readLineSync()?.trim();
  }

  jogador = Jogador(nome: nome);
  print('\nSala aberta. Esperando os outros jogadores...');

  await for (final nomeJogador in servico.jogadoresEntrando()) {
    jogadoresNaSala++;
    print('$nomeJogador entrou ($jogadoresNaSala na sala)');
  }

  var carregado = false;

  for (var tentativa = 1; tentativa <= 3; tentativa++) {
    print('\nCarregando perguntas e ranking... (tentativa $tentativa)');

    final cronometro = Stopwatch()..start();

    try {
      final resultados = await Future.wait([
        servico.buscarPerguntas(),
        servico.buscarRanking(),
      ]);

      dadosPerguntas = resultados[0];
      dadosRanking = resultados[1];

      cronometro.stop();
      print('Carregado em ${cronometro.elapsed.inSeconds} segundos.');

      carregado = true;
      break;
    } on ServidorIndisponivelException catch (erro) {
      cronometro.stop();
      print('Erro: $erro');
    }
  }

  if (!carregado) {
    print('Não foi possível carregar os dados. Encerrando.');
    return;
  }

  final perguntas = dadosPerguntas.map(Pergunta.fromMap).toList();
  final partida = Partida(perguntas: perguntas, jogador: jogador);

  for (int i = 0; i < perguntas.length; i++) {
    print(partida.mostraTexto(i));

    while (true) {
      stdout.write('Sua resposta: ');
      String resposta = stdin.readLineSync() ?? '';

      try {
        print(partida.valida(resposta, i));
        break;
      } on RespostaInvalidaException catch (erro) {
        print(erro.mensagem);
      }
    }
  }
  print(partida.mostraResultado());

  final ranking = [jogador, ...dadosRanking.map(Jogador.fromMap)];

  ranking.sort((a, b) => b.pontos.compareTo(a.pontos));

  print('\n=== Ranking ===');

  for (var i = 0; i < ranking.length; i++) {
    final jogadorRanking = ranking[i];
    final marcador = jogadorRanking.nome == jogador.nome ? ' ← você' : '';

    print(
      '${i + 1}º ${jogadorRanking.nome}: '
      '${jogadorRanking.pontos} pts$marcador',
    );
  }
}
