import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/constants/size.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/color_manager.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class AdsSection extends StatefulWidget {
  final List<String> imgPath;
  const AdsSection({super.key, required this.imgPath});

  @override
  State<AdsSection> createState() => _AdsSectionState();
}

class _AdsSectionState extends State<AdsSection> {
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: PixelSize.s170h,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.imgPath.length,
            itemBuilder: (context, index) => ClipRRect(
              borderRadius: BorderRadius.circular(PixelSize.s10h),
              child: Image.asset(widget.imgPath[index], fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SmoothPageIndicator(
          controller: _controller,
          count: widget.imgPath.length,
          effect: const WormEffect(
            dotHeight: 8,
            dotWidth: 8,
            activeDotColor: ColorsManager.primary,
            dotColor: ColorsManager.lightPeach,
          ),
        ),
      ],
    );
  }
}
