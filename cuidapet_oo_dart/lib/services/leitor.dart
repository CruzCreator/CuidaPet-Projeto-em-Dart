import 'dart:io';

class Leitor {
  static int lerInteiro(String mensagem) {
    while (true) {
      stdout.write(mensagem);
      String entrada = stdin.readLineSync() ?? '';
      int? numero = int.tryParse(entrada);

      if (numero != null) {
        return numero;
      }

      print('Entrada inválida. Digite um número inteiro.');
    }
  }

  static double lerDouble(String mensagem) {
    while (true) {
      stdout.write(mensagem);
      String entrada = stdin.readLineSync() ?? '';
      entrada = entrada.replaceAll(',', '.');
      double? numero = double.tryParse(entrada);

      if (numero != null && numero >= 0) {
        return numero;
      }

      print('Entrada inválida. Digite um valor válido.');
    }
  }

  static String lerTexto(String mensagem) {
    while (true) {
      stdout.write(mensagem);
      String texto = stdin.readLineSync() ?? '';

      if (texto.trim().isNotEmpty) {
        return texto.trim();
      }

      print('Entrada inválida. Digite novamente.');
    }
  }
}
