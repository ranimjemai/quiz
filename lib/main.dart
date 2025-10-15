import 'package:flutter/material.dart';

void main() {
  runApp(QuizApp());
}

class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool isQuizCompleted = false;

  final List<Map<String, Object>> questions = [
    {
      'question': 'Quelle est la planète la plus proche du Soleil ?',
      'answers': ['Venus', 'Terre', 'Mercure', 'Mars'],
      'correctAnswer': 'Mercure'
    },
    {
      'question': 'Combien de continents y a-t-il sur Terre ?',
      'answers': ['5', '6', '7', '8'],
      'correctAnswer': '7'
    },
    {
      'question': 'Quel est le plus grand animal du monde ?',
      'answers': ['Éléphant', 'Requin blanc', 'Baleine bleue', 'Girafe'],
      'correctAnswer': 'Baleine bleue'
    },
    {
      'question': 'Quelle est la capitale de l’Italie ?',
      'answers': ['Madrid', 'Rome', 'Paris', 'Athènes'],
      'correctAnswer': 'Rome'
    },
    {
      'question': 'Qui a peint la Joconde ?',
      'answers': ['Van Gogh', 'Leonard de Vinci', 'Picasso', 'Monet'],
      'correctAnswer': 'Leonard de Vinci'
    },
    {
      'question': 'Quel est le plus grand océan du monde ?',
      'answers': [
        'Océan Atlantique',
        'Océan Indien',
        'Océan Arctique',
        'Océan Pacifique'
      ],
      'correctAnswer': 'Océan Pacifique'
    },
    {
      'question': 'Qui a découvert la gravité ?',
      'answers': [
        'Albert Einstein',
        'Isaac Newton',
        'Galilée',
        'Charles Darwin'
      ],
      'correctAnswer': 'Isaac Newton'
    },
    {
      'question': 'Combien de joueurs dans une équipe de football ?',
      'answers': ['9', '10', '11', '12'],
      'correctAnswer': '11'
    },
    {
      'question': 'Quelle est la langue la plus parlée au monde ?',
      'answers': ['Anglais', 'Français', 'Chinois mandarin', 'Espagnol'],
      'correctAnswer': 'Chinois mandarin'
    },
    {
      'question': 'Quel est le plus grand désert du monde ?',
      'answers': ['Sahara', 'Gobi', 'Kalahari', 'Antarctique'],
      'correctAnswer': 'Antarctique'
    },
  ];

  void validateAnswer(String selectedAnswer) {
    String correctAnswer =
        questions[currentQuestionIndex]['correctAnswer'] as String;

    if (selectedAnswer == correctAnswer) {
      setState(() {
        score++;
      });
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      setState(() {
        isQuizCompleted = true;
      });
    }
  }

  void resetQuiz() {
    setState(() {
      score = 0;
      currentQuestionIndex = 0;
      isQuizCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz App'),
        centerTitle: true,
      ),
      body: isQuizCompleted
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Votre Score : $score / ${questions.length}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: resetQuiz,
                    child: Text('Recommencer le quiz'),
                  ),
                ],
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Question ${currentQuestionIndex + 1}/${questions.length}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    questions[currentQuestionIndex]['question'] as String,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                ...(questions[currentQuestionIndex]['answers'] as List<String>)
                    .map((answer) {
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: ElevatedButton(
                      onPressed: () => validateAnswer(answer),
                      child: Text(answer),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
    );
  }
}
