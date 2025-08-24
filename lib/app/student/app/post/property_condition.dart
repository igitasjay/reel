import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class PropertyConditionScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const PropertyConditionScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<PropertyConditionScreen> createState() =>
      _PropertyConditionScreenState();
}

class _PropertyConditionScreenState extends State<PropertyConditionScreen> {
  double? lightRating;
  double? waterRating;
  double? distanceRating;

  final lightTooltips = [
    'Less than 2 hours',
    '3 to 4 hours',
    '5 to 8 hours',
    '9 to 12 hours',
    'Over 12 hours',
  ];
  final waterTooltips = [
    'Poor water supply',
    'Occasional water supply',
    'Moderate water supply',
    'Good water supply',
    'Excellent water supply',
  ];
  final distanceTooltips = [
    'Very far (>15 min walk)',
    'Far (10 min walk)',
    'Near (<10 min walk)',
    'Very near (about 5 min walk)',
    'Along the road',
  ];

  @override
  void initState() {
    super.initState();
    lightRating = widget.formData.lightRating?.toDouble();
    waterRating = widget.formData.waterRating?.toDouble();
    distanceRating = widget.formData.distanceRating?.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rate your apartment',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 16),
          Text(
            'Light availability',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          RatingBar.builder(
            initialRating: lightRating ?? 0,
            minRating: 1,
            itemCount: 5,
            itemBuilder:
                (context, index) => Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) {
              setState(() {
                lightRating = rating;
              });
            },
            itemSize: 30,
          ),
          SizedBox(height: 8),
          Text(
            lightRating != null ? lightTooltips[lightRating!.toInt() - 1] : '',
          ),
          SizedBox(height: 16),
          Text('Water supply', style: Theme.of(context).textTheme.titleMedium),
          RatingBar.builder(
            initialRating: waterRating ?? 0,
            minRating: 1,
            itemCount: 5,
            itemBuilder:
                (context, index) => Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) {
              setState(() {
                waterRating = rating;
              });
            },
            itemSize: 30,
          ),
          SizedBox(height: 8),
          Text(
            waterRating != null ? waterTooltips[waterRating!.toInt() - 1] : '',
          ),
          SizedBox(height: 16),
          Text(
            'Distance from road',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          RatingBar.builder(
            initialRating: distanceRating ?? 0,
            minRating: 1,
            itemCount: 5,
            itemBuilder:
                (context, index) => Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) {
              setState(() {
                distanceRating = rating;
              });
            },
            itemSize: 30,
          ),
          SizedBox(height: 8),
          Text(
            distanceRating != null
                ? distanceTooltips[distanceRating!.toInt() - 1]
                : '',
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: widget.onPrev, child: Text('Previous')),
              ElevatedButton(
                onPressed: () {
                  if (lightRating != null &&
                      waterRating != null &&
                      distanceRating != null) {
                    widget.formData.lightRating = lightRating!.toInt();
                    widget.formData.waterRating = waterRating!.toInt();
                    widget.formData.distanceRating = distanceRating!.toInt();
                    widget.onNext();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please complete all ratings')),
                    );
                  }
                },
                child: Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
