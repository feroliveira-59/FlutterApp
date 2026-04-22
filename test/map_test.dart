import 'package:flutter_test/flutter_test.dart';

void main() {
  // Grupo de testes para o mapa de alunos
  group('Testes do Mapa de Alunos', () {
    // O mapa é declarado aqui para ser acessível em todo o grupo
    late Map<String, List<double>> alunos;

    // O setUp é executado ANTES DE CADA teste neste grupo
    setUp(() {
      // Isso garante que cada teste comece com um mapa limpo e conhecido
      alunos = {
        'Maria': [8.0, 9.0], // Média: 8.5
        'Bruna': [7.0, 7.0], // Média: 7.0
        'Carla': [10.0, 9.0], // Média: 9.5
      };
    });

    test('Deve adicionar um novo aluno corretamente', () {
      alunos.putIfAbsent('Elena', () => [9.0, 8.0]);
      expect(alunos, containsPair('Elena', [9.0, 8.0]));
      expect(alunos.length, 4);
    });

    test('Deve adicionar múltiplos alunos de outro mapa', () {
      alunos.addAll({
        'Elena': [9.0, 8.0],
        'Luiza': [8.0, 9.0],
      });
      expect(alunos, containsPair('Elena', [9.0, 8.0]));
      expect(alunos, containsPair('Luiza', [8.0, 9.0]));
      expect(alunos.length, 5);
    });

    test('Deve remover um aluno corretamente', () {
      alunos.remove('Bruna');
      expect(alunos, isNot(contains('Bruna')));
      expect(alunos.length, 2);
    });

    test('Deve atualizar as notas de um aluno', () {
      alunos.update('Carla', (value) => [9.0, 8.0]);
      expect(alunos['Carla'], equals([9.0, 8.0]));
    });

    test('Deve percorrer o mapa e somar todas as notas', () {
      double somaTotal = 0;
      alunos.forEach((key, value) {
        somaTotal += value.fold(0, (prev, nota) => prev + nota);
      });
      // Soma esperada: (8+9) + (7+7) + (10+9) = 17 + 14 + 19 = 50
      expect(somaTotal, 50.0);
    });

    test('Deve calcular as médias de todos os alunos corretamente', () {
      final Map<String, double> medias = {};
      alunos.forEach((key, value) {
        final soma = value.fold(0.0, (p, c) => p + c);
        medias[key] = soma / value.length;
      });

      // A verificação DEVE corresponder ao estado inicial definido no setUp
      final Map<String, double> mediasEsperadas = {
        'Maria': 8.5,
        'Bruna': 7.0,
        'Carla': 9.5,
      };

      // Usando `equals` que compara os mapas de forma profunda
      expect(medias, equals(mediasEsperadas));
    });
  });
}
