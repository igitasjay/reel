import 'package:flip/utils/exports.util.dart';
import 'package:flip/utils/widgets/buttons/open_gallery.dart';
import 'package:flip/utils/widgets/containers/confirm_agreement.dart';
import 'package:flip/utils/widgets/containers/drops.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flip/utils/widgets/buttons/counter.dart';
import 'package:flip/utils/widgets/input-fields/search.input.dart';

class ShareSpaceScreen extends StatefulWidget {
  static const String route = '/share-space';
  const ShareSpaceScreen({super.key});

  @override
  State<ShareSpaceScreen> createState() => _ShareSpaceScreenState();
}

class _ShareSpaceScreenState extends State<ShareSpaceScreen> {
  String? _selectedLocation;
  int _availableInmates = 0;
  int _neededInmates = 0;
  String? _selectedSize;
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _extraNoteController = TextEditingController();
  final List<String> _selectedAmenities = [];
  final List<String> _locations = ['Ozuoba', 'Rumuosi', 'Alakahia', 'Choba'];
  final List<String> _spaceSizes = [
    'Single Bed',
    'Double Bed',
    'Bunk Bed',
    'Dormitory',
  ];

  final List<String> _availableAmenities = [
    'Street Light',
    'Compound Generator',
    'CCTV',
    'Free WiFi',
    'Air Conditioning',
    'Parking Space',
    'Security',
    'Water Supply',
    'Gym',
    'Pool',
    'Laundry',
  ];

  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    Map<Permission, PermissionStatus> statuses =
        await [Permission.storage, Permission.photos].request();
    if (statuses[Permission.storage]!.isDenied ||
        statuses[Permission.photos]!.isDenied) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Storage/Photos permission denied')),
        );
      }
    }
  }

  void _removeAmenity(int index) {
    setState(() {
      _selectedAmenities.removeAt(index);
    });
  }

  void _showSizeSelectionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Container(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: Text(
                    'Select Bed Type',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                  ),
                ),
                const SizedBox(height: 10),
                ..._spaceSizes.map(
                  (size) => ListTile(
                    title: Text(size),
                    onTap: () {
                      setState(() {
                        _selectedSize = size;
                      });
                      Navigator.pop(context);
                    },
                    trailing:
                        _selectedSize == size
                            ? const Icon(
                              Icons.check_circle,
                              color: AppPalette.darkgreen,
                            )
                            : null,
                  ),
                ),
              ],
            ),
          ),
    );
  }

  void _showLocationSelectionModal(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    List<String> filteredLocations = List.from(_locations);

    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return Material(
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setModalState) {
              return Container(
                color: Colors.white,
                height: MediaQuery.of(context).size.height * 0.5,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20).copyWith(bottom: 0),
                      child: SearchInputWidget(
                        controller: searchController,
                        onChanged: (value) {
                          setModalState(() {
                            filteredLocations =
                                _locations
                                    .where(
                                      (location) => location
                                          .toLowerCase()
                                          .contains(value.toLowerCase()),
                                    )
                                    .toList();
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredLocations.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            onTap: () {
                              setState(() {
                                _selectedLocation = filteredLocations[index];
                              });
                              Navigator.pop(context);
                            },
                            title: Text(filteredLocations[index]),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showAmenitiesSheet(BuildContext context) {
    List<String> tempAmenities = List.from(_selectedAmenities);

    showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: double.maxFinite,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ).copyWith(bottom: 32),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8,
                  children:
                      _availableAmenities.map((amenity) {
                        final isSelected = tempAmenities.contains(amenity);
                        return ChoiceChip(
                          label: Text(amenity),
                          selected: isSelected,
                          onSelected: (selected) {
                            setModalState(() {
                              if (selected) {
                                tempAmenities.add(amenity);
                              } else {
                                tempAmenities.remove(amenity);
                              }
                            });
                            setState(() {
                              _selectedAmenities.clear();
                              _selectedAmenities.addAll(tempAmenities);
                            });
                          },
                          selectedColor: AppPalette.darkgreen.withAlpha(20),
                          backgroundColor: Colors.grey.shade100,
                        );
                      }).toList(),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Share Space'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20).copyWith(top: 0),
        child: Column(
          children: [
            const Text(
              'You can find roommates on Flip. Simply share these informations about your space so that people can know about it and find you.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Location'),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _showLocationSelectionModal(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade600),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(_selectedLocation ?? 'Select location'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bed type'),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _showSizeSelectionModal(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade600),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(_selectedSize ?? 'Select bed type'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Size'),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CounterWidget(
                            label:
                                'How many people currently occupy this room?',
                            count: _availableInmates,
                            onAdd: () {
                              if (_availableInmates < 10) {
                                setState(() => _availableInmates++);
                              }
                            },
                            onRemove:
                                () => setState(
                                  () =>
                                      _availableInmates > 0
                                          ? _availableInmates--
                                          : null,
                                ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: CounterWidget(
                            label: 'How many roommates are you looking for?',
                            count: _neededInmates,
                            onAdd: () {
                              if (_neededInmates < 10) {
                                setState(() => _neededInmates++);
                              }
                            },
                            onRemove:
                                () => setState(
                                  () =>
                                      _neededInmates > 0
                                          ? _neededInmates--
                                          : null,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Amount to pay'),
                const SizedBox(height: 10),
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: '200,000',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixText: '₦ ',
                    prefixStyle: TextStyle(color: Colors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(color: Colors.grey, width: 1),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Amenities'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ..._selectedAmenities.asMap().entries.map(
                          (entry) => Chip(
                            label: Text(entry.value),
                            deleteIcon: const Icon(Icons.close, size: 18),
                            onDeleted: () => _removeAmenity(entry.key),
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(50),
                          onTap: () => _showAmenitiesSheet(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add,
                                  size: 20,
                                  color: Colors.grey.shade700,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Add Amenities',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            OpenGalleryWidget(),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Extra note (optional)'),
                const SizedBox(height: 10),
                TextField(
                  controller: _extraNoteController,
                  maxLines: 5,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    hintText: 'We use federal light',
                    hintMaxLines: 5,
                    hintFadeDuration: Duration(seconds: 1),
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixStyle: TextStyle(color: Colors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      borderSide: BorderSide(color: Colors.grey, width: 1),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 100),
            FilledButton(
              onPressed: () {
                Drops.show(
                  context,
                  title: 'Space shared!',
                  icon: Icons.check_circle,
                  iconColor: AppPalette.darkgreen,
                  isDestructive: false,
                  highContrastText: true,
                  position: DropPosition.bottom,
                  shape: DropShape.pill,
                );
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  StudentPlatform.route,
                  (_) => false,
                );
              },
              child: Text('Continue'),
            ),
            TermsAgreementConfirmation(),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}
