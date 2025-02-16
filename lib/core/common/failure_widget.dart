part of 'common.dart';

class FailureWidget extends StatelessWidget {
  const FailureWidget({
    super.key,
    this.text,
  });
  final String? text;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: <Widget>[
        Lottie.asset(
          AppLottie.failure,
          fit: BoxFit.fill,
          height: 400.h,
          width: 400.w,
        ),
        AutoSizeText(text ?? 'Error'),
      ].addColumn(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
      ),
    );
  }
}
