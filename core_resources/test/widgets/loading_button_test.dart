import 'package:core_resources/core_resources.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('LoadingElevatedButton', (WidgetTester tester) async {
    final isLoading = ValueNotifier(false);
    var count = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: HookBuilder(
              builder: (context) {
                final loading = useValueListenable(isLoading);

                return LoadingElevatedButton(
                  onPressed: () => count++,
                  isLoading: loading,
                  child: const Text('Test'),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    isLoading.value = true;
    await tester.pump(Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    isLoading.value = false;
    await tester.pump(Duration(milliseconds: 300));
    await tester.tap(find.byType(LoadingElevatedButton));
    expect(count, 1);
  });

  testWidgets('LoadingFilledButton', (WidgetTester tester) async {
    final isLoading = ValueNotifier(false);
    var count = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: HookBuilder(
              builder: (context) {
                final loading = useValueListenable(isLoading);

                return LoadingFilledButton(
                  onPressed: () => count++,
                  isLoading: loading,
                  child: const Text('Test'),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    isLoading.value = true;
    await tester.pump(Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    isLoading.value = false;
    await tester.pump(Duration(milliseconds: 300));
    await tester.tap(find.byType(LoadingFilledButton));
    expect(count, 1);
  });

  testWidgets('LoadingTextButton', (WidgetTester tester) async {
    final isLoading = ValueNotifier(false);
    var count = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: HookBuilder(
              builder: (context) {
                final loading = useValueListenable(isLoading);

                return LoadingTextButton(
                  onPressed: () => count++,
                  isLoading: loading,
                  child: const Text('Test'),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    isLoading.value = true;
    await tester.pump(Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    isLoading.value = false;
    await tester.pump(Duration(milliseconds: 300));
    await tester.tap(find.byType(LoadingTextButton));
    expect(count, 1);
  });

  testWidgets('LoadingFloatingActionButton', (WidgetTester tester) async {
    final isLoading = ValueNotifier(false);
    var count = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: HookBuilder(
              builder: (context) {
                final loading = useValueListenable(isLoading);

                return LoadingFloatingActionButton(
                  onPressed: () => count++,
                  isLoading: loading,
                  child: const Text('Test'),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Test'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    isLoading.value = true;
    await tester.pump(Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    isLoading.value = false;
    await tester.pump(Duration(milliseconds: 300));
    await tester.tap(find.byType(LoadingFloatingActionButton));
    expect(count, 1);
  });

  testWidgets('LoadingIconButton', (WidgetTester tester) async {
    final isLoading = ValueNotifier(false);
    var count = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: HookBuilder(
              builder: (context) {
                final loading = useValueListenable(isLoading);

                return LoadingIconButton(
                  onPressed: () => count++,
                  isLoading: loading,
                  icon: const Icon(Icons.add),
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    isLoading.value = true;
    await tester.pump(Duration(milliseconds: 300));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    isLoading.value = false;
    await tester.pump(Duration(milliseconds: 300));
    await tester.tap(find.byType(LoadingIconButton));
    expect(count, 1);
  });

  final loadingButtons = <String, Widget Function(VoidCallback onPressed)>{
    'LoadingElevatedButton': (onPressed) =>
        LoadingElevatedButton(onPressed: onPressed, isLoading: true, child: const Text('Test')),
    'LoadingFilledButton': (onPressed) =>
        LoadingFilledButton(onPressed: onPressed, isLoading: true, child: const Text('Test')),
    'LoadingTextButton': (onPressed) =>
        LoadingTextButton(onPressed: onPressed, isLoading: true, child: const Text('Test')),
    'LoadingFloatingActionButton': (onPressed) => LoadingFloatingActionButton(
      onPressed: onPressed,
      isLoading: true,
      child: const Text('Test'),
    ),
    'LoadingIconButton': (onPressed) =>
        LoadingIconButton(onPressed: onPressed, isLoading: true, icon: const Icon(Icons.add)),
  };

  for (final MapEntry(key: name, value: build) in loadingButtons.entries) {
    testWidgets('$name ignores keyboard activation while loading', (tester) async {
      var count = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: Center(child: build(() => count++))),
        ),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();

      expect(count, 0);
    });
  }
}
