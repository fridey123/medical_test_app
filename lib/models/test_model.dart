class MedicalTest {
  final String title;
  final List<Question> questions;
  final List<ResultRange> resultRanges;
// Структура впоросов и ответов
  MedicalTest({
    required this.title,
    required this.questions,
    required this.resultRanges,
  });

  ResultRange getResult(int score) {
    for (var range in resultRanges) {
      if (score >= range.minScore && score <= range.maxScore) {
        return range;
      }
    }
    return resultRanges.last;
  }
}

class Question {
  final String text;
  final List<Answer> answers;

  Question({
    required this.text,
    required this.answers,
  });
}

class Answer {
  final String text;
  final int score;

  Answer({
    required this.text,
    required this.score,
  });
}

class ResultRange {
  final int minScore;
  final int maxScore;
  final String level;
  final String description;
  final String recommendation;

  ResultRange({
    required this.minScore,
    required this.maxScore,
    required this.level,
    required this.description,
    required this.recommendation,
  });
}

class TestData {
  static MedicalTest depressionTest = MedicalTest(
    title: 'Тест на депрессию',
    questions: [
      Question(
        text: 'Как часто вы чувствуете грусть или подавленность?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Потеряли ли вы интерес к вещам, которые раньше приносили удовольствие?',
        answers: [
          Answer(text: 'Совсем нет', score: 0),
          Answer(text: 'Слегка', score: 1),
          Answer(text: 'Умеренно', score: 2),
          Answer(text: 'Значительно', score: 3),
          Answer(text: 'Полностью', score: 4),
        ],
      ),
      Question(
        text: 'Как у вас обстоят дела со сном?',
        answers: [
          Answer(text: 'Отлично', score: 0),
          Answer(text: 'Небольшие проблемы', score: 1),
          Answer(text: 'Умеренные проблемы', score: 2),
          Answer(text: 'Серьезные проблемы', score: 3),
          Answer(text: 'Очень серьезные проблемы', score: 4),
        ],
      ),
      Question(
        text: 'Чувствуете ли вы усталость или недостаток энергии?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Как часто вы испытываете трудности с концентрацией?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
    ],
    resultRanges: [
      ResultRange(
        minScore: 0,
        maxScore: 4,
        level: 'Нормальное состояние',
        description: 'У вас нет признаков депрессии.',
        recommendation: 'Продолжайте вести здоровый образ жизни и следить за своим эмоциональным состоянием.',
      ),
      ResultRange(
        minScore: 5,
        maxScore: 9,
        level: 'Легкая депрессия',
        description: 'У вас наблюдаются легкие признаки депрессии.',
        recommendation: 'Рекомендуется больше отдыхать, заниматься любимым делом и общаться с близкими.',
      ),
      ResultRange(
        minScore: 10,
        maxScore: 14,
        level: 'Умеренная депрессия',
        description: 'У вас умеренная степень депрессии.',
        recommendation: 'Рекомендуется обратиться к психологу для консультации.',
      ),
      ResultRange(
        minScore: 15,
        maxScore: 20,
        level: 'Тяжелая депрессия',
        description: 'У вас наблюдаются серьезные признаки депрессии.',
        recommendation: 'Настоятельно рекомендуется обратиться к психиатру или психотерапевту.',
      ),
    ],
  );

  static MedicalTest anxietyTest = MedicalTest(
    title: 'Тест на тревожность',
    questions: [
      Question(
        text: 'Как часто вы чувствуете беспокойство или нервозность?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Бывает ли у вас учащенное сердцебиение без причины?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Трудно ли вам расслабиться?',
        answers: [
          Answer(text: 'Совсем нет', score: 0),
          Answer(text: 'Немного', score: 1),
          Answer(text: 'Умеренно', score: 2),
          Answer(text: 'Очень трудно', score: 3),
          Answer(text: 'Невозможно', score: 4),
        ],
      ),
      Question(
        text: 'Как часто вы избегаете социальных ситуаций?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Бывают ли у вас панические атаки?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Очень редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Очень часто', score: 4),
        ],
      ),
    ],
    resultRanges: [
      ResultRange(
        minScore: 0,
        maxScore: 4,
        level: 'Низкая тревожность',
        description: 'Уровень тревожности в норме.',
        recommendation: 'Продолжайте использовать техники релаксации для поддержания баланса.',
      ),
      ResultRange(
        minScore: 5,
        maxScore: 9,
        level: 'Умеренная тревожность',
        description: 'У вас умеренный уровень тревожности.',
        recommendation: 'Попробуйте медитацию, дыхательные упражнения или спорт.',
      ),
      ResultRange(
        minScore: 10,
        maxScore: 14,
        level: 'Высокая тревожность',
        description: 'У вас высокий уровень тревожности.',
        recommendation: 'Рекомендуется консультация психолога для работы с тревогой.',
      ),
      ResultRange(
        minScore: 15,
        maxScore: 20,
        level: 'Очень высокая тревожность',
        description: 'У вас очень высокий уровень тревожности.',
        recommendation: 'Необходимо обратиться к специалисту для диагностики тревожного расстройства.',
      ),
    ],
  );

  static MedicalTest fatigueTest = MedicalTest(
    title: 'Тест на усталость',
    questions: [
      Question(
        text: 'Как часто вы чувствуете усталость, даже после сна?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Трудно ли вам выполнять повседневные задачи?',
        answers: [
          Answer(text: 'Легко', score: 0),
          Answer(text: 'Небольшие трудности', score: 1),
          Answer(text: 'Умеренные трудности', score: 2),
          Answer(text: 'Серьезные трудности', score: 3),
          Answer(text: 'Невозможно', score: 4),
        ],
      ),
      Question(
        text: 'Как часто вы чувствуете мышечную слабость?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Всегда', score: 4),
        ],
      ),
      Question(
        text: 'Влияет ли усталость на вашу работоспособность?',
        answers: [
          Answer(text: 'Совсем нет', score: 0),
          Answer(text: 'Немного', score: 1),
          Answer(text: 'Умеренно', score: 2),
          Answer(text: 'Сильно', score: 3),
          Answer(text: 'Очень сильно', score: 4),
        ],
      ),
      Question(
        text: 'Как часто у вас бывают головные боли?',
        answers: [
          Answer(text: 'Никогда', score: 0),
          Answer(text: 'Редко', score: 1),
          Answer(text: 'Иногда', score: 2),
          Answer(text: 'Часто', score: 3),
          Answer(text: 'Очень часто', score: 4),
        ],
      ),
    ],
    resultRanges: [
      ResultRange(
        minScore: 0,
        maxScore: 4,
        level: 'Нормальный уровень энергии',
        description: 'Ваш уровень энергии в норме.',
        recommendation: 'Поддерживайте здоровый режим сна и питания.',
      ),
      ResultRange(
        minScore: 5,
        maxScore: 9,
        level: 'Легкая усталость',
        description: 'У вас легкая степень усталости.',
        recommendation: 'Больше отдыхайте, гуляйте на свежем воздухе и пейте воду.',
      ),
      ResultRange(
        minScore: 10,
        maxScore: 14,
        level: 'Умеренная усталость',
        description: 'У вас умеренная хроническая усталость.',
        recommendation: 'Проверьте уровень витаминов, нормализуйте сон и питание.',
      ),
      ResultRange(
        minScore: 15,
        maxScore: 20,
        level: 'Тяжелая усталость',
        description: 'У вас серьезная хроническая усталость.',
        recommendation: 'Обратитесь к врачу для комплексного обследования.',
      ),
    ],
  );
}