import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResuseCarouselSlider extends StatefulWidget {
  final List<dynamic>? image;

  const ResuseCarouselSlider({super.key, this.image});

  @override
  State<ResuseCarouselSlider> createState() => _ResuseCarouselSliderState();
}

class _ResuseCarouselSliderState extends State<ResuseCarouselSlider> {
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: widget.image?.length ?? 0,
      options: CarouselOptions(
        height: 413.h,
        initialPage: 1,
        scrollDirection: Axis.horizontal,
        reverse: false,
        autoPlay: false,
        aspectRatio: 9 / 16,
        viewportFraction: 0.75,
        enlargeFactor: 0.01,
        enlargeCenterPage: true,
        enableInfiniteScroll: false,
        onPageChanged: (index, option) {},
      ),
      itemBuilder: (BuildContext context, index, pageViewIndex) {
        return SizedBox(
          width: double.infinity,
          child: CachedNetworkImage(
            imageUrl: widget.image![index],
            placeholder: (context, url) {
              return CircularProgressIndicator();
            },
            errorWidget: (context, url, error) {
              return Icon(Icons.error_outline);
            },
            height: 413.h,
            width: 275.w,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}
