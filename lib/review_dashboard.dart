import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'palette.dart';

class ReviewDashboard extends StatefulWidget {
  const ReviewDashboard({
    super.key,
    required this.concepts,
    required this.onStart,
  });

  final List<String> concepts;
  final ValueChanged<String> onStart;

  @override
  State<ReviewDashboard> createState() => _ReviewDashboardState();
}

class _ReviewDashboardState extends State<ReviewDashboard> {
  int selectedIndex = 0;

  @override
  void didUpdateWidget(covariant ReviewDashboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (selectedIndex >= widget.concepts.length) selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 360;
    final margin = narrow ? 16.0 : 24.0;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(margin, 24, margin, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PERSONAL REVIEW',
                style: TextStyle(
                  color: Palette.lightBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                ),
              ),
              const SizedBox(height: 10),
              Text('맞춤 복습', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 4),
              Text(
                '오늘의 실수를 다음 실력으로 바꿔요.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              _recommendationCard(context),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              const cardHeight = 140.0;
              const gap = 12.0;
              final viewportHeight = math.min(
                constraints.maxHeight,
                cardHeight * 2 + gap,
              );
              return Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: viewportHeight,
                  child: widget.concepts.isEmpty
                      ? Padding(
                          padding: EdgeInsets.symmetric(horizontal: margin),
                          child: _emptyState(context),
                        )
                      : ListView.separated(
                          key: const ValueKey('review-card-list'),
                          padding: EdgeInsets.symmetric(horizontal: margin),
                          itemCount: widget.concepts.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: gap),
                          itemBuilder: (context, index) => SizedBox(
                            height: cardHeight,
                            child: _conceptCard(
                              context,
                              widget.concepts[index],
                              index,
                            ),
                          ),
                        ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(margin, 10, margin, 12),
          child: Column(
            children: [
              _reasonCard(context),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  key: const ValueKey('start-review'),
                  onPressed: widget.concepts.isEmpty
                      ? null
                      : () => widget.onStart(widget.concepts[selectedIndex]),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('복습 시작하기'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Palette.blue,
                    foregroundColor: Palette.bg,
                    disabledBackgroundColor: Palette.border,
                    disabledForegroundColor: Palette.muted,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _recommendationCard(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(19),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF20365D), Palette.surface],
      ),
      border: Border.all(color: const Color(0xFF426CA7)),
      borderRadius: BorderRadius.circular(21),
      boxShadow: const [
        BoxShadow(
          color: Color(0x88030713),
          blurRadius: 22,
          offset: Offset(0, 11),
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '맞춤 복습 추천',
                style: TextStyle(
                  color: Palette.lightBlue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                widget.concepts.isEmpty
                    ? '일일 도전에서 틀린 개념이 여기에 모여요.'
                    : '일일 도전의 오답을 바탕으로 골랐어요.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF17453F),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '복습 개념 ${widget.concepts.length}개',
                  key: const ValueKey('review-count'),
                  style: const TextStyle(
                    color: Palette.green,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF23436B),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: Palette.lightBlue,
            size: 22,
          ),
        ),
      ],
    ),
  );

  Widget _conceptCard(BuildContext context, String concept, int index) {
    final selected = selectedIndex == index;
    final accent = index.isEven ? Palette.pink : Palette.amber;
    return InkWell(
      key: ValueKey('review-card-$index'),
      onTap: () => setState(() => selectedIndex = index),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Palette.elevated, Palette.surface],
          ),
          border: Border.all(color: Palette.border),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x77030713),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        foregroundDecoration: selected
            ? BoxDecoration(
                border: Border.all(color: Palette.blue, width: 2),
                borderRadius: BorderRadius.circular(20),
              )
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    concept,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.bookmark_outline_rounded,
                  color: selected ? Palette.blue : Palette.muted,
                  size: 22,
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              '오늘의 도전에서 1문제 오답',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Spacer(),
            Container(
              height: 7,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [accent, Palette.border]),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '복습 추천 · ${_reviewHint(concept)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accent,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _reviewHint(String concept) => switch (concept) {
    '변수와 자료형' => '자료형 구별',
    '조건문' => '분기 조건',
    '반복문' => '반복 범위',
    '리스트 인덱싱' => '음수 인덱스',
    _ => '핵심 개념',
  };

  Widget _emptyState(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = constraints.maxHeight < 145;
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(compact ? 10 : 20),
        decoration: BoxDecoration(
          color: Palette.surface,
          border: Border.all(color: Palette.border),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: compact
              ? Text(
                  '아직 복습할 오답이 없어요',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      color: Palette.green,
                      size: 34,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '아직 복습할 오답이 없어요',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '오늘의 퀘스트를 풀고 다시 확인해 주세요.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
        ),
      );
    },
  );

  Widget _reasonCard(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
    decoration: BoxDecoration(
      color: Palette.surface,
      border: Border.all(color: Palette.border),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        const Icon(
          Icons.lightbulb_outline_rounded,
          color: Palette.amber,
          size: 23,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '왜 이 개념을 복습하나요?',
                style: TextStyle(
                  color: Palette.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '최근 일일 도전의 오답을 반영했어요.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
