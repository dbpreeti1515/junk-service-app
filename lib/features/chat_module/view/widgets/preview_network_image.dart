import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../helper/chat_cache_image.dart';

class PreviewNetworkImage extends StatefulWidget {
  final String image;
  const PreviewNetworkImage({super.key, required this.image});

  @override
  _PreviewNetworkImageState createState() => _PreviewNetworkImageState();
}

class _PreviewNetworkImageState extends State<PreviewNetworkImage> {
  final TransformationController _transformationController =
      TransformationController();
  double _currentScale = 1.0;
  double _maxScale = 5.0;
  double _minScale = 1.0;
  bool _zoomed = false;

  void _handleDoubleTap(TapDownDetails details) {
    if (_zoomed) {
      // Reset zoom
      _transformationController.value = Matrix4.identity();
      _currentScale = 1.0;
      _zoomed = false;
    } else {
      // Zoom in centered at the tap location
      final position = details.localPosition;
      _transformationController.value = Matrix4.identity()
        ..translate(-position.dx * 1.5, -position.dy * 1.5)
        ..scale(2.5);

      _currentScale = 2.5;
      _zoomed = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          'Image Preview',
          style: TextStyle(fontSize: width * 0.05, color: Colors.black),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.close),
        ),
      ),
      body: GestureDetector(
        onDoubleTapDown: _handleDoubleTap,
        child: InteractiveViewer(
          transformationController: _transformationController,
          minScale: _minScale,
          maxScale: _maxScale,
          child: ChatCacheImage(
            image: widget.image,
            width: width,
            height: height,
            fit: BoxFit.contain,
            isNetworkImage: true,
            progressIndicatorBuilder: (context, url, progress) => const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
            emptyWidget: const Icon(Icons.error),
          ),
        ),
      ),
    );
  }
}
