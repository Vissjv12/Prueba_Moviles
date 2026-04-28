import '../model/primos_model.dart';

class PrimosController {
  PrimosModel? procesar(String inputA, String inputB) {
    try {
      final a = int.parse(inputA);
      final b = int.parse(inputB);

      if (a <= 0 || b <= 0) {
        return null;
      }

      return PrimosModel.calcular(a, b);
    } catch (e) {
      return null;
    }
  }
}


