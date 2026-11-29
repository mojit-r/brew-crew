import 'package:flutter/material.dart';

class Loader extends StatefulWidget {
  const Loader({
    super.key,
    required this.size,
    required this.circleMinSize,
    required this.circleMaxSize,
    required this.color,
  });

  final double size;
  final double circleMinSize;
  final double circleMaxSize;
  final Color color;

  @override
  State<Loader> createState() => _LoaderState();
}

class _LoaderState extends State<Loader> with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _circleSizeController;

  late final Animation<double> _circleProgress;

  late final Animation<double> _firstSizeAnimation;
  late final Animation<double> _secondSizeAnimation;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();

    _circleSizeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat(reverse: true);

    _circleProgress = CurvedAnimation(
      parent: _circleSizeController,
      curve: Curves.easeInOut,
    );

    _firstSizeAnimation = Tween<double>(
      begin: widget.circleMinSize,
      end: widget.circleMaxSize,
    ).animate(_circleProgress);

    _secondSizeAnimation = Tween<double>(
      begin: widget.circleMaxSize,
      end: widget.circleMinSize,
    ).animate(_circleProgress);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _circleSizeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _rotationController,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(shape: BoxShape.circle),
        child: AnimatedBuilder(
          animation: _circleProgress,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: 1,
                  child: Container(
                    width: _firstSizeAnimation.value,
                    height: _firstSizeAnimation.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.color,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 1,
                  child: Container(
                    width: _secondSizeAnimation.value,
                    height: _secondSizeAnimation.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.color,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
