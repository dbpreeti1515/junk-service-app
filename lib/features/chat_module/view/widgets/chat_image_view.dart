import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../helper/chat_cache_image.dart';
import 'full_screen_image_viewer.dart';

class ChatImageView extends StatelessWidget {
  final String imageUrl;

  const ChatImageView({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    final shimmer = Shimmer.fromColors(
      baseColor: Colors.grey[200]!,
      highlightColor: Colors.grey[300]!,
      child: Container(
        width: width,
        height: height * 0.18,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );

    return FutureBuilder<Size?>(
      future: getImageSize(imageUrl),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting ||
            imageUrl.isEmpty ||
            imageUrl == '') {
          return shimmer;
        }

        if (snapshot.hasError || snapshot.data == null) {
          print("-----------------------------------------");
          print('Failed to load image: ${snapshot.error}');
          print("Image URL: $imageUrl");
          print("-----------------------------------------");

          return shimmer;
        }

        final size = snapshot.data!;
        return InkWell(
          onTap: () => Get.to(() => PreviewNetworkImage(image: imageUrl)),
          child: AspectRatio(
            aspectRatio: size.width / size.height,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: ChatCacheImage(
                image: imageUrl,
                fit: BoxFit.fitWidth,
                isNetworkImage: true,
                width: size.width,
                height: size.height,
                progressIndicatorBuilder: (context, url, progress) =>
                    Shimmer.fromColors(
                  baseColor: Colors.grey[200]!,
                  highlightColor: Colors.grey[300]!,
                  child: Container(
                    width: size.width,
                    height: size.height,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<Size?> getImageSize(String url) async {
    final Completer<Size?> completer = Completer();
    final image = Image.network(url);

    image.image.resolve(const ImageConfiguration()).addListener(
          ImageStreamListener((info, _) {
            final size = Size(
              info.image.width.toDouble(),
              info.image.height.toDouble(),
            );
            completer.complete(size);
          }, onError: (error, stackTrace) {
            completer.complete(null); // Handle failure properly
          }),
        );

    return completer.future;
  }
}
