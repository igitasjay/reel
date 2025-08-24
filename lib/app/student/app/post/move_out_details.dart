import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';

class MoveOutDetailsScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const MoveOutDetailsScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<MoveOutDetailsScreen> createState() => _MoveOutDetailsScreenState();
}

class _MoveOutDetailsScreenState extends State<MoveOutDetailsScreen> {
  String? _moveOutTimeline;
  final initialRentController = TextEditingController();
  final renewalRentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _moveOutTimeline = widget.formData.moveOutTimeline;
    initialRentController.text = widget.formData.initialRent ?? '';
    renewalRentController.text = widget.formData.renewalRent ?? '';
  }

  void _showTimelineBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder:
          (context) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ).copyWith(bottom: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Move-Out Timeline',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  ...['1-7 days', '8-14 days', '15-30 days'].map(
                    (timeline) => ListTile(
                      title: Text(timeline),
                      onTap: () {
                        setState(() {
                          _moveOutTimeline = timeline;
                        });
                        Navigator.pop(context);
                      },
                      tileColor:
                          _moveOutTimeline == timeline
                              ? Theme.of(
                                context,
                              ).colorScheme.primary.withAlpha(25)
                              : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Move-Out Details',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(
            'Days Before Move-Out',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ListTile(
            title: Text(_moveOutTimeline ?? 'Select timeline'),
            onTap: () => _showTimelineBottomSheet(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
            ),
            trailing: const Icon(Icons.arrow_drop_down),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: initialRentController,
            decoration: const InputDecoration(
              labelText: 'Initial Rent',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: renewalRentController,
            decoration: const InputDecoration(
              labelText: 'Renewal Rent (Yearly)',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: widget.onPrev,
                child: const Text('Previous'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (_moveOutTimeline != null &&
                      initialRentController.text.isNotEmpty &&
                      renewalRentController.text.isNotEmpty) {
                    widget.formData.moveOutTimeline = _moveOutTimeline;
                    widget.formData.initialRent = initialRentController.text;
                    widget.formData.renewalRent = renewalRentController.text;
                    widget.onNext();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please complete all fields'),
                      ),
                    );
                  }
                },
                child: const Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
