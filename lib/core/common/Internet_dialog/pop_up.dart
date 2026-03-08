part of '../common.dart';

class PopUpSizedBox extends StatelessWidget {
  const PopUpSizedBox({
    required this.text,
    super.key,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.width * 0.85,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.sp,
          color: const Color(0xFF828B95),
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class PopUpDialogueTextWidget extends StatelessWidget {
  const PopUpDialogueTextWidget({
    required this.text,
    super.key,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset.zero,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 21.sp,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
