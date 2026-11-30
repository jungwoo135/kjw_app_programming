class LessonQuestion {
  const LessonQuestion(
    this.prompt,
    this.code,
    this.options,
    this.answer,
    this.explanation,
  );

  final String prompt;
  final String code;
  final List<String> options;
  final int answer;
  final String explanation;
}

class ConceptLesson {
  const ConceptLesson(this.title, this.subtitle, this.questions);

  final String title;
  final String subtitle;
  final List<LessonQuestion> questions;
}

const learningChapters = ['Python 첫걸음', '흐름과 자료구조'];

const conceptLessons = <ConceptLesson>[
  ConceptLesson('변수', '값에 이름 붙이기', [
    LessonQuestion(
      'x의 값은 무엇인가요?',
      'x = 3\nx = 5\nprint(x)',
      ['3', '5', '8', '오류'],
      1,
      '변수 x에 5를 다시 대입했으므로 마지막 값은 5예요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'name = "파이썬"\nprint(name)',
      ['name', '파이썬', '문자열', '오류'],
      1,
      'print(name)은 변수 name에 저장된 값을 출력해요.',
    ),
  ]),
  ConceptLesson('자료형', '숫자와 문자열 구별하기', [
    LessonQuestion(
      'value의 자료형은 무엇인가요?',
      'value = 42\nprint(type(value).__name__)',
      ['int', 'str', 'float', 'bool'],
      0,
      '따옴표가 없는 정수 42의 자료형은 int예요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'value = "42"\nprint(type(value).__name__)',
      ['int', 'str', 'float', 'list'],
      1,
      '따옴표로 감싼 42는 숫자가 아닌 문자열이므로 str이에요.',
    ),
  ]),
  ConceptLesson('산술 연산', '계산 순서 이해하기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(2 + 3 * 4)',
      ['20', '14', '24', '9'],
      1,
      '곱셈을 먼저 계산해 2 + 12 = 14예요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(10 // 3)',
      ['3', '3.33', '1', '30'],
      0,
      '//는 나눗셈의 몫을 구하는 연산자예요.',
    ),
  ]),
  ConceptLesson('비교 연산', '참과 거짓 판단하기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(5 > 3)',
      ['True', 'False', '5', '오류'],
      0,
      '5는 3보다 크므로 비교 결과는 True예요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(4 == 5)',
      ['True', 'False', '4', '5'],
      1,
      '==는 두 값이 같은지 비교해요. 4와 5는 달라요.',
    ),
  ]),
  ConceptLesson('논리 연산', '조건을 연결하기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(True and False)',
      ['True', 'False', 'None', '오류'],
      1,
      'and는 두 조건이 모두 참일 때만 True예요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'print(True or False)',
      ['True', 'False', 'None', '오류'],
      0,
      'or는 하나라도 참이면 True예요.',
    ),
  ]),
  ConceptLesson('조건문', '상황에 따라 실행하기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'age = 20\nif age >= 18:\n    print("성인")',
      ['성인', '미성년', '20', '출력 없음'],
      0,
      '20은 18 이상이므로 if 블록이 실행돼요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'x = 2\nif x > 5:\n    print("A")\nelse:\n    print("B")',
      ['A', 'B', '2', '출력 없음'],
      1,
      '2는 5보다 크지 않으므로 else 블록이 실행돼요.',
    ),
  ]),
  ConceptLesson('반복문', '반복 횟수 세기', [
    LessonQuestion(
      '반복은 몇 번 실행되나요?',
      'for i in range(3):\n    print(i)',
      ['2번', '3번', '4번', '무한 반복'],
      1,
      'range(3)은 0, 1, 2를 만들어 세 번 반복해요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'total = 0\nfor i in range(2):\n    total += i\nprint(total)',
      ['0', '1', '2', '3'],
      1,
      'range(2)는 0과 1을 만들고 합은 1이에요.',
    ),
  ]),
  ConceptLesson('리스트', '여러 값을 함께 다루기', [
    LessonQuestion(
      '리스트 길이는 얼마인가요?',
      'items = ["a", "b", "c"]\nprint(len(items))',
      ['2', '3', '4', '0'],
      1,
      '리스트에는 세 요소가 있으므로 길이는 3이에요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'items = [1, 2]\nitems.append(3)\nprint(len(items))',
      ['2', '3', '4', '오류'],
      1,
      'append(3)으로 요소 하나가 추가되어 길이가 3이 돼요.',
    ),
  ]),
  ConceptLesson('리스트 인덱싱', '원하는 요소 찾기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'items = [10, 20, 30]\nprint(items[0])',
      ['10', '20', '30', '오류'],
      0,
      '리스트의 첫 요소는 인덱스 0에 있어요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'items = [10, 20, 30]\nprint(items[-1])',
      ['10', '20', '30', '오류'],
      2,
      '-1은 마지막 요소를 가리켜요.',
    ),
  ]),
  ConceptLesson('함수', '코드를 묶어 재사용하기', [
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'def greet():\n    return "안녕"\nprint(greet())',
      ['greet', '안녕', 'None', '오류'],
      1,
      'greet()의 반환값인 안녕을 출력해요.',
    ),
    LessonQuestion(
      '출력 결과는 무엇인가요?',
      'def double(x):\n    return x * 2\nprint(double(3))',
      ['3', '5', '6', '오류'],
      2,
      '3을 전달하면 3 * 2인 6을 반환해요.',
    ),
  ]),
];
