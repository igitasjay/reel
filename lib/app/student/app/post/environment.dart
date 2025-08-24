import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';

class EnvironmentScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const EnvironmentScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<EnvironmentScreen> createState() => _EnvironmentScreenState();
}

class _EnvironmentScreenState extends State<EnvironmentScreen> {
  late List<String> selectedFeatures;

  @override
  void initState() {
    super.initState();
    selectedFeatures = List.from(widget.formData.neighborhoodFeatures);
  }

  final Map<String, IconData> featureIcons = {
    'Nearby Supermarket/Mall': Icons.local_grocery_store,
    'Pharmacy Closeby': Icons.medical_services,
    'Estate Apartment': Icons.home,
    'Street Light': Icons.lightbulb,
    'Nearby School': Icons.school,
    'Nearby Hospital/Clinic': Icons.local_hospital,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Neighborhood features',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 16),
          Text(
            'Select notable features of your neighborhood (not more than 3)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 16),
          ...[
            'Nearby Supermarket/Mall',
            'Pharmacy Closeby',
            'Estate Apartment',
            'Street Light',
            'Nearby School',
            'Nearby Hospital/Clinic',
          ].map(
            (feature) => CheckboxListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              title: Row(
                children: [
                  Icon(featureIcons[feature], size: 24),
                  SizedBox(width: 8),
                  Text(feature),
                ],
              ),
              value: selectedFeatures.contains(feature),
              onChanged: (value) {
                setState(() {
                  if (value == true && selectedFeatures.length < 3) {
                    selectedFeatures.add(feature);
                  } else if (value == false) {
                    selectedFeatures.remove(feature);
                  }
                });
              },
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: widget.onPrev, child: Text('Previous')),
              ElevatedButton(
                onPressed: () {
                  widget.formData.neighborhoodFeatures = selectedFeatures;
                  widget.onNext();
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
