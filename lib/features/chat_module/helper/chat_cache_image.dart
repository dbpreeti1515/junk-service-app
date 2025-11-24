import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../utils/constants/app_images.dart';

class ChatCacheImage extends StatelessWidget {
  const ChatCacheImage({
    super.key,
    required this.image,
    this.isNetworkImage = false,
    this.width = 56,
    this.height = 56,
    this.fit = BoxFit.cover,
    this.onDoubleTap,
    this.errorWidget,
    this.emptyImage,
    this.emptyWidget,
    this.progressIndicatorBuilder,
    this.borderRadius,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final double width;
  final double height;
  final VoidCallback? onDoubleTap;
  final Widget? errorWidget;
  final String? emptyImage;
  final Widget? emptyWidget;
  final ProgressIndicatorBuilder? progressIndicatorBuilder;
  final BorderRadius? borderRadius;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap ?? () {},
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        child: isNetworkImage
            ? CachedNetworkImage(
                height: height,
                fit: fit,
                imageUrl: image,
                filterQuality: FilterQuality.high,
                progressIndicatorBuilder: progressIndicatorBuilder ??
                    (context, url, progress) => Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[400]!,
                          child: Container(
                            width: width,
                            height: height,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: borderRadius ?? BorderRadius.circular(100),
                            ),
                          ),
                        ), 
                errorWidget: (_, __, ___) => errorWidget ?? Icon(Icons.error),
                // const Icon(Icons.error),
              )
            : emptyWidget ??
                Image(
                  fit: fit,
                  image:
                      AssetImage(emptyImage ?? AppImages.chatProfile),
                  height: height,
                ),
      ),
    );
  }
}
