import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  // Sample review data
  final List<Map<String, dynamic>> reviews = const [
    {
      'author': 'John Doe',
      'rating': 4.5,
      'comment':
          'Great service! The agents were very professional and helped us find our dream home quickly.',
      'date': '2025-04-15',
    },
    {
      'author': 'Jane Smith',
      'rating': 4.0,
      'comment':
          'Good experience overall. The process was smooth, though communication could be improved.',
      'date': '2025-03-22',
    },
    {
      'author': 'Mike Johnson',
      'rating': 5.0,
      'comment':
          'Outstanding agency! They went above and beyond to ensure we got the best deal.',
      'date': '2025-02-10',
    },
    {
      'author': 'John Doe',
      'rating': 4.5,
      'comment':
          'Great service! The agents were very professional and helped us find our dream home quickly.',
      'date': '2025-04-15',
    },
    {
      'author': 'Jane Smith',
      'rating': 4.0,
      'comment':
          'Good experience overall. The process was smooth, though communication could be improved.',
      'date': '2025-03-22',
    },
    {
      'author': 'Mike Johnson',
      'rating': 5.0,
      'comment':
          'Outstanding agency! They went above and beyond to ensure we got the best deal.',
      'date': '2025-02-10',
    },
    {
      'author': 'John Doe',
      'rating': 4.5,
      'comment':
          'Great service! The agents were very professional and helped us find our dream home quickly.',
      'date': '2025-04-15',
    },
    {
      'author': 'Jane Smith',
      'rating': 4.0,
      'comment':
          'Good experience overall. The process was smooth, though communication could be improved.',
      'date': '2025-03-22',
    },
    {
      'author': 'Mike Johnson',
      'rating': 5.0,
      'comment':
          'Outstanding agency! They went above and beyond to ensure we got the best deal.',
      'date': '2025-02-10',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CloseButton(),
        centerTitle: true,
        title: const Text('Reviews'),
      ),
      body:
          reviews.isEmpty
              ? const Center(child: Text('No reviews available.'))
              : SafeArea(
                child: ListView.builder(
                  padding: const EdgeInsets.all(20).copyWith(bottom: 42),
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    final review = reviews[index];
                    return FadeInUp(
                      duration: const Duration(milliseconds: 600),
                      delay: Duration(milliseconds: 100 * index),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${index + 1}. ',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      review['author'],
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          review['rating'].toString(),
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                        const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  review['comment'],
                                  style: const TextStyle(fontSize: 12),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Posted on: ${review['date']}',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const Divider(height: 32),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
