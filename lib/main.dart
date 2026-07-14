import 'package:api_quotes_app/quote_model.dart';
import 'package:api_quotes_app/quote_service.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const QuotesApp());
}

class QuotesApp extends StatelessWidget {
  const QuotesApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Quotes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const QuoteHOmeScreen(title: '',),
    );
  }
}

class QuoteHOmeScreen extends StatefulWidget {
  const QuoteHOmeScreen({super.key, required this.title});

  final String title;

  @override
  State<QuoteHOmeScreen> createState() => _QuoteHOmeScreen();
}

class _QuoteHOmeScreen extends State<QuoteHOmeScreen> {
  final QuoteService _quoteService = QuoteService();
  late Future<Quote> _quoteFuture;

  @override
  void initState() {
    super.initState();
    _quoteFuture = _quoteService.getRandomQuotes();
  }

  void _refreshQuote() {
    setState(() {
      _quoteFuture = _quoteService.getRandomQuotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.teal[100],
          title: Text(
              'Daily Inspiration', style: TextStyle(fontWeight: FontWeight.bold)
          ),

          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: FutureBuilder<Quote>(
              future: _quoteFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '"${snapshot.data!.text}"',
                        style: const TextStyle(
                            fontSize: 24, fontStyle: FontStyle.italic),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '- ${snapshot.data!.author}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  );
                }
                return const Text('No quote found');
              },
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _refreshQuote,
          tooltip: 'Refresh Quote',
          child: const Icon(Icons.refresh),
          backgroundColor: Colors.teal,
        ),
    );
    }
}
