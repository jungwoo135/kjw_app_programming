import 'package:ai_daily_quest/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'one wrong answer shows 3/4 and its concept; submitted choice stays locked',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      expect(find.text('좋은 하루예요!'), findsOneWidget);
      expect(find.text('오늘의 퀘스트'), findsOneWidget);
      expect(find.text('Lv. 1  코드 탐험가'), findsOneWidget);
      expect(find.text('0일 연속'), findsOneWidget);
      expect(find.text('0 코인'), findsOneWidget);
      expect(find.byKey(const ValueKey('empty-weak-concepts')), findsOneWidget);
      await tester.ensureVisible(find.byKey(const ValueKey('start-quest')));
      await tester.tap(find.byKey(const ValueKey('start-quest')));
      await tester.pump();

      for (final answer in [1, 1, 1, 0]) {
        await tester.tap(find.byKey(ValueKey('option-$answer')));
        await tester.pump();
        await tester.tap(find.byKey(const ValueKey('submit-answer')));
        await tester.pump();
        if (answer == 0) {
          await tester.tap(find.byKey(const ValueKey('option-2')));
          await tester.pump();
          expect(find.text('다시 살펴볼 개념이에요'), findsOneWidget);
          expect(find.byIcon(Icons.cancel_rounded), findsOneWidget);
        }
        await tester.tap(find.byKey(const ValueKey('next-question')));
        await tester.pump();
      }

      expect(find.text('3/4'), findsOneWidget);
      expect(find.text('리스트 인덱싱'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('back-home')));
      await tester.pump();
      expect(find.text('결과 보기'), findsOneWidget);
      expect(find.text('리스트 인덱싱'), findsOneWidget);
      expect(find.text('60 / 100 XP'), findsOneWidget);
      expect(find.text('1일 연속'), findsOneWidget);
      expect(find.text('15 코인'), findsOneWidget);
    },
  );

  testWidgets('empty answer cannot submit and unfinished quest can resume', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.byKey(const ValueKey('start-quest')));
    await tester.tap(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    final submit = tester.widget<FilledButton>(
      find.descendant(
        of: find.byKey(const ValueKey('submit-answer')),
        matching: find.byType(FilledButton),
      ),
    );
    expect(submit.onPressed, isNull);
    await tester.tap(find.byKey(const ValueKey('option-1')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('submit-answer')));
    await tester.pump();
    await tester.tap(find.byTooltip('홈으로 돌아가기'));
    await tester.pump();
    expect(find.text('이어하기'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    expect(find.text('정답이에요!'), findsOneWidget);
  });

  testWidgets('path tab shows ten nodes across two scrollable chapters', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const ValueKey('nav-1')));
    await tester.pump();
    expect(find.text('Python'), findsOneWidget);
    expect(find.text('작은 단계를 지나 실력을 쌓아요.'), findsNothing);
    expect(find.text('CHAPTER 01  Python 첫걸음'), findsOneWidget);
    expect(find.text('1 / 5 완료'), findsOneWidget);
    final pythonTop = tester.getTopLeft(find.text('Python')).dy;
    final chapterTop = tester
        .getTopLeft(find.byKey(const ValueKey('current-chapter')))
        .dy;
    for (var index = 0; index < 10; index++) {
      expect(find.byKey(ValueKey('path-node-$index')), findsOneWidget);
    }
    await tester.ensureVisible(find.byKey(const ValueKey('path-node-9')));
    await tester.pump();
    expect(tester.getTopLeft(find.text('Python')).dy, pythonTop);
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('current-chapter'))).dy,
      chapterTop,
    );
    expect(find.text('흐름과 자료구조'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('nav-0')));
    await tester.pump();
    expect(find.text('좋은 하루예요!'), findsOneWidget);
  });

  testWidgets('second concept lesson unlocks the third node after completion', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const ValueKey('nav-1')));
    await tester.pump();

    final lockedNode = tester.widget<InkWell>(
      find.byKey(const ValueKey('path-node-2')),
    );
    expect(lockedNode.onTap, isNull);

    await tester.ensureVisible(find.byKey(const ValueKey('path-node-1')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('path-node-1')));
    await tester.pump();
    expect(find.text('숫자와 문자열 구별하기'), findsOneWidget);
    expect(find.text('개념 학습 · 1/2'), findsOneWidget);

    for (final answer in [0, 1]) {
      await tester.tap(find.byKey(ValueKey('concept-option-$answer')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('concept-submit')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('concept-next')));
      await tester.pump();
    }

    expect(find.text('자료형 학습 완료!'), findsOneWidget);
    expect(find.text('2/2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('finish-concept-lesson')));
    await tester.pump();
    expect(find.text('2 / 5 완료'), findsOneWidget);
    final nextNode = tester.widget<InkWell>(
      find.byKey(const ValueKey('path-node-2')),
    );
    expect(nextNode.onTap, isNotNull);
  });

  testWidgets('home remains usable at 320dp width', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    expect(find.byKey(const ValueKey('nav-4')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    expect(find.text('문제 1 / 4'), findsOneWidget);
  });

  testWidgets('review tab is empty before daily quest and start is disabled', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byKey(const ValueKey('nav-2')));
    await tester.pump();
    expect(find.text('아직 복습할 오답이 없어요'), findsOneWidget);
    expect(find.text('복습 개념 0개'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.byKey(const ValueKey('start-review')))
          .onPressed,
      isNull,
    );
  });

  testWidgets('three missed concepts scroll inside two-card review viewport', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.byKey(const ValueKey('start-quest')));
    await tester.tap(find.byKey(const ValueKey('start-quest')));
    await tester.pump();
    for (final answer in [0, 0, 0, 2]) {
      await tester.tap(find.byKey(ValueKey('option-$answer')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('submit-answer')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('next-question')));
      await tester.pump();
    }
    await tester.tap(find.byKey(const ValueKey('back-home')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('nav-2')));
    await tester.pump();

    expect(find.text('복습 개념 3개'), findsOneWidget);
    expect(find.byKey(const ValueKey('review-card-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('review-card-1')), findsOneWidget);
    final secondCard = find.byKey(const ValueKey('review-card-1'));
    final title = find.descendant(of: secondCard, matching: find.text('조건문'));
    final hint = find.descendant(
      of: secondCard,
      matching: find.text('복습 추천 · 분기 조건'),
    );
    final titlePosition = tester.getTopLeft(title);
    final hintPosition = tester.getTopLeft(hint);
    await tester.tap(secondCard);
    await tester.pump();
    expect(tester.getTopLeft(title), titlePosition);
    expect(tester.getTopLeft(hint), hintPosition);
    expect(
      tester.getSize(find.byKey(const ValueKey('review-card-list'))).height,
      292,
    );
    final buttonTop = tester
        .getTopLeft(find.byKey(const ValueKey('start-review')))
        .dy;
    expect(
      tester.getBottomLeft(find.byKey(const ValueKey('start-review'))).dy,
      lessThan(tester.getTopLeft(find.byKey(const ValueKey('nav-2'))).dy),
    );

    await tester.drag(
      find.byKey(const ValueKey('review-card-list')),
      const Offset(0, -220),
    );
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('start-review'))).dy,
      buttonTop,
    );
    await tester.tap(find.byKey(const ValueKey('review-card-2')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('start-review')));
    await tester.pump();
    expect(find.text('맞춤 복습 · 1/2'), findsOneWidget);
    expect(find.text('반복 횟수 세기'), findsOneWidget);
  });
}
