part of 'common.dart';

class WeatherImage extends StatefulWidget {
  const WeatherImage({
    required this.image,
    this.begin,
    this.end,
    this.isCenter = true,
    super.key,
  });
  final String? image;
  final double? begin;
  final double? end;

  final bool isCenter;
  @override
  _WeatherImageState createState() => _WeatherImageState();
}

class _WeatherImageState extends State<WeatherImage>
    with SingleTickerProviderStateMixin {
  //! Animated Controller.
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    final tween =
        Tween<double>(begin: widget.begin ?? -5.0, end: widget.end ?? 40.0);

    _animation = tween.animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _animation.addListener(() {
      setState(() {});
    });

    _controller.repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: widget.isCenter
          ? Center(
              child: Transform.translate(
                offset: Offset(0, _animation.value),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: context.read<HomeCubit>().isDay
                        ? RadialGradient(
                            colors: [
                              const Color(0xFFEFC5B4),
                              const Color(0xFFF2E477).withOpacity(0.001),
                            ],
                            stops: const [0.1, 1.0],
                          )
                        : const RadialGradient(
                            colors: [
                              Color(0xFFE2E0EF),
                              Colors.transparent,
                            ],
                            stops: [0.1, 1.0],
                          ),
                  ),
                  child: Image.asset(
                    widget.image!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            )
          : Transform.translate(
              offset: Offset(0, _animation.value),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: context.read<HomeCubit>().isDay
                      ? RadialGradient(
                          colors: [
                            const Color(0xFFEFC5B4),
                            const Color(0xFFF2E477).withOpacity(0.001),
                          ],
                          stops: const [0.1, 1.0],
                        )
                      : const RadialGradient(
                          colors: [
                            Color(0xFFE2E0EF),
                            Colors.transparent,
                          ],
                          stops: [0.1, 1.0],
                        ),
                ),
                child: Image.asset(
                  widget.image!,
                  fit: BoxFit.cover,
                ),
              ),
            ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
