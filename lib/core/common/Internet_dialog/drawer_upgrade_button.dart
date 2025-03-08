part of '../common.dart';

class CustomInkWellButton extends StatelessWidget {
  const CustomInkWellButton({
    required this.text,
    this.onTap,
    this.width,
    this.height,
    this.leftPadding,
    this.rightPadding,
    this.topPadding,
    this.color,
    this.gradient,
    this.twoTexts,
    this.text2,
    this.textStyle,
    this.textStyle2,
    this.trailingIcon,
    this.svgPath,
    this.borderRadius = 5,
    this.forBottomDrawerButtons = false,
    super.key,
  });
  final VoidCallback? onTap;
  final double? width;
  final double? height;
  final double? borderRadius;
  final EdgeInsetsGeometry? leftPadding;
  final EdgeInsetsGeometry? rightPadding;
  final EdgeInsetsGeometry? topPadding;
  final Color? color;
  final Gradient? gradient;
  final String? svgPath;
  final String text;
  final bool? forBottomDrawerButtons;
  final String? text2;
  final bool? twoTexts;
  final bool? trailingIcon;
  final TextStyle? textStyle;
  final TextStyle? textStyle2;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          gradient: gradient,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 5)),
        ),
        margin: EdgeInsets.only(
          left: leftPadding?.horizontal ?? 0,
          right: rightPadding?.horizontal ?? 0,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        width: width,
        height: height,
        child: Center(
          child: twoTexts == true
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      text,
                      style: textStyle ??
                          const TextStyle(
                            fontSize: 16,
                            color: Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      text2 ?? '',
                      style: textStyle2 ??
                          const TextStyle(
                            fontSize: 16,
                            color: Color(0xFFFFFFFF),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                )
              : Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(''),
                      if (forBottomDrawerButtons == false)
                        Text(
                          text,
                          style: textStyle ??
                              const TextStyle(
                                fontSize: 16,
                                color: Color(0xFFFFFFFF),
                                fontWeight: FontWeight.w700,
                              ),
                        )
                      else
                        Row(
                          children: [
                            SvgPicture.asset(svgPath ?? ''),
                            const SizedBox(
                              width: 6,
                            ),
                            Text(
                              text,
                              style: textStyle ??
                                  const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFFFFFFFF),
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      if (trailingIcon == true)
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                          size: 19.sp,
                        )
                      else
                        Container(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
