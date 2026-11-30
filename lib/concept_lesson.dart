import 'package:material_ui/material_ui.dart';

import 'learning_content.dart';
import 'palette.dart';

class ConceptLessonPage extends StatefulWidget {
  const ConceptLessonPage({
    super.key,
    required this.lessonIndex,
    required this.onClose,
    required this.onComplete,
    this.isReview = false,
  });

  final int lessonIndex;
  final VoidCallback onClose;
  final VoidCallback onComplete;
  final bool isReview;

  @override
  State<ConceptLessonPage> createState() => _ConceptLessonPageState();
}

class _ConceptLessonPageState extends State<ConceptLessonPage> {
  int current = 0;
  int? selected;
  bool finished = false;
  late final answers = List<int?>.filled(lesson.questions.length, null);

  ConceptLesson get lesson => conceptLessons[widget.lessonIndex];
  bool get submitted => answers[current] != null;
  int get score => [
    for (var i = 0; i < answers.length; i++)
      if (answers[i] == lesson.questions[i].answer) i,
  ].length;

  void _submit() {
    if (selected == null || submitted) return;
    setState(() => answers[current] = selected);
  }

  void _next() {
    if (!submitted) return;
    setState(() {
      if (current == lesson.questions.length - 1) {
        finished = true;
      } else {
        current++;
        selected = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) =>
      finished ? _summary(context) : _question(context);

  Widget _question(BuildContext context) {
    final question = lesson.questions[current];
    final correct = answers[current] == question.answer;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 24, 8),
          child: Row(
            children: [
              IconButton(
                key: const ValueKey('close-concept-lesson'),
                tooltip: widget.isReview ? '복습으로 돌아가기' : '경로로 돌아가기',
                onPressed: widget.onClose,
                icon: const Icon(Icons.close_rounded, color: Palette.white),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.isReview ? '맞춤 복습' : '개념 학습'} · ${current + 1}/${lesson.questions.length}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (current + 1) / lesson.questions.length,
                      minHeight: 9,
                      backgroundColor: Palette.border,
                      color: Palette.blue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Palette.elevated,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    lesson.title,
                    style: const TextStyle(
                      color: Palette.lightBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  lesson.subtitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 7),
                Text(
                  question.prompt,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                _card(
                  SelectableText(
                    question.code,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      height: 22 / 14,
                      color: Palette.white,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  '정답을 선택하세요',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < question.options.length; i++) ...[
                  _option(question, i),
                  const SizedBox(height: 10),
                ],
                if (submitted) ...[
                  const SizedBox(height: 12),
                  _card(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              correct
                                  ? Icons.check_circle_rounded
                                  : Icons.info_rounded,
                              color: correct ? Palette.green : Palette.pink,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                correct ? '정답이에요!' : '개념을 다시 확인해요',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: correct ? Palette.green : Palette.pink,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '정답: ${question.options[question.answer]}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          question.explanation,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
          child: _button(
            submitted ? 'concept-next' : 'concept-submit',
            submitted
                ? current == lesson.questions.length - 1
                      ? '학습 마치기'
                      : '다음 문제'
                : '답안 제출',
            submitted
                ? _next
                : selected == null
                ? null
                : _submit,
          ),
        ),
      ],
    );
  }

  Widget _option(LessonQuestion question, int index) {
    final chosen = selected == index;
    final right = submitted && index == question.answer;
    final wrong = submitted && chosen && !right;
    return Semantics(
      button: true,
      selected: chosen,
      enabled: !submitted,
      child: InkWell(
        key: ValueKey('concept-option-$index'),
        onTap: submitted ? null : () => setState(() => selected = index),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: chosen || right ? Palette.elevated : Palette.surface,
            border: Border.all(
              color: right
                  ? Palette.green
                  : wrong
                  ? Palette.pink
                  : chosen
                  ? Palette.blue
                  : Palette.border,
              width: chosen || right ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Text(
                String.fromCharCode(65 + index),
                style: const TextStyle(
                  color: Palette.muted,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  question.options[index],
                  style: const TextStyle(color: Palette.white, fontSize: 16),
                ),
              ),
              if (right)
                const Icon(Icons.check_circle_rounded, color: Palette.green),
              if (wrong) const Icon(Icons.cancel_rounded, color: Palette.pink),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summary(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.workspace_premium_rounded,
          color: Palette.green,
          size: 54,
        ),
        const SizedBox(height: 20),
        const Text(
          'CONCEPT CLEAR',
          style: TextStyle(
            color: Palette.lightBlue,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.3,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '${lesson.title} ${widget.isReview ? '복습' : '학습'} 완료!',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          widget.isReview
              ? '다시 풀어 보며 개념을 확인했어요.'
              : '한 개념을 차근차근 익혔어요. 다음 단계가 열렸습니다.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 28),
        _card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('맞힌 문제', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              Text(
                '$score/${lesson.questions.length}',
                key: const ValueKey('concept-score'),
                style: const TextStyle(
                  color: Palette.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _button(
          'finish-concept-lesson',
          widget.isReview ? '복습으로 돌아가기' : '경로로 돌아가기',
          widget.onComplete,
        ),
      ],
    ),
  );

  Widget _card(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Palette.surface,
      border: Border.all(color: Palette.border),
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );

  Widget _button(String key, String label, VoidCallback? onPressed) => SizedBox(
    width: double.infinity,
    height: 52,
    child: FilledButton(
      key: ValueKey(key),
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: Palette.blue,
        foregroundColor: Palette.bg,
        disabledBackgroundColor: Palette.border,
        disabledForegroundColor: Palette.muted,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
      child: Text(label),
    ),
  );
}
