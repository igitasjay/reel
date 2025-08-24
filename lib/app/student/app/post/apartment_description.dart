import 'package:flip/app/student/app/post/data.dart';
import 'package:flutter/material.dart';

class ApartmentDescriptionScreen extends StatefulWidget {
  final VacancyFormData formData;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const ApartmentDescriptionScreen({
    super.key,
    required this.formData,
    required this.onPrev,
    required this.onNext,
  });

  @override
  State<ApartmentDescriptionScreen> createState() =>
      _ApartmentDescriptionScreenState();
}

class _ApartmentDescriptionScreenState
    extends State<ApartmentDescriptionScreen> {
  late String? _category;
  late String? _apartmentType;
  late String? _floorLevel;

  @override
  void initState() {
    super.initState();
    _category = widget.formData.category;
    _apartmentType = widget.formData.apartmentType;
    _floorLevel = widget.formData.floorLevel;
  }

  void _showApartmentTypeBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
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
                    'Select Apartment Type',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  ...[
                    'One Room',
                    'Self Contain',
                    '1-Bedroom',
                    '2-Bedroom',
                    '3-Bedroom',
                  ].map(
                    (type) => ListTile(
                      title: Text(type),
                      onTap: () {
                        setState(() {
                          _apartmentType = type;
                        });
                        Navigator.pop(context);
                      },
                      tileColor:
                          _apartmentType == type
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
            'Describe your apartment',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(
            'Category of Listing',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          RadioListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            title: const Text('Student Lodge'),
            value: 'Student Lodge',
            groupValue: _category,
            onChanged: (value) {
              setState(() {
                _category = value;
              });
            },
          ),
          RadioListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            title: const Text('Residence'),
            value: 'Residence',
            groupValue: _category,
            onChanged: (value) {
              setState(() {
                _category = value;
              });
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Apartment Type',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ListTile(
            title: Text(_apartmentType ?? 'Select apartment type'),
            onTap: () => _showApartmentTypeBottomSheet(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
            ),
            trailing: const Icon(Icons.arrow_drop_down),
          ),
          const SizedBox(height: 16),
          Text('Floor Level', style: Theme.of(context).textTheme.titleMedium),
          RadioListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            title: const Text('Ground Floor'),
            value: 'Ground Floor',
            groupValue: _floorLevel,
            onChanged: (value) {
              setState(() {
                _floorLevel = value;
              });
            },
          ),
          RadioListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            title: const Text('Up Stairs'),
            value: 'Up Stairs',
            groupValue: _floorLevel,
            onChanged: (value) {
              setState(() {
                _floorLevel = value;
              });
            },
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
                  if (_category != null &&
                      _apartmentType != null &&
                      _floorLevel != null) {
                    widget.formData.category = _category;
                    widget.formData.apartmentType = _apartmentType;
                    widget.formData.floorLevel = _floorLevel;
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
