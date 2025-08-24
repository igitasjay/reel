// import 'dart:io';
// import 'package:flip/utils/widgets/containers/full_screen.dart';
// import 'package:flip/utils/widgets/containers/video_thumbnail.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// class GalleryScreen extends StatelessWidget {
//   final List<XFile> mediaFiles;
//   final int initialIndex;

//   const GalleryScreen({
//     super.key,
//     required this.mediaFiles,
//     this.initialIndex = 0,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         foregroundColor: Colors.white,
//         backgroundColor: Colors.black,
//         title: Text('Media Gallery', style: TextStyle(color: Colors.white)),
//       ),
//       body: ListView.builder(
//         // padding: EdgeInsets.all(8),
//         // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         //   crossAxisCount: 3,
//         //   crossAxisSpacing: 4,
//         //   mainAxisSpacing: 4,
//         // ),
//         itemCount: mediaFiles.length,
//         itemBuilder: (context, index) {
//           final media = mediaFiles[index];
//           return Padding(
//             padding: const EdgeInsets.all(4.0),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   CupertinoPageRoute(
//                     builder:
//                         (context) => FullScreenPreview(
//                           mediaFiles: mediaFiles,
//                           initialIndex: index,
//                         ),
//                   ),
//                 );
//               },
//               child: _buildGridItem(media),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildGridItem(XFile media) {
//     if (media.path.endsWith('.mp4') || media.path.endsWith('.mov')) {
//       return Stack(
//         fit: StackFit.expand,
//         children: [
//           VideoThumbnail(file: File(media.path)),
//           Center(child: Icon(Icons.play_arrow, color: Colors.white, size: 30)),
//         ],
//       );
//     } else {
//       return Image.file(File(media.path), fit: BoxFit.cover);
//     }
//   }
// }
