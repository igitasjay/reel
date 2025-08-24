import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';

class FinalStepsScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const FinalStepsScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<FinalStepsScreen> createState() => _FinalStepsScreenState();
}

class _FinalStepsScreenState extends State<FinalStepsScreen> {
  final apartmentNameController = TextEditingController();
  final locationController = TextEditingController();
  final landmarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    apartmentNameController.text = widget.formData.apartmentName ?? '';
    locationController.text = widget.formData.location ?? '';
    landmarkController.text = widget.formData.landmark ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Final Steps', style: Theme.of(context).textTheme.headlineSmall),
          SizedBox(height: 6),
          Text(
            'Don\'t worry, this information is made available to only people who request for a reservation.',
          ),
          SizedBox(height: 16),
          TextField(
            controller: apartmentNameController,
            decoration: InputDecoration(
              labelText: 'Apartment Name',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: locationController,
            decoration: InputDecoration(
              labelText: 'Address',
              border: OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(Icons.location_on),
                onPressed: () {
                  // Placeholder for location services
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Location services not implemented'),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 4),
          Text(
            'If you\'re there right now, please turn on your location and click the location icon on the location text field so that we can help you fill this one.',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
          ),
          SizedBox(height: 16),
          TextField(
            controller: landmarkController,
            decoration: InputDecoration(
              labelText: 'Nearest Landmark',
              border: OutlineInputBorder(),
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: widget.onPrev, child: Text('Previous')),
              ElevatedButton(
                onPressed: () {
                  if (apartmentNameController.text.isNotEmpty &&
                      locationController.text.isNotEmpty &&
                      landmarkController.text.isNotEmpty) {
                    widget.formData.apartmentName =
                        apartmentNameController.text;
                    widget.formData.location = locationController.text;
                    widget.formData.landmark = landmarkController.text;
                    widget.onNext();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please complete all fields')),
                    );
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
