import 'dart:io';
double celsiusAFahrenheit(double c) {
  return (c * 9 / 5) + 32;
}

double fahrenheitACelsius(double f) {
  return (f - 32) * 5 / 9;
}

void main() {
  print('Ingrese tipo de conversión (C a F / F a C):');
  String? tipo = stdin.readLineSync();

  print('Ingrese el valor de la temperatura:');
  String? input = stdin.readLineSync();

  if (tipo != null && input != null) {
    double? valor = double.tryParse(input);

    if (valor == null) {
      print('Por favor, ingrese un número válido para la temperatura.');
      return;
    }

    if (tipo == 'C a F') {
      double resultado = celsiusAFahrenheit(valor);
      print('$valor °C son ${resultado.toStringAsFixed(2)} °F');
    } else if (tipo == 'F a C') {
      double resultado = fahrenheitACelsius(valor);
      print('$valor °F son ${resultado.toStringAsFixed(2)} °C');
    } else {
      print('Tipo de conversión no válido. Debe ser "C a F" o "F a C".');
    }
  } else {
    print('Entrada inválida.');
  }
}
