import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class PhotoViewPage extends StatelessWidget {
  String url;

  PhotoViewPage({Key? key, required this.url}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
          child: PhotoView(
            backgroundDecoration: const BoxDecoration(color: Colors.white),
            imageProvider: NetworkImage(url),
          ),
        ),
        Positioned(
          top: 60,
          left: 14,
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.close,
              size: 26,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
