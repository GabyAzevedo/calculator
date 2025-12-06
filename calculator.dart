import 'dart:io';

void main() {
  print('=== Calculadora simples em Dart ===');

  while (true) {
    _mostrarMenu();
    String? opcao = stdin.readLineSync();

    if (opcao == null || opcao.trim().isEmpty) {
      print('Opção vazia — digite uma opção válida.\n');
      continue;
    }

    switch (opcao.trim()) {
      case '1':
        _executarOperacao('soma');
        break;
      case '2':
        _executarOperacao('subtracao');
        break;
      case '3':
        _executarOperacao('multiplicacao');
        break;
      case '4':
        _executarOperacao('divisao');
        break;
      case '5':
        print('Saindo... Até mais!');
        return;
      default:
        print('Opção inválida — escolha um número entre 1 e 5.\n');
    }
  }
}

void _mostrarMenu() {
  print('''
Escolha a operação:
1) Soma (+)
2) Subtração (-)
3) Multiplicação (*)
4) Divisão (/)
5) Sair
Digite o número da opção:
''');
}

void _executarOperacao(String tipo) {
  final primeiro = _lerNumero('Digite o primeiro número:');
  if (primeiro == null) return; // já exibimos mensagem de erro dentro de _lerNumero

  final segundo = _lerNumero('Digite o segundo número:');
  if (segundo == null) return;

  switch (tipo) {
    case 'soma':
      print('Resultado: $primeiro + $segundo = ${primeiro + segundo}\n');
      break;
    case 'subtracao':
      print('Resultado: $primeiro - $segundo = ${primeiro - segundo}\n');
      break;
    case 'multiplicacao':
      print('Resultado: $primeiro * $segundo = ${primeiro * segundo}\n');
      break;
    case 'divisao':
      if (segundo == 0) {
        print('Erro: divisão por zero não é permitida.\n');
      } else {
        print('Resultado: $primeiro / $segundo = ${primeiro / segundo}\n');
      }
      break;
    default:
      print('Operação desconhecida.\n');
  }
}

num? _lerNumero(String prompt) {
  stdout.write(prompt + ' ');
  String? entrada = stdin.readLineSync();

  if (entrada == null || entrada.trim().isEmpty) {
    print('Erro: campo vazio. Operação cancelada.\n');
    return null;
  }

  final valor = num.tryParse(entrada.replaceAll(',', '.')); // aceita vírgula também
  if (valor == null) {
    print('Erro: entrada não numérica. Operação cancelada.\n');
    return null;
  }
  return valor;
}
