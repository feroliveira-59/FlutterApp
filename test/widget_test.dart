import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:myapp/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Envolvemos o MyApp com o Provider, assim como na aplicação real
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        child: const MyApp(),
      ),
    );

    // Verifica se o título da AppBar está presente
    expect(find.text('Material AI Demo'), findsOneWidget);

    // Verifica se o texto de boas-vindas está presente
    expect(find.text('Welcome!'), findsOneWidget);

    // Verifica se o botão para alternar o tema está presente
    // O ícone inicial depende do tema do sistema, então vamos procurar pelos dois possíveis
    expect(
      find.byWidgetPredicate((widget) =>
          widget is Icon &&
          (widget.icon == Icons.dark_mode || widget.icon == Icons.light_mode)),
      findsOneWidget,
    );
  });
}
