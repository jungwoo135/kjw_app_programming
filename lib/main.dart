import 'package:material_ui/material_ui.dart';

import 'concept_lesson.dart';
import 'home_dashboard.dart';
import 'learning_path.dart';
import 'palette.dart';
import 'review_dashboard.dart';

void main() => runApp(const MyApp());

class Question {
  const Question(
    this.concept,
    this.code,
    this.options,
    this.answer,
    this.explanation,
  );
  final String concept;
  final String code;
  final List<String> options;
  final int answer;
  final String explanation;
}

const questions = <Question>[
  Question(
    '변수와 자료형',
    'name = "Python"\nprint(type(name).__name__)',
    ['int', 'str', 'list', 'bool'],
    1,
    '따옴표로 감싼 값은 문자열입니다. type(name).__name__은 자료형 이름인 str을 출력해요.',
  ),
  Question(
    '조건문',
    'score = 75\nif score >= 80:\n    print("A")\nelse:\n    print("B")',
    ['A', 'B', '75', '출력 없음'],
    1,
    '75는 80 이상이 아니므로 else 블록이 실행되어 B를 출력해요.',
  ),
  Question(
    '반복문',
    'total = 0\nfor number in range(3):\n    total += number\nprint(total)',
    ['2', '3', '6', '0'],
    1,
    'range(3)은 0, 1, 2를 만들어요. 세 수의 합은 3입니다.',
  ),
  Question(
    '리스트 인덱싱',
    'numbers = [10, 20, 30]\nprint(numbers[-1])',
    ['10', '20', '30', '오류 발생'],
    2,
    '음수 인덱스 -1은 리스트의 마지막 요소를 가리켜요. 따라서 30을 출력합니다.',
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'AI Daily Quest',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Palette.bg,
      colorScheme: const ColorScheme.dark(
        primary: Palette.blue,
        surface: Palette.surface,
        onPrimary: Palette.bg,
        onSurface: Palette.white,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          height: 36 / 28,
          fontWeight: FontWeight.bold,
          color: Palette.white,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          height: 32 / 24,
          fontWeight: FontWeight.bold,
          color: Palette.white,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          height: 28 / 20,
          fontWeight: FontWeight.bold,
          color: Palette.white,
        ),
        bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: Palette.white),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 20 / 14,
          color: Palette.muted,
        ),
      ),
    ),
    home: const QuestPage(),
  );
}

enum Screen { home, quiz, result, conceptLesson, reviewLesson }

class QuestPage extends StatefulWidget {
  const QuestPage({super.key});
  @override
  State<QuestPage> createState() => _QuestPageState();
}

class _QuestPageState extends State<QuestPage> {
  Screen screen = Screen.home;
  int selectedTab = 0;
  int completedLessons = 1;
  int lessonIndex = 1;
  int current = 0;
  int? choice;
  final answers = List<int?>.filled(questions.length, null);

  bool get submitted => answers[current] != null;
  bool get complete => answers.every((answer) => answer != null);
  int get score => [
    for (var i = 0; i < questions.length; i++)
      if (answers[i] == questions[i].answer) i,
  ].length;
  List<String> get missed => [
    for (var i = 0; i < questions.length; i++)
      if (answers[i] != null && answers[i] != questions[i].answer)
        questions[i].concept,
  ];

  void start() =>
      setState(() => screen = complete ? Screen.result : Screen.quiz);
  void submit() {
    if (choice == null || submitted) return;
    setState(() => answers[current] = choice);
  }

  void next() {
    if (!submitted) return;
    setState(() {
      if (current == questions.length - 1) {
        screen = Screen.result;
      } else {
        current++;
        choice = answers[current];
      }
    });
  }

  void openLesson(int index) {
    if (index > completedLessons) return;
    setState(() {
      lessonIndex = index;
      screen = Screen.conceptLesson;
    });
  }

  void finishLesson() {
    setState(() {
      if (lessonIndex == completedLessons) completedLessons++;
      screen = Screen.home;
      selectedTab = 1;
    });
  }

