import 'package:flip/app/student/app/home/find/post_vacancy.student.dart';
import 'package:flip/app/student/app/home/find/share_space.dart';
import 'package:flip/utils/theme/palette.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

class FindViewScreen extends StatefulWidget {
  static const String route = '/find-view-screen';
  final String? searchQuery;
  const FindViewScreen({super.key, this.searchQuery});

  @override
  State<FindViewScreen> createState() => _FindViewScreenState();
}

class _FindViewScreenState extends State<FindViewScreen> {
  String _selectedLocation = 'All';
  final List<String> _locations = [
    'All',
    'One room',
    'Self contain',
    'One flat',
    'Two flat',
  ];

  final List<Map<String, dynamic>> _allSpaces = List.generate(
    20,
    (index) => {
      'title': 'Space ${index + 1}',
      'price': '₦${(250000 + (index * 30000)).toString()}',
      // 'location': 'Area ${index + 1}',
      'location': 'Rmuola, Port Harcourt',
      'image': 'assets/all_space_${(index % 3) + 1}.jpg',
      'isFeatured': index < 3,
      // 'posterName': 'User ${index + 1}',
      'posterName': 'David Ovundah',
      'description':
          'Beautiful ${index + 1}-bedroom space available for rent. '
          'Well-maintained with modern amenities.',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            elevation: 10,
            expandedHeight: MediaQuery.of(context).size.height / 7,
            floating: true,
            leading: SizedBox.shrink(),
            pinned: true,
            // title: Text(widget.searchQuery!),
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => _showFilterBottomSheet(context),
              ),
              PopupMenuButton(
                icon: const Icon(Icons.add_circle_outline),
                itemBuilder:
                    (context) => [
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            if (context.mounted) {
                              Navigator.pushNamed(
                                context,
                                ShareSpaceScreen.route,
                              );
                            }
                          });
                        },
                        value: 'share',
                        child: Text('Share Bed Space'),
                      ),
                      PopupMenuItem(
                        onTap: () {
                          Future.delayed(Duration.zero, () {
                            if (context.mounted) {
                              Navigator.pushNamed(
                                context,
                                PostVacancyScreen.route,
                              );
                            }
                          });
                        },
                        value: 'room',
                        child: Text('Post Vacancy'),
                      ),
                    ],
              ),
            ],
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(
                MediaQuery.of(context).size.height / 10,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height / 15,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  itemCount: _locations.length,
                  itemBuilder: (context, index) {
                    final location = _locations[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: ChoiceChip(
                        showCheckmark: false,
                        label: Text(location),
                        selected: _selectedLocation == location,
                        onSelected: (selected) {
                          setState(() => _selectedLocation = location);
                        },
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        labelStyle: TextStyle(
                          color:
                              _selectedLocation == location
                                  ? Colors.white
                                  : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        backgroundColor: Colors.grey[200],
                        selectedColor: AppPalette.darkgreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          side: BorderSide(
                            color:
                                _selectedLocation == location
                                    ? AppPalette.darkgreen
                                    : Colors.grey[300]!,
                            width: 1.0,
                          ),
                        ),
                        elevation: _selectedLocation == location ? 2.0 : 0.0,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // // Location Filter
          // SliverToBoxAdapter(
          //   child: SizedBox(
          //     height: MediaQuery.of(context).size.height / 20,
          //     child: ListView.builder(
          //       scrollDirection: Axis.horizontal,
          //       padding: const EdgeInsets.symmetric(horizontal: 12.0),
          //       itemCount: _locations.length,
          //       itemBuilder: (context, index) {
          //         final location = _locations[index];
          //         return Padding(
          //           padding: const EdgeInsets.symmetric(horizontal: 4.0),
          //           child: ChoiceChip(
          //             showCheckmark: false,
          //             label: Text(location),
          //             selected: _selectedLocation == location,
          //             onSelected: (selected) {
          //               setState(() => _selectedLocation = location);
          //             },
          //             padding: const EdgeInsets.symmetric(
          //               horizontal: 16.0,
          //               vertical: 8.0,
          //             ),
          //             labelStyle: TextStyle(
          //               color:
          //                   _selectedLocation == location
          //                       ? Colors.white
          //                       : Colors.black87,
          //               fontWeight: FontWeight.w500,
          //             ),
          //             backgroundColor: Colors.grey[200],
          //             selectedColor: AppPalette.darkgreen,
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(20.0),
          //               side: BorderSide(
          //                 color:
          //                     _selectedLocation == location
          //                         ? AppPalette.darkgreen
          //                         : Colors.grey[300]!,
          //                 width: 1.0,
          //               ),
          //             ),
          //             elevation: _selectedLocation == location ? 2.0 : 0.0,
          //           ),
          //         );
          //       },
          //     ),
          //   ),
          // ),

          // Featured Spaces
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0).copyWith(top: 12),
                  child: Text(
                    'Shared Spaces',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: 3,
                    itemBuilder:
                        (context, index) => _buildSpaceCard(_allSpaces[index]),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.only(left: 16, top: 24),
              child: Text(
                'Newly Added Spaces',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildPostCard(_allSpaces[index + 3]),
              childCount: 2,
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0).copyWith(top: 0),
                  child: Text(
                    'Available Spaces',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(
                  height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: 3,
                    itemBuilder:
                        (context, index) =>
                            _buildSpaceCard(_allSpaces[index + 5]),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 24)),

          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.only(left: 16),
              child: Text(
                'Other Spaces',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildPostCard(_allSpaces[index + 8]),
              childCount: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpaceCard(Map<String, dynamic> space) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: DecorationImage(
                  image: AssetImage('assets/house.jpeg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              // child: Center(
              // child: Icon(Icons.image, size: 40, color: Colors.grey[600]),
              // ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  space['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  space['price'],
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        space['location'],
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(Map<String, dynamic> space) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: AppPalette.darkgreen,
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey[300],
                    backgroundImage: AssetImage('assets/png/agent.jpg'),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          space['posterName'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          IconsaxPlusBold.verify,
                          size: 20,
                          color: AppPalette.darkgreen,
                        ),
                      ],
                    ),
                    Text(
                      'Posted just now',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(space['description'], style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            Container(
              height: MediaQuery.of(context).size.height / 3,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[300],
                image: DecorationImage(
                  image: AssetImage('assets/house.jpeg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Row(
            //   children: [
            //     Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
            //     const SizedBox(width: 4),
            //     Text(
            //       space['location'],
            //       style: TextStyle(color: Colors.grey[600]),
            //     ),
            //     // const Spacer(),
            //     SizedBox(width: 8),
            //     Text(
            //       space['price'],
            //       style: TextStyle(
            //         color: Theme.of(context).colorScheme.primary,
            //         fontWeight: FontWeight.bold,
            //         fontSize: 16,
            //       ),
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite_border),
                      label: const Text('Save'),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                  ],
                ),
                MaterialButton(
                  onPressed: () {},
                  // color: Theme.of(context).colorScheme.primary,
                  // textColor: Colors.white,
                  focusElevation: 0,
                  elevation: 0,
                  splashColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text('Send message'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    double priceRange = 450000;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => StatefulBuilder(
            builder: (BuildContext context, StateSetter setModalState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const Text(
                      'Filters',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Price: ₦${priceRange.round()}'),
                    Slider(
                      value: priceRange,
                      min: 100000,
                      max: 2000000,
                      divisions: 19,
                      label: '₦${priceRange.round()}',
                      onChanged: (value) {
                        setModalState(() {
                          priceRange = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    const TextField(
                      decoration: InputDecoration(
                        labelText: 'Distance from landmark (km)',
                        border: OutlineInputBorder(),
                        hintText: 'Enter distance in kilometers',
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {
                        setState(() {});
                        Navigator.pop(context);
                        setState(() {});
                      },
                      child: const Text('Apply Filters'),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
    );
  }
}
