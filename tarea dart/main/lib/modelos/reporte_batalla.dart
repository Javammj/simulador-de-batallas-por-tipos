import 'dart:math';
import 'dart:async';

const tipos = [
  'Fuego',
  'Agua',
  'Planta',
];

const ventajas = {
  'Fuego': 'Planta',
  'Agua': 'Fuego',
  'Planta': 'Agua',
};


class RBatalla {
  final String atacante;
  final String defensor;
  final DateTime hora;

  RBatalla({
    required this.atacante,
    required this.defensor,
  }) : hora = DateTime.now();

  @override
  String toString() {
    return '[$hora] ⚔️ $atacante vs $defensor';
  }
}


Stream<RBatalla> gBatallas() async* {
  final random = Random();

  while (true) {
    await Future.delayed(Duration(seconds: random.nextInt(5) + 1));

    String atacante = tipos[random.nextInt(tipos.length)];
    String defensor = tipos[random.nextInt(tipos.length)];

    yield RBatalla(atacante: atacante, defensor: defensor);
  }
}



Future<String> Ventaja (RBatalla batalla) async {
  await Future.delayed(Duration(milliseconds: 500));

  if (ventajas[batalla.atacante] == batalla.defensor) {
    return ' Ganador ${batalla.atacante}';
  }

  return ' Empate';
}
