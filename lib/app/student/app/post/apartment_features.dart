import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';

class ApartmentFeaturesScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const ApartmentFeaturesScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<ApartmentFeaturesScreen> createState() =>
      _ApartmentFeaturesScreenState();
}

class _ApartmentFeaturesScreenState extends State<ApartmentFeaturesScreen> {
  late List<String> selectedFeatures;
  final TextEditingController noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedFeatures = List.from(widget.formData.features);
    noteController.text = widget.formData.extraNote ?? '';
  }

  // Map features to unique icons
  final Map<String, IconData> featureIcons = {
    'Balcony': Icons.balcony,
    'Parking Space': Icons.local_parking,
    'Plaster of Paris (POP)': Icons.format_paint,
    'Water Heater': Icons.water_drop,
    'Compound Generator': Icons.power,
    'Kitchen Cabinet': Icons.kitchen,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Apartment features',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 16),
          Text(
            'Select all that apply',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 16),
          ...[
            'Balcony',
            'Parking Space',
            'Plaster of Paris (POP)',
            'Water Heater',
            'Compound Generator',
            'Kitchen Cabinet',
          ].map(
            (feature) => CheckboxListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              // checkboxShape: CircleBorder(),
              // checkboxScaleFactor: 1.2,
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
                  if (value == true) {
                    selectedFeatures.add(feature);
                  } else {
                    selectedFeatures.remove(feature);
                  }
                });
              },
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: noteController,
            decoration: InputDecoration(
              labelText: 'Extra Note (Optional)',
              border: OutlineInputBorder(),
            ),
            // maxLines: 3,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: widget.onPrev, child: Text('Previous')),
              ElevatedButton(
                onPressed: () {
                  widget.formData.features = selectedFeatures;
                  widget.formData.extraNote = noteController.text;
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
