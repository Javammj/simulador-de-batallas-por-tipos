import 'package:main/modelos/reporte_batalla.dart';

void main() async {
  print('Iniciando simulación de batallas Pokémon...');

  await for (final batalla in gBatallas()) {
    print(batalla);

    final resultado = await Ventaja(batalla);
    print(resultado);
  }
}