import 'package:material_ui/material_ui.dart';

import 'palette.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    super.key,
    required this.level,
    required this.xp,
    required this.streak,
    required this.coins,
    required this.answeredCount,
    required this.totalQuestions,
    required this.missedConcepts,
    required this.completed,
    required this.onQuestTap,
  });

  final int level;
  final int xp;
  final int streak;
  final int coins;
  final int answeredCount;
  final int totalQuestions;
  final List<String> missedConcepts;
  final bool completed;
  final VoidCallback onQuestTap;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 360;
    return SingleChildScrollView(
      key: const ValueKey('home-scroll'),
      padding: EdgeInsets.fromLTRB(narrow ? 16 : 24, 24, narrow ? 16 : 24, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _greeting(context),
          const SizedBox(height: 26),
          _levelCard(context),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _statCard(
                  Icons.local_fire_department_rounded,
                  '$streak일 연속',
                  '연속 학습',
                  Palette.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  Icons.toll_rounded,
                  '$coins 코인',
                  '보유 코인',
                  Palette.lightBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _questCard(context),
          const SizedBox(height: 24),
          _weakConceptCard(context),
        ],
      ),
    );
  }

  Widget _greeting(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI DAILY QUEST',
              style: TextStyle(
                color: Palette.lightBlue,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 12),
            Text('좋은 하루예요!', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 4),
            Text(
              '오늘도 조금씩 성장해요.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      const SizedBox(width: 12),
      Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Palette.elevated, Palette.surface],
          ),
          border: Border.all(color: Palette.border),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x662A67CB),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(
          Icons.auto_awesome_rounded,
          color: Palette.lightBlue,
          size: 22,
        ),
      ),
    ],
  );

  Widget _levelCard(BuildContext context) => _depthCard(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _iconTile(Icons.terminal_rounded, Palette.lightBlue),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '현재 레벨',
                    style: TextStyle(color: Palette.muted, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Lv. $level  코드 탐험가',
                    style: const TextStyle(
                      color: Palette.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '$xp / 100 XP',
              key: const ValueKey('home-xp'),
              style: const TextStyle(
                color: Palette.lightBlue,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _progress(xp / 100, Palette.blue),
        const SizedBox(height: 9),
        Text(
          '다음 레벨까지 ${100 - xp} XP',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    ),
  );

  Widget _statCard(IconData icon, String value, String label, Color accent) =>
      _depthCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            _iconTile(icon, accent, size: 35),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: const TextStyle(color: Palette.muted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _questCard(BuildContext context) {
    final action = completed
        ? '결과 보기'
        : answeredCount > 0
        ? '이어하기'
        : '퀘스트 시작';
    return _depthCard(
      accent: Palette.blue,
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          Positioned(
            right: -38,
            top: -50,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x264D91FF), width: 25),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '오늘의 퀘스트',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    const Icon(Icons.bolt_rounded, color: Palette.lightBlue),
                  ],
                ),
                const SizedBox(height: 15),
                _pill(
                  'PYTHON · 기초 4개념',
                  Palette.lightBlue,
                  const Color(0xFF213B63),
                ),
                const SizedBox(height: 18),
                const Text(
                  '짧게 풀고, 확실하게 익혀요.',
                  style: TextStyle(
                    color: Palette.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '변수 · 조건문 · 반복문 · 리스트',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 19),
                _progress(answeredCount / totalQuestions, Palette.blue),
                const SizedBox(height: 8),
                Text(
                  '$answeredCount / $totalQuestions 문제 완료',
                  key: const ValueKey('quest-progress'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    key: const ValueKey('start-quest'),
                    onPressed: onQuestTap,
                    icon: Icon(
                      completed
                          ? Icons.insights_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(action),
                    style: FilledButton.styleFrom(
                      backgroundColor: Palette.blue,
                      foregroundColor: Palette.bg,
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
      ),
    );
  }

  Widget _weakConceptCard(BuildContext context) {
    final hasMisses = missedConcepts.isNotEmpty;
    return _depthCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconTile(
                Icons.psychology_alt_outlined,
                hasMisses ? Palette.pink : Palette.green,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '내 취약 개념',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasMisses ? '오늘 틀린 개념을 다시 확인해요' : '오늘의 학습을 마치면 분석해 드려요',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (hasMisses)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final concept in missedConcepts)
                  _pill(concept, Palette.pink, const Color(0xFF43273E)),
              ],
            )
          else
            const Text(
              '아직 기록된 오답이 없어요.',
              key: ValueKey('empty-weak-concepts'),
              style: TextStyle(color: Palette.white, fontSize: 15),
            ),
        ],
      ),
    );
  }

  Widget _depthCard({
    required Widget child,
    required EdgeInsets padding,
    Color? accent,
  }) => Container(
    clipBehavior: Clip.antiAlias,
    padding: padding,
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Palette.elevated, Palette.surface],
      ),
      border: Border.all(
        color: accent == null ? Palette.border : const Color(0xFF426CA7),
      ),
      borderRadius: BorderRadius.circular(22),
      boxShadow: const [
        BoxShadow(
          color: Color(0x99030713),
          blurRadius: 26,
          offset: Offset(0, 14),
        ),
        BoxShadow(
          color: Color(0x1A4D91FF),
          blurRadius: 24,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: child,
  );

  Widget _iconTile(IconData icon, Color color, {double size = 40}) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.13),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(icon, color: color, size: 21),
  );

  Widget _pill(String label, Color foreground, Color background) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: foreground,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _progress(double value, Color color) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: LinearProgressIndicator(
      value: value.clamp(0, 1),
      minHeight: 9,
      backgroundColor: Palette.border,
      color: color,
    ),
  );
}

class HomeNavigationBar extends StatelessWidget {
  const HomeNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_rounded,
      Icons.route_rounded,
      Icons.auto_stories_rounded,
      Icons.bar_chart_rounded,
      Icons.person_rounded,
    ];
    const names = ['홈', '경로', '복습', '통계', '내 정보'];
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 7, 8, 4),
      decoration: const BoxDecoration(
        color: Palette.surface,
        border: Border(top: BorderSide(color: Palette.border)),
        boxShadow: [
          BoxShadow(
            color: Color(0x88040819),
            blurRadius: 22,
            offset: Offset(0, -8),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var index = 0; index < names.length; index++)
            Expanded(
              child: Semantics(
                button: true,
                selected: selectedIndex == index,
                child: InkWell(
                  key: ValueKey('nav-$index'),
                  onTap: () => onSelected(index),
                  borderRadius: BorderRadius.circular(12),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 58),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          icons[index],
                          size: 22,
                          color: selectedIndex == index
                              ? Palette.blue
                              : Palette.muted,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          names[index],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: selectedIndex == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: selectedIndex == index
                                ? Palette.lightBlue
                                : Palette.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
