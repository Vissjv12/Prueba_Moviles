class PrimosModel {
  final int resultado;

  PrimosModel({required this.resultado});

  static PrimosModel calcular(int a, int b) {
    int temp;

    while (b != 0) {
      temp = b;
      b = a % b;
      a = temp;
    }

    int mcd = a;

    if (mcd == 1) {
      return PrimosModel(resultado: 1);
    } else {
      return PrimosModel(resultado: 0);
    }
  }
}
