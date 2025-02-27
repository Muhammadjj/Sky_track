part of 'widgets.dart';

class News extends StatelessWidget {
  const News({
    required this.title,
    required this.content,
    super.key,
  });
  final String title;
  final String content;
  @override
  Widget build(BuildContext context) {
    return <Widget>[
      AutoSizeText(
        title,
        style: AppTypography.medium18(color: AppColors.kRedColor),
      ),
      AutoSizeText(
        presetFontSizes: [
          14.sp,
          8.sp,
        ],
        content,
        style:
            AppTypography.medium14().copyWith(fontFamily: 'CfSnowballRegular'),
        overflow: TextOverflow.ellipsis,
        // maxLines: 2,
      ),
    ].addColumn(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    );
  }
}
