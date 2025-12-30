// import 'package:ege_main_app/widgets/common_loader/common_loader.dart';
// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
//
// class AssetVideoPlayer extends StatefulWidget {
//   const AssetVideoPlayer({super.key});
//
//   @override
//   State<AssetVideoPlayer> createState() => _AssetVideoPlayerState();
// }
//
// class _AssetVideoPlayerState extends State<AssetVideoPlayer> {
//   late VideoPlayerController _controller;
//   // bool _isFullScreen = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.asset('assets/video/farming.mp4')
//       ..initialize().then((_) {
//         setState(() {});
//         _controller.play(); // ✅ Auto-play
//       });
//     _controller.setLooping(true); // ✅ Optional: Loop the video
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // return
//     //     // appBar: AppBar(title: const Text('Asset Video')),
//     //     Center(
//     //   child: _controller.value.isInitialized
//     //       ? AspectRatio(
//     //           aspectRatio: 0.48,
//     //           child: VideoPlayer(
//     //             _controller,
//     //           ),
//     //         )
//     //       : const CircularProgressIndicator(),
//     // );
//     return _controller.value.isInitialized
//         ? SizedBox.expand(
//             child: FittedBox(
//               fit: BoxFit.cover,
//               child: SizedBox(
//                 width: _controller.value.size.width,
//                 height: _controller.value.size.height,
//                 child: VideoPlayer(_controller),
//               ),
//             ),
//           )
//         : const Center(child: CommonLoader());
//   }
// }
