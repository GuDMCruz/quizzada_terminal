class ServidorIndisponivelException implements Exception {
  @override
  String toString() => 'O servidor não respondeu.';
}
