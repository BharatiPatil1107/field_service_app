import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:field_service/core/widgets/app_button.dart';
import 'package:field_service/core/widgets/app_card.dart';
import 'package:field_service/core/widgets/app_text_field.dart';
import 'package:field_service/core/widgets/empty_state_widget.dart';
import 'package:field_service/core/widgets/error_state_widget.dart';
import 'package:field_service/core/widgets/status_badge.dart';
import 'package:field_service/core/widgets/loading_widget.dart';

void main() {
  group('Core Reusable Widgets Tests', () {
    testWidgets('AppButton renders label and responds to tap', (WidgetTester tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppButton(
              label: 'Submit Job',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Submit Job'), findsOneWidget);
      await tester.tap(find.text('Submit Job'));
      expect(tapped, isTrue);
    });

    testWidgets('AppButton shows loading spinner when isLoading is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppButton(
              label: 'Loading Action',
              isLoading: true,
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading Action'), findsNothing);
    });

    testWidgets('AppCard renders child and triggers onTap', (WidgetTester tester) async {
      bool tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppCard(
              onTap: () => tapped = true,
              child: const Text('Card Content'),
            ),
          ),
        ),
      );

      expect(find.text('Card Content'), findsOneWidget);
      await tester.tap(find.text('Card Content'));
      expect(tapped, isTrue);
    });

    testWidgets('StatusBadge renders label and icon', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StatusBadge(
              label: 'In Progress',
              type: StatusType.warning,
              icon: Icons.hourglass_top,
            ),
          ),
        ),
      );

      expect(find.text('In Progress'), findsOneWidget);
      expect(find.byIcon(Icons.hourglass_top), findsOneWidget);
    });

    testWidgets('EmptyStateWidget renders title, message, and action button', (WidgetTester tester) async {
      bool actionTriggered = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EmptyStateWidget(
              icon: Icons.work_off,
              title: 'No Jobs Found',
              message: 'You have no assigned jobs for today',
              actionLabel: 'Refresh',
              onAction: () => actionTriggered = true,
            ),
          ),
        ),
      );

      expect(find.text('No Jobs Found'), findsOneWidget);
      expect(find.text('You have no assigned jobs for today'), findsOneWidget);
      expect(find.text('Refresh'), findsOneWidget);
      await tester.tap(find.text('Refresh'));
      expect(actionTriggered, isTrue);
    });

    testWidgets('ErrorStateWidget renders error and retry action', (WidgetTester tester) async {
      bool retried = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorStateWidget(
              title: 'Connection Lost',
              message: 'Failed to sync with local database',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      expect(find.text('Connection Lost'), findsOneWidget);
      expect(find.text('Failed to sync with local database'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retried, isTrue);
    });

    testWidgets('LoadingWidget displays loading indicator and message', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(
              message: 'Loading jobs...',
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading jobs...'), findsOneWidget);
    });

    testWidgets('AppTextField accepts input correctly', (WidgetTester tester) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              controller: controller,
              label: 'Customer Name',
              hint: 'Enter customer name',
            ),
          ),
        ),
      );

      expect(find.text('Customer Name'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'Tata Motors');
      expect(controller.text, equals('Tata Motors'));
    });
  });
}
