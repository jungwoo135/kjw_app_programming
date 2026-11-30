import 'package:material_ui/material_ui.dart';

import 'learning_content.dart';
import 'palette.dart';

class LearningPathView extends StatelessWidget {
  const LearningPathView({
    super.key,
    required this.completedCount,
    required this.onLessonTap,
  });

  final int completedCount;
  final ValueChanged<int> onLessonTap;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 360;
    final currentChapter = (completedCount ~/ 5).clamp(0, 1);
    final currentChapterProgress = (completedCount - currentChapter * 5).clamp(
      0,
      5,
    );
    final horizontalPadding = narrow ? 16.0 : 24.0;
    return Column(
      children: [
        Padding(
          key: const ValueKey('learning-path-header'),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            24,
            horizontalPadding,
            12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'LEARNING PATH',
                style: TextStyle(
                  color: Palette.lightBlue,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  letterSpacing: 1.6,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Python',
                style: TextStyle(
                  color: Palette.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                  height: 1.12,
                ),
              ),
              const SizedBox(height: 12),
              _currentChapterCard(
                context,
                currentChapter,
                currentChapterProgress,
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            key: const ValueKey('learning-path-scroll'),
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              12,
              horizontalPadding,
              32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (
                  var chapter = 0;
                  chapter < learningChapters.length;
                  chapter++
                ) ...[
                  _chapterHeading(context, chapter),
                  const SizedBox(height: 12),
                  _chapterRoute(chapter),
                  if (chapter == 0) const SizedBox(height: 20),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _currentChapterCard(
    BuildContext context,
    int chapter,
    int progress,
  ) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Palette.elevated, Palette.surface],
      ),
      border: Border.all(color: const Color(0xFF426CA7)),
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [
        BoxShadow(
          color: Color(0x88030713),
          blurRadius: 24,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '지금 학습 중',
          style: TextStyle(
            color: Palette.lightBlue,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'CHAPTER ${(chapter + 1).toString().padLeft(2, '0')}  ${learningChapters[chapter]}',
          key: const ValueKey('current-chapter'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              '$progress / 5 완료',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress / 5,
                  minHeight: 9,
                  backgroundColor: Palette.border,
                  color: Palette.blue,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _chapterHeading(BuildContext context, int chapter) => Row(
    children: [
      Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Palette.elevated,
          border: Border.all(color: Palette.border),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          '${chapter + 1}',
          style: const TextStyle(
            color: Palette.lightBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          learningChapters[chapter],
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      Text(
        '${(completedCount - chapter * 5).clamp(0, 5)}/5',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ],
  );

  Widget _chapterRoute(int chapter) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      const offsets = [0.28, 0.70, 0.34, 0.72, 0.42];
      final centers = [for (final fraction in offsets) width * fraction];
      const rowHeight = 132.0;
      const nodeWidth = 128.0;
      return SizedBox(
        height: rowHeight * 5,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _RoutePainter(
                  centers,
                  completedCount - chapter * 5,
                  rowHeight,
                ),
              ),
            ),
            for (var local = 0; local < 5; local++)
              Positioned(
                top: local * rowHeight,
                left: (centers[local] - nodeWidth / 2).clamp(
                  0,
                  width - nodeWidth,
                ),
                width: nodeWidth,
                child: _PathNode(
                  index: chapter * 5 + local,
                  state: chapter * 5 + local < completedCount
                      ? _NodeState.complete
                      : chapter * 5 + local == completedCount
                      ? _NodeState.active
                      : _NodeState.locked,
                  onTap: () => onLessonTap(chapter * 5 + local),
                ),
              ),
          ],
        ),
      );
    },
  );
}

enum _NodeState { complete, active, locked }

class _PathNode extends StatelessWidget {
  const _PathNode({
    required this.index,
    required this.state,
    required this.onTap,
  });
  final int index;
  final _NodeState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = state == _NodeState.active;
    final complete = state == _NodeState.complete;
    return Semantics(
      label:
          '${conceptLessons[index].title}, ${complete
              ? '완료'
              : active
              ? '학습 가능'
              : '잠김'}',
      button: !(_NodeState.locked == state),
      child: Column(
        children: [
          InkWell(
            key: ValueKey('path-node-$index'),
            onTap: state == _NodeState.locked ? null : onTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 78,
              height: 78,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: complete
                    ? const LinearGradient(
                        colors: [Color(0xFF65EAC4), Palette.green],
                      )
                    : active
                    ? const LinearGradient(
                        colors: [Palette.lightBlue, Palette.blue],
                      )
                    : null,
                color: state == _NodeState.locked ? Palette.elevated : null,
                border: Border.all(
                  color: active
                      ? const Color(0xFFC8E0FF)
                      : complete
                      ? const Color(0xFF8DF5D8)
                      : Palette.border,
                  width: 3,
                ),
                boxShadow: active
                    ? const [
                        BoxShadow(
                          color: Color(0x884D91FF),
                          blurRadius: 25,
                          spreadRadius: 2,
                          offset: Offset(0, 8),
                        ),
                      ]
                    : const [
                        BoxShadow(
                          color: Color(0x66030713),
                          blurRadius: 14,
                          offset: Offset(0, 7),
                        ),
                      ],
              ),
              child: Icon(
                complete
                    ? Icons.check_rounded
                    : active
                    ? Icons.play_arrow_rounded
                    : Icons.lock_outline_rounded,
                color: state == _NodeState.locked ? Palette.muted : Palette.bg,
                size: 32,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            conceptLessons[index].title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: state == _NodeState.locked ? Palette.muted : Palette.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            complete
                ? '완료 · 다시 학습'
                : active
                ? '학습하기'
                : '잠김',
            style: TextStyle(
              fontSize: 11,
              color: active ? Palette.lightBlue : Palette.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  const _RoutePainter(this.centers, this.completedInChapter, this.rowHeight);
  final List<double> centers;
  final int completedInChapter;
  final double rowHeight;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < centers.length - 1; i++) {
      final start = Offset(centers[i], i * rowHeight + 39);
      final end = Offset(centers[i + 1], (i + 1) * rowHeight + 39);
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(start.dx, start.dy + 65, end.dx, end.dy - 65, end.dx, end.dy);
      final reached = i < completedInChapter - 1;
      canvas.drawPath(
        path,
        Paint()
          ..color = reached
              ? Palette.green.withValues(alpha: 0.55)
              : Palette.border
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RoutePainter oldDelegate) =>
      oldDelegate.completedInChapter != completedInChapter ||
      oldDelegate.rowHeight != rowHeight ||
      oldDelegate.centers != centers;
}
