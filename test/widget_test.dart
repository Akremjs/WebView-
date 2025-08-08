import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:web_view_demo/main.dart';

void main() {
  testWidgets('Test de base de l\'application WebView Wamia', (WidgetTester tester) async {
    // Construire notre app et déclencher une frame.
    await tester.pumpWidget(MyApp());

    // Vérifier que le titre principal est présent.
    expect(find.text('Démo Flutter Web View'), findsOneWidget);
    
    // Vérifier que la description est présente.
    expect(find.text('Accédez au site Wamia.tn via WebView'), findsOneWidget);
    
    // Vérifier que les boutons sont présents.
    expect(find.text('Ouvrir Wamia.tn'), findsOneWidget);
    expect(find.text('WebView Avancé'), findsOneWidget);
    
    // Vérifier la présence de l'icône.
    expect(find.byIcon(Icons.web), findsOneWidget);
  });

  testWidgets('Test de navigation vers WebView Wamia', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Taper sur le bouton principal Wamia.
    await tester.tap(find.text('Ouvrir Wamia.tn'));
    await tester.pumpAndSettle();

    // Vérifier que nous sommes sur la page WebView Wamia.
    expect(find.text('Wamia.tn'), findsOneWidget);
  });

  testWidgets('Test de navigation vers WebView avancé', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Taper sur le bouton WebView avancé.
    await tester.tap(find.text('WebView Avancé'));
    await tester.pumpAndSettle();

    // Vérifier que nous sommes sur la page WebView avancé.
    expect(find.text('Wamia.tn - Advanced'), findsOneWidget);
  });
}