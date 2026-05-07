import 'package:flutter/material.dart';
import 'dart:math';

class ScreenRandomQuoteGenerator extends StatefulWidget {
   ScreenRandomQuoteGenerator({super.key});

  @override
  _ScreenRandomQuoteGeneratorState createState() => _ScreenRandomQuoteGeneratorState();
}

class _ScreenRandomQuoteGeneratorState extends State<ScreenRandomQuoteGenerator> {
  final List<String> quotes = [
    "Stay hungry, stay foolish. - Steve Jobs",
    "Be yourself; everyone else is already taken. - Oscar Wilde",
    "Never give up on a dream just because of the time it will take to accomplish it. - Earl Nightingale",
    "Dream big and dare to fail. - Norman Vaughan",
    "The only way to do great work is to love what you do. - Steve Jobs",
    "Innovation distinguishes between a leader and a follower. - Steve Jobs",
    "If you can dream it, you can do it. - Walt Disney",
    "Success is not final, failure is not fatal: it is the courage to continue that counts. - Winston Churchill",
    "What you get by achieving your goals is not as important as what you become by achieving your goals. - Zig Ziglar",
    "Believe you can and you're halfway there. - Theodore Roosevelt",
    "The future belongs to those who believe in the beauty of their dreams. - Eleanor Roosevelt",
    "It does not matter how slowly you go as long as you do not stop. - Confucius",
  ];

  late String currentQuote;
  late String currentAuthor;
  

  final List<List<Color>> gradientColors = [
    [ Color(0xFFff9a9e),  Color(0xFFfecfef)],
    [ Color(0xFFa18cd1),  Color(0xFFfbc2eb)],
    [ Color(0xFF84fab0), Color(0xFF8fd3f4)],
    [ Color(0xFFa1c4fd),  Color(0xFFc2e9fb)],
    [ Color(0xFFffecd2),  Color(0xFFfcb69f)],
    [ Color(0xFFcfd9df),  Color(0xFFe2ebf0)],
    [ Color(0xFFf6d365),  Color(0xFFfda085)],
    [ Color(0xFFfbc2eb),  Color(0xFFa6c1ee)],
  ];

  late List<Color> currentGradient;

  @override
  void initState() {
    super.initState();
    _generateRandomData();
  }

  void _generateRandomData() {
    final random = Random();
    String fullQuote = quotes[random.nextInt(quotes.length)];
    

    int lastDashIndex = fullQuote.lastIndexOf('-');
    if (lastDashIndex != -1) {
      currentQuote = fullQuote.substring(0, lastDashIndex).trim();
      currentAuthor = fullQuote.substring(lastDashIndex + 1).trim();
    } else {
      currentQuote = fullQuote;
      currentAuthor = "Unknown";
    }

    currentGradient = gradientColors[random.nextInt(gradientColors.length)];
  }

  void generateQuote() {
    setState(() {
      _generateRandomData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme:  IconThemeData(color: Colors.black87),
        title:  Text(
          "Inspire Me",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration:  Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: currentGradient,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Spacer(),
                  Icon(
                    Icons.format_quote_rounded,
                    size: 80,
                    color: Colors.black.withOpacity(0.15),
                  ),
                   SizedBox(height: 20),
                  AnimatedSwitcher(
                    duration:  Duration(milliseconds: 600),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin:  Offset(0.0, 0.2),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      key: ValueKey<String>(currentQuote),
                      children: [
                        Text(
                          "\"$currentQuote\"",
                          textAlign: TextAlign.center,
                          style:  TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Colors.black87,
                            height: 1.3,
                          ),
                        ),
                         SizedBox(height: 30),
                        Container(
                          padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "- $currentAuthor",
                            style:  TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                   Spacer(),
                  Padding(
                    padding:  EdgeInsets.only(bottom: 40.0),
                    child: InkWell(
                      onTap: generateQuote,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding:  EdgeInsets.symmetric(vertical: 18, horizontal: 40),
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset:  Offset(0, 10),
                            ),
                          ],
                        ),
                        child:  Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                            SizedBox(width: 12),
                            Text(
                              "New Quote",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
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