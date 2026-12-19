import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:book/main.dart';

void main() {
  testWidgets('renders the Arabic login form and toggles password visibility',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('اسم المستخدم / رقم الهاتف'), findsOneWidget);
    expect(find.text('كلمة المرور'), findsOneWidget);
    expect(find.text('نسيت كلمة المرور؟'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.text('إنشاء حساب جديد'), findsOneWidget);

    final passwordField = tester.widget<EditableText>(
      find.byType(EditableText).last,
    );
    expect(passwordField.obscureText, isTrue);

    await tester.tap(find.byTooltip('إظهار كلمة المرور'));
    await tester.pump();
    final visiblePasswordField = tester.widget<EditableText>(
      find.byType(EditableText).last,
    );
    expect(visiblePasswordField.obscureText, isFalse);
  });

  testWidgets('accepts the sample test account', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'test@manara.books',
    );
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.ensureVisible(find.text('تسجيل الدخول'));
    await tester.tap(find.text('تسجيل الدخول'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('مرحباً، أحمد'), findsOneWidget);
  });

  testWidgets('opens registration and validates matching passwords',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('إنشاء حساب جديد'));
    await tester.pumpAndSettle();

    expect(find.text('الاسم الكامل'), findsOneWidget);
    expect(find.text('رقم الهاتف أو البريد الإلكتروني'), findsOneWidget);
    expect(find.text('تأكيد كلمة المرور'), findsOneWidget);
    expect(find.text('إنشاء حساب'), findsOneWidget);
    expect(find.text('لديك حساب بالفعل؟ '), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'قارئ الكتب');
    await tester.enterText(find.byType(TextFormField).at(1), 'reader@example.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'secret123');
    await tester.enterText(find.byType(TextFormField).at(3), 'different123');
    await tester.ensureVisible(find.text('إنشاء حساب'));
    await tester.tap(find.text('إنشاء حساب'));
    await tester.pumpAndSettle();

    expect(find.text('كلمتا المرور غير متطابقتين'), findsOneWidget);
  });

  testWidgets('home screen shows library sections and navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    expect(find.text('مرحباً، أحمد'), findsOneWidget);
    expect(find.text('التصنيفات'), findsOneWidget);
    expect(find.text('كتب مقترحة لك'), findsOneWidget);
    expect(find.text('قواعد العشق الأربعون'), findsWidgets);
    expect(find.text('آخر الطلبات / كتبي'), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('المفضلة'), findsOneWidget);
  });
}
