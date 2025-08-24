import 'package:flutter/material.dart';

class MessageSearchResultScreen extends StatefulWidget {
  static const String route = 'search-messages';
  const MessageSearchResultScreen({super.key});

  @override
  State<MessageSearchResultScreen> createState() =>
      _MessageSearchResultScreenState();
}

class _MessageSearchResultScreenState extends State<MessageSearchResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Material(
          color: Colors.white,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 8.0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Hero(
                        tag: 'search-messages',
                        child: Material(
                          type: MaterialType.transparency,
                          child: TextField(
                            autofocus: true,
                            onSubmitted: (value) {
                              Navigator.pop(context);
                            },
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              hintText: 'Start searching...',
                              hintFadeDuration: Duration(milliseconds: 500),
                              hintStyle: const TextStyle(fontSize: 14),
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              contentPadding: const EdgeInsets.all(12),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Close',
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: Center(child: Text('No recent searches'))),
            ],
          ),
        ),
      ),
    );
  }
}