  void openReview(String concept) {
    const lessonForConcept = {'변수와 자료형': 1, '조건문': 5, '반복문': 6, '리스트 인덱싱': 8};
    final index = lessonForConcept[concept];
    if (index == null) return;
    setState(() {
      lessonIndex = index;
      screen = Screen.reviewLesson;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: switch (screen) {
            Screen.home => home(),
            Screen.quiz => quiz(),
            Screen.result => result(),
            Screen.conceptLesson => ConceptLessonPage(
              key: ValueKey('concept-lesson-$lessonIndex'),
              lessonIndex: lessonIndex,
              onClose: () => setState(() => screen = Screen.home),
              onComplete: finishLesson,
            ),
            Screen.reviewLesson => ConceptLessonPage(
              key: ValueKey('review-lesson-$lessonIndex'),
              lessonIndex: lessonIndex,
              isReview: true,
              onClose: () => setState(() => screen = Screen.home),
              onComplete: () => setState(() {
                screen = Screen.home;
                selectedTab = 2;
              }),
            ),
          },
        ),
      ),
    ),
  );

  Widget home() => Column(
    children: [
      Expanded(
        child: selectedTab == 0
            ? HomeDashboard(
                level: 1,
                xp: complete ? score * 20 : 0,
                streak: complete ? 1 : 0,
                coins: complete ? score * 5 : 0,
                answeredCount: answers.where((answer) => answer != null).length,
                totalQuestions: questions.length,
                missedConcepts: missed,
                completed: complete,
                onQuestTap: start,
              )
            : selectedTab == 1
            ? LearningPathView(
                completedCount: completedLessons,
                onLessonTap: openLesson,
              )
            : selectedTab == 2
            ? ReviewDashboard(
                concepts: missed.toSet().toList(),
                onStart: openReview,
              )
            : tabPlaceholder(),
      ),
      HomeNavigationBar(
        selectedIndex: selectedTab,
        onSelected: (index) => setState(() => selectedTab = index),
      ),
    ],
  );

  Widget tabPlaceholder() {
    const names = ['홈', '경로', '복습', '통계', '내 정보'];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.construction_rounded,
              color: Palette.lightBlue,
              size: 40,
            ),
            const SizedBox(height: 16),
            Text(
              names[selectedTab],
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '이 화면은 다음 단계에서 만나요.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget quiz() {
    final question = questions[current];
    final correct = answers[current] == question.answer;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 24, 8),
          child: Row(
            children: [
              IconButton(
                tooltip: '홈으로 돌아가기',
                onPressed: () => setState(() => screen = Screen.home),
                icon: const Icon(Icons.close_rounded, color: Palette.white),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '문제 ${current + 1} / ${questions.length}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (current + 1) / questions.length,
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
                eyebrow(question.concept),
                const SizedBox(height: 12),
                Text(
                  '다음 코드의 출력 결과는 무엇인가요?',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 24),
                panel(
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
                  option(question, i),
                  const SizedBox(height: 10),
                ],
                if (submitted) ...[
                  const SizedBox(height: 12),
                  panel(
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
                                correct ? '정답이에요!' : '다시 살펴볼 개념이에요',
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
          child: button(
            submitted ? 'next-question' : 'submit-answer',
            submitted
                ? current == questions.length - 1
                      ? '결과 보기'
                      : '다음 문제'
                : '답안 제출',
            submitted
                ? next
                : choice == null
                ? null
                : submit,
          ),
        ),
      ],
    );
  }

  Widget option(Question question, int index) {
    final selected = choice == index;
    final right = submitted && index == question.answer;
    final wrong = submitted && selected && !right;
    return Semantics(
      button: true,
      selected: selected,
      enabled: !submitted,
      child: InkWell(
        key: ValueKey('option-$index'),
        onTap: submitted ? null : () => setState(() => choice = index),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: selected || right ? Palette.elevated : Palette.surface,
            border: Border.all(
              color: right
                  ? Palette.green
                  : wrong
                  ? Palette.pink
                  : selected
                  ? Palette.blue
                  : Palette.border,
              width: selected || right ? 2 : 1,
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

  Widget result() => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.emoji_events_rounded, size: 52, color: Palette.amber),
        const SizedBox(height: 24),
        eyebrow('QUEST COMPLETE'),
        const SizedBox(height: 12),
        Text('오늘의 퀘스트 완료!', style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 8),
        Text(
          '끝까지 풀었어요. 오늘 배운 개념을 확인해 보세요.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 28),
        panel(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('정답 수', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              Text(
                '$score/${questions.length}',
                key: const ValueKey('result-score'),
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Palette.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '정답률 ${(score / questions.length * 100).round()}%',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        panel(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    missed.isEmpty
                        ? Icons.check_circle_outline
                        : Icons.auto_stories_outlined,
                    color: missed.isEmpty ? Palette.green : Palette.amber,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      missed.isEmpty ? '모든 개념을 맞혔어요' : '다시 살펴볼 개념',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                missed.isEmpty
                    ? '좋아요! 오늘의 Python 기초를 잘 이해했어요.'
                    : missed.join(' · '),
                key: const ValueKey('missed-concepts'),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        button('back-home', '홈으로', () => setState(() => screen = Screen.home)),
      ],
    ),
  );

  Widget eyebrow(String text) => Text(
    text,
    style: const TextStyle(
      color: Palette.lightBlue,
      fontSize: 12,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.2,
    ),
  );

  Widget panel(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Palette.surface,
      border: Border.all(color: Palette.border),
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );

  Widget button(String key, String label, VoidCallback? onPressed) => SizedBox(
    key: ValueKey(key),
    width: double.infinity,
    height: 52,
    child: FilledButton(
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
