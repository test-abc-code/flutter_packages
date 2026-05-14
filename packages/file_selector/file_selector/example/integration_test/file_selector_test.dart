// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:file_selector_example/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('example app launches', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
    expect(find.text('File Selector Demo Home Page'), findsOneWidget);
  });

  testWidgets('navigates to open text page', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open a text file'));
    await tester.pumpAndSettle();
    expect(
      find.text('Press to open a text file (json, txt)'),
      findsOneWidget,
    );
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('File Selector Demo Home Page'), findsOneWidget);
  });

  testWidgets('navigates to open image page', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open an image'));
    await tester.pumpAndSettle();
    expect(
      find.text('Press to open an image file(png, jpg)'),
      findsOneWidget,
    );
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('File Selector Demo Home Page'), findsOneWidget);
  });

  testWidgets('navigates to open multiple images page',
      (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open multiple images'));
    await tester.pumpAndSettle();
    expect(
      find.text('Press to open multiple images (png, jpg)'),
      findsOneWidget,
    );
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('File Selector Demo Home Page'), findsOneWidget);
  });
}
