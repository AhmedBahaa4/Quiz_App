import 'package:flutter/material.dart';
import 'package:one_jj/AnswerItem/answer.dart';
import 'package:one_jj/models/qustion_item_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  int qustioninsdex = 0;
  int totalscore = 0;

  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 600), vsync: this);
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  void goToNextQuestion() {
    setState(() {
      totalscore += 10;
      qustioninsdex += 1;
      _controller.reset();
      _controller.forward();
    });
    debugPrint("Total Score: $totalscore");
  }

  void restartQuiz() {
    setState(() {
      totalscore = 0;
      qustioninsdex = 0;
      _controller.reset();
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool showTotalScore = qustioninsdex >= qustions.length;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFB2C9FF), Color(0xFFECEFFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: FadeTransition(
                opacity: _fadeIn,
                child: !showTotalScore
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 30),
                          Text(
                            'Question ${qustioninsdex + 1} of ${qustions.length}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: (qustioninsdex + 1) / qustions.length,
                            backgroundColor: Colors.white,
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF517BD2)),
                          ),
                          const SizedBox(height: 30),
                          Expanded(
                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      qustions[qustioninsdex].title,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 22.0,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2A3A66),
                                      ),
                                    ),
                                    const SizedBox(height: 30),
                                    ...qustions[qustioninsdex].avilableAnswer.map(
                                      (answermap) => AnswerItem(
                                        answermap: answermap,
                                        qustionindexchangecollback: goToNextQuestion,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.emoji_events, size: 100, color: Colors.orangeAccent),
                          const SizedBox(height: 20),
                          Text(
                            'You Scored $totalscore!',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2A3A66),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Well done 👏',
                            style: TextStyle(fontSize: 22, color: Colors.black54),
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton.icon(
                            onPressed: restartQuiz,
                            icon: const Icon(Icons.replay),
                            label: const Text('Try Again'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF517BD2),
                              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
