import 'package:flutter/material.dart';

void main() {
  runApp(const CodePlagiarismApp());
}

class CodePlagiarismApp extends StatelessWidget {
  const CodePlagiarismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Code Plagiarism Detector',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F8FA), // Light grey/blue background
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Plagiarism Detector"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 1200),
            child: CodeComparisonCard(),
          ),
        ),
      ),
    );
  }
}

class CodeComparisonCard extends StatelessWidget {
  const CodeComparisonCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          const Text(
            "Code Input",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3748),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Paste or type your code snippets below to compare",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF718096),
            ),
          ),
          const SizedBox(height: 24),

          // Responsive Layout (Side-by-side on Web/Desktop, Stacked on Mobile)
          LayoutBuilder(
            builder: (context, constraints) {
              // If width is greater than 800, show side-by-side (Row)
              // Otherwise show stacked (Column)
              if (constraints.maxWidth > 800) {
                return const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: CodeSnippetInput(title: "Code Snippet 1")),
                    SizedBox(width: 24),
                    Expanded(child: CodeSnippetInput(title: "Code Snippet 2")),
                  ],
                );
              } else {
                return const Column(
                  children: [
                    CodeSnippetInput(title: "Code Snippet 1"),
                    SizedBox(height: 24),
                    CodeSnippetInput(title: "Code Snippet 2"),
                  ],
                );
              }
            },
          ),
          
          const SizedBox(height: 24),
          // Action Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Connect this to your Python backend (Classification.py)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Comparing Snippets...")),
                );
              },
              icon: const Icon(Icons.compare_arrows, color: Colors.white,),
              label: const Text("Compare Code", style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3182CE), // Matches the blue in your image hints
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class CodeSnippetInput extends StatefulWidget {
  final String title;

  const CodeSnippetInput({super.key, required this.title});

  @override
  State<CodeSnippetInput> createState() => _CodeSnippetInputState();
}

class _CodeSnippetInputState extends State<CodeSnippetInput> {
  final TextEditingController _controller = TextEditingController();
  int _lineCount = 1;
  int _charCount = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateCounts);
  }

  void _updateCounts() {
    setState(() {
      _charCount = _controller.text.length;
      if (_controller.text.isEmpty) {
        _lineCount = 1;
      } else {
        _lineCount = _controller.text.split('\n').length;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFC), // Very light blue/grey bg
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Widget Header
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.code, size: 16, color: Color(0xFF4A5568)),
                const SizedBox(width: 8),
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4A5568),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          
          // Text Input Area
          Container(
            color: Colors.white,
            height: 300, // Fixed height similar to screenshot
            child: TextField(
              controller: _controller,
              maxLines: null, // Allows unlimited lines
              expands: true,
              keyboardType: TextInputType.multiline,
              style: const TextStyle(fontFamily: 'Courier', fontSize: 14), // Monospace font for code
              decoration: InputDecoration(
                hintText: "Paste your ${widget.title.toLowerCase()} here...",
                hintStyle: const TextStyle(color: Colors.black26),
                contentPadding: const EdgeInsets.all(16),
                border: InputBorder.none,
              ),
            ),
          ),
          
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          
          // Footer Counters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$_lineCount lines",
                  style: const TextStyle(fontSize: 12, color: Color(0xFF718096)),
                ),
                Text(
                  "$_charCount characters",
                  style: const TextStyle(fontSize: 12, color: Color(0xFF718096)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}