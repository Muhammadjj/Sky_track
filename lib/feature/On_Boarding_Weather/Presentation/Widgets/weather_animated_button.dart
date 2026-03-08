part of 'widget.dart';

class WeatherAnimatedButton extends StatefulWidget {
  const WeatherAnimatedButton({
    required this.buttonText,
    required this.buttonHeight,
    required this.buttonWidth,
    super.key,
  });
  final String buttonText;
  final double buttonHeight;
  final double buttonWidth;
  @override
  _WeatherAnimatedButtonState createState() => _WeatherAnimatedButtonState();
}

class _WeatherAnimatedButtonState extends State<WeatherAnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _colorAnimation = ColorTween(
      begin: Colors.blue.shade300, // Sunny Morning
      end: Colors.deepPurple.shade700, // Night Mode
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: widget.buttonWidth * 0.8,
            height: widget.buttonHeight * 0.07,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              gradient: LinearGradient(
                colors: [
                  _colorAnimation.value!,
                  Colors.white.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: _colorAnimation.value!.withOpacity(0.7),
                  blurRadius: 10,
                  spreadRadius: 3,
                )
              ],
            ),
            child: Center(
              child: AutoSizeText(
                widget.buttonText,
                style: AppTypography.bold24(color: AppColors.kWhite),
              ),
            ),
          );
        },
      ),
    );
  }
}
