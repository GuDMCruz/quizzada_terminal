import 'quiz_service.dart';
import 'servidor_indisponivel_exception.dart';

class FakeQuizService implements QuizService {
  final int falhasAntesDeResponder;
  int _tentativas = 0;

  FakeQuizService({this.falhasAntesDeResponder = 1});

  final List<Map<String, dynamic>> _perguntas = [
    {
      'texto': 'Qual bandeira tem um dragão?',
      'alternativas': ['Japão', 'Butão', 'Suiça', 'Canadá'],
      'indiceCorreto': 1,
      'dificuldade': 'facil',
    },
    {
      'texto': 'Qual bandeira tem uma folha de bordo?',
      'alternativas': ['Canadá', 'Irlanda', 'Noruega', 'Chile'],
      'indiceCorreto': 0,
      'dificuldade': 'facil',
    },
    {
      'texto': 'Qual bandeira tem uma águia comendo uma cobra?',
      'alternativas': ['Peru', 'Egito', 'México', 'Alemanha'],
      'indiceCorreto': 2,
      'dificuldade': 'media',
    },
    {
      'texto': 'Qual bandeira tem um AK-47?',
      'alternativas': ['Angola', 'Moçambique', 'Líbia', 'Iraque'],
      'indiceCorreto': 1,
      'dificuldade': 'dificil',
    },
    {
      'texto': 'Qual bandeira tem um castelo?',
      'alternativas': ['Suécia', 'Dinamarca', 'Malta', 'Espanha'],
      'indiceCorreto': 3,
      'dificuldade': 'dificil',
    },
  ];

  final List<Map<String, dynamic>> _ranking = [
    {'nome': 'Bia', 'pontos': 90},
    {'nome': 'Caio', 'pontos': 60},
    {'nome': 'Duda', 'pontos': 30},
  ];

  @override
  Future<List<Map<String, dynamic>>> buscarPerguntas() async {
    await Future.delayed(Duration(seconds: 2));

    if (_tentativas < falhasAntesDeResponder) {
      _tentativas++;
      throw ServidorIndisponivelException();
    }

    return _perguntas;
  }

  @override
  Future<List<Map<String, dynamic>>> buscarRanking() async {
    await Future.delayed(Duration(seconds: 3));
    return _ranking;
  }

  @override
  Stream<String> jogadoresEntrando() async* {
    final nomes = ['Bia', 'Caio', 'Duda'];
    for (final nome in nomes) {
      await Future.delayed(Duration(seconds: 1));
      yield nome;
    }
  }
}
