part of 'widgets.dart';

class DailyForecastWidget extends StatefulWidget {
  const DailyForecastWidget({
    required this.weatherModel,
    super.key,
  });

  final DailyWeatherModel weatherModel;
  @override
  _DailyForecastWidgetState createState() => _DailyForecastWidgetState();
}

class _DailyForecastWidgetState extends State<DailyForecastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        //* Calculate responsive paddings based on available width.
        final horizontalPadding = constraints.maxWidth * 0.05;
        final verticalPadding = constraints.maxHeight * 0.02;
        return Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            title: Text(
              'Weekly Forecast',
              style: AppTypography.bold24(),
            ),
          ),
          body: ListView.separated(
            itemCount: widget.weatherModel.image.length,
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding,
              horizontal: horizontalPadding,
            ),
            itemBuilder: (context, index) {
              return FadeSlideAnimation(
                controller: _controller,
                child: DailyWidget(
                  weatherModel: widget.weatherModel,
                  index: index,
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) =>
                SizedBox(height: constraints.maxHeight * 0.02),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
