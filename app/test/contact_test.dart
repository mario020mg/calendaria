import 'package:ai_calendar/l10n/app_localizations.dart';
import 'package:ai_calendar/screens/feedback_screen.dart';
import 'package:ai_calendar/services/feedback_info.dart';
import 'package:ai_calendar/services/feedback_service.dart';
import 'package:ai_calendar/services/support_contact.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the email link keeps spaces and line breaks readable', () {
    final uri = SupportContact.mailtoUri(
        subject: 'Calendaria: feedback', body: 'It crashed\nat 9 & 10');
    final text = uri.toString();
    expect(text, startsWith('mailto:$kSupportEmail?subject=Calendaria'));
    expect(text, isNot(contains('+')));
    expect(text, contains('%0A'));
    expect(text, contains('%26'));
  });

  Future<void> pump(WidgetTester tester, {required bool fail}) async {
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: FeedbackScreen(
        attachments: () async =>
            const FeedbackAttachments(app: {'v': '1'}, device: {}),
        send: ({
          required type,
          required message,
          email,
          app,
          device,
          settings,
        }) async {
          if (fail) throw const FeedbackException(0, 'offline');
          return 1;
        },
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('the email address is always offered', (tester) async {
    await pump(tester, fail: false);
    expect(find.textContaining(kSupportEmail), findsOneWidget);
    expect(find.text('Send by email instead'), findsNothing);
  });

  testWidgets('a failed send offers to send it by email', (tester) async {
    await pump(tester, fail: true);
    await tester.enterText(find.byType(TextFormField).first, 'Help');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Send by email instead'), findsOneWidget);
  });
}
