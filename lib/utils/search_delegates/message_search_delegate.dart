import 'package:flutter/material.dart';

class MessageSearchDelegate extends SearchDelegate {
  @override
  InputDecorationTheme? get searchFieldDecorationTheme => InputDecorationTheme(
    hintStyle: const TextStyle(fontSize: 14),
    border: OutlineInputBorder(borderSide: BorderSide.none),
    contentPadding: const EdgeInsets.all(12),
  );

  @override
  String? get searchFieldLabel => 'Search messages...';

  @override
  TextStyle? get searchFieldStyle => TextStyle(fontSize: 16);

  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(
      icon: const Icon(Icons.clear),
      onPressed: () {
        query = '';
      },
    ),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () {
      close(context, null);
    },
  );

  @override
  Widget buildResults(BuildContext context) =>
      Center(child: Text('Search results for: $query'));

  @override
  Widget buildSuggestions(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: Center(child: Text('Suggestions for: $query')),
  );
}


                          // Padding(
                          //   padding: const EdgeInsets.symmetric(
                          //     horizontal: 16.0,
                          //     vertical: 8.0,
                          //   ),
                          //   child: TextField(
                          //     decoration: InputDecoration(
                          //       filled: true,
                          //       fillColor: Colors.grey.shade200,
                          //       hintText: 'Find your messages faster...',
                          //       hintStyle: const TextStyle(fontSize: 14),
                          //       prefixIcon: const Icon(
                          //         IconsaxPlusLinear.filter_search,
                          //       ),
                          //       border: OutlineInputBorder(
                          //         borderSide: BorderSide.none,
                          //         borderRadius: BorderRadius.circular(24),
                          //       ),
                          //       contentPadding: const EdgeInsets.all(12),
                          //     ),
                          //   ),
                          // ),