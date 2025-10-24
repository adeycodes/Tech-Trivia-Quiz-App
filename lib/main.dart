import 'package:flutter/material.dart';
import 'dart:async';

// ==============================
// 🚀 MAIN APP ENTRY POINT
// ==============================
void main() {
  runApp(const TechTriviaApp());
}

// ==============================
// 🎯 QUIZ QUESTION MODEL
// ==============================
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

// ==============================
// 🎨 APP COLORS
// ==============================
class AppColors {
  static const primary = Color(0xFF7B4397);
  static const secondary = Color(0xFFDC2673);
  static const background = Color(0xFFF5F5F5);
  static const cardBackground = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF666666);
}

// ==============================
// 🏁 APP ROOT
// ==============================
class TechTriviaApp extends StatelessWidget {
  const TechTriviaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tech Trivia Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==============================
// 🏠 HOME SCREEN
// ==============================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _slideAnimation =
        Tween(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.quiz, size: 100, color: AppColors.primary),
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome to Tech Trivia!',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Test your knowledge of technology, programming, and innovation. Are you ready?',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const EducationScreen()),
                      );
                    },
                    child: const Text(
                      'Start Learning',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==============================
// 📘 EDUCATION SCREEN
// ==============================
class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn Before You Play'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const SingleChildScrollView(
                    child: Text(
                      '''
💡 *Quick Tech Overview*

Technology powers everything we do — from apps and websites to AI tools and IoT.

Here are a few fundamentals:

• **HTML** – Builds web structure  
• **CSS** – Adds design & color  
• **JavaScript** – Makes it interactive  
• **APIs** – Connect apps & services  
• **Flutter** – Builds cross-platform apps  
• **Databases** – Store your data (SQL, MongoDB)  
• **Git** – Helps manage code changes  

Now that you know the basics — let’s test your tech knowledge!
                      ''',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textPrimary,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const QuizHomePage()),
                  );
                },
                child: const Text(
                  'Take the Quiz',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// 🧠 QUIZ PAGE (with timer)
// ==============================
class QuizHomePage extends StatefulWidget {
  const QuizHomePage({super.key});

  @override
  State<QuizHomePage> createState() => _QuizHomePageState();
}

class _QuizHomePageState extends State<QuizHomePage> {
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;
  List<int?> userAnswers = List.filled(10, null);
  Timer? questionTimer;
  int timeRemaining = 20;

  final List<QuizQuestion> questions = [
    QuizQuestion(
      question: "What does HTML stand for?",
      options: [
        "Hyper Text Markup Language",
        "High Tech Modern Language",
        "Home Tool Markup Language",
        "Hyperlinks and Text Markup Language"
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: "Which programming language is known as the 'language of the web'?",
      options: ["Python", "JavaScript", "Java", "C++"],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      question: "What does CSS stand for?",
      options: [
        "Creative Style Sheets",
        "Cascading Style Sheets",
        "Computer Style Sheets",
        "Colorful Style Sheets"
      ],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      question: "Which company developed React?",
      options: ["Google", "Microsoft", "Facebook (Meta)", "Apple"],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      question: "What is Flutter primarily used for?",
      options: [
        "Backend Development",
        "Database Management",
        "Cross-platform Mobile App Development",
        "Game Development"
      ],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      question: "Which of these is NOT a programming language?",
      options: ["Python", "HTML", "Java", "C#"],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      question: "What does API stand for?",
      options: [
        "Application Programming Interface",
        "Automated Program Integration",
        "Advanced Programming Instructions",
        "Application Process Integration"
      ],
      correctAnswerIndex: 0,
    ),
    QuizQuestion(
      question: "Which version control system is most widely used?",
      options: ["SVN", "Mercurial", "Git", "CVS"],
      correctAnswerIndex: 2,
    ),
    QuizQuestion(
      question: "What is the primary language for Android development?",
      options: ["Swift", "Kotlin", "Objective-C", "Ruby"],
      correctAnswerIndex: 1,
    ),
    QuizQuestion(
      question: "Which database is NoSQL?",
      options: ["MySQL", "PostgreSQL", "MongoDB", "SQLite"],
      correctAnswerIndex: 2,
    ),
  ];

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timeRemaining = 20;
    questionTimer?.cancel();
    questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeRemaining > 0) {
        setState(() => timeRemaining--);
      } else {
        timer.cancel();
        nextQuestion();
      }
    });
  }

  void selectAnswer(int index) {
    setState(() {
      selectedAnswerIndex = index;
      userAnswers[currentQuestionIndex] = index;
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswerIndex = userAnswers[currentQuestionIndex];
      });
      startTimer();
    } else {
      questionTimer?.cancel();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ResultsPage(questions: questions, userAnswers: userAnswers),
        ),
      );
    }
  }

  @override
  void dispose() {
    questionTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[currentQuestionIndex];
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Timer and header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Q ${currentQuestionIndex + 1}/${questions.length}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: timeRemaining <= 10
                          ? Colors.red.shade100
                          : AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$timeRemaining s',
                      style: TextStyle(
                        color: timeRemaining <= 10
                            ? Colors.red
                            : AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        q.question,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 20),
                      ...List.generate(q.options.length, (i) {
                        final isSelected = selectedAnswerIndex == i;
                        return GestureDetector(
                          onTap: () => selectAnswer(i),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.transparent,
                              ),
                            ),
                            child: Text(
                              q.options[i],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text(
                  currentQuestionIndex == questions.length - 1
                      ? 'Finish'
                      : 'Next',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// 🏆 RESULTS PAGE + REVIEW SCREEN
// ==============================
class ResultsPage extends StatelessWidget {
  final List<QuizQuestion> questions;
  final List<int?> userAnswers;

  const ResultsPage({super.key, required this.questions, required this.userAnswers});

  int calculateScore() {
    int score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i].correctAnswerIndex) score++;
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final score = calculateScore();
    final percent = (score / questions.length * 100).round();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const Text("🎉 Quiz Completed!",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text('Your Score',
                        style: TextStyle(color: Colors.white70, fontSize: 18)),
                    Text(
                      '$score/${questions.length}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 50,
                          fontWeight: FontWeight.bold),
                    ),
                    Text('$percent%',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 20)),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ReviewScreen(
                            questions: questions, userAnswers: userAnswers)),
                  );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30))),
                child: const Text("View Answers",
                    style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================
// 📋 REVIEW SCREEN
// ==============================
class ReviewScreen extends StatelessWidget {
  final List<QuizQuestion> questions;
  final List<int?> userAnswers;

  const ReviewScreen({super.key, required this.questions, required this.userAnswers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Answers'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final q = questions[index];
          final isCorrect = userAnswers[index] == q.correctAnswerIndex;

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Q${index + 1}: ${q.question}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary)),
                  const SizedBox(height: 10),
                  Text(
                    "Your answer: ${userAnswers[index] != null ? q.options[userAnswers[index]!]: 'Unanswered'}",
                    style: TextStyle(
                        color: isCorrect ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "Correct answer: ${q.options[q.correctAnswerIndex]}",
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
