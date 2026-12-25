import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/validators.dart';

const emptyText = 'ยังไม่มีหนังสือ กด + เพื่อเพิ่ม';

Future<void> openAdd(WidgetTester t) async {
  await t.tap(find.byIcon(Icons.add));
  await t.pumpAndSettle();
}

Future<void> fillAndSave(WidgetTester t, String title, String pages) async {
  await t.enterText(find.byType(TextFormField).at(0), title);
  await t.enterText(find.byType(TextFormField).at(1), pages);
  await t.tap(find.text('บันทึก'));
  await t.pumpAndSettle();
}

Future<void> addBook(WidgetTester t, String title, String pages) async {
  await openAdd(t);
  await fillAndSave(t, title, pages);
}

void main() {
  test('P2 limits and validators', () {
    expect((minTitle, maxPages), (3, 300));
    for (final bad in [null, '', '   ', 'ab', '  ab  ']) {
      expect(validateTitle(bad), isNotNull, reason: '$bad');
    }
    for (final ok in ['abc', '  abc  ']) {
      expect(validateTitle(ok), isNull, reason: ok);
    }
    for (final bad in [null, '', 'x', '1.5', '0', '-1', '301', '0x10']) {
      expect(validatePages(bad), isNotNull, reason: '$bad');
    }
    for (final ok in ['1', '300', ' 120 ']) {
      expect(validatePages(ok), isNull, reason: ok);
    }
  });

  testWidgets('P1 empty Home', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.textContaining('67103150'), findsOneWidget);
    expect(find.text(emptyText), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
  });

  testWidgets('P2 errors under both fields, Save blocked', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await openAdd(t);
    await fillAndSave(t, '  ab  ', '450');
    expect(find.text('ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–300'), findsOneWidget);
    await fillAndSave(t, 'abc', '450');
    expect(find.text('บันทึก'), findsOneWidget);
    await fillAndSave(t, 'abc', '300');
    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
  });

  testWidgets('P3 long title does not overflow, no ListTile', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'Very long title ' * 10, '96');
    expect(t.takeException(), isNull);
    expect(find.byType(ListTile), findsNothing);
    expect(find.widgetWithText(CircleAvatar, '96'), findsOneWidget);
    expect(find.byIcon(Icons.menu_book), findsOneWidget);
  });

  testWidgets('P4 Back from Add adds nothing', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await openAdd(t);
    await t.enterText(find.byType(TextFormField).at(0), 'Not saved');
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text(emptyText), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('P5 finish one book, Back changes nothing', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'Book A', '10');
    await addBook(t, 'Book B', '20');
    await t.tap(find.text('Book B'));
    await t.pumpAndSettle();
    expect(find.text('Book B'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/2 เล่ม'), findsOneWidget);

    await t.tap(find.text('Book B'));
    await t.pumpAndSettle();
    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 1/2 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    TextDecoration? line(String s) =>
        t.widget<Text>(find.text(s)).style?.decoration;
    expect(line('Book B'), TextDecoration.lineThrough);
    expect(line('Book A'), isNull);
  });

  testWidgets('P6 controllers are disposed when Add closes', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await openAdd(t);
    final used = t
        .widgetList<TextFormField>(find.byType(TextFormField))
        .map((f) => f.controller!)
        .toList();
    await t.pageBack();
    await t.pumpAndSettle();
    expect(used.length, 2);
    for (final c in used) {
      expect(() => c.addListener(() {}), throwsFlutterError);
    }
  });
}
