part of '../common.dart';

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    required this.title,
    required this.content,
    required this.buttonText,
    required this.imagePath,
    super.key,
    this.onPressed,
  });
  final String? title;
  final String? content;
  final String buttonText;
  final VoidCallback? onPressed;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: context.width * 0.05.w,
      ),
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.white,
      elevation: 0,
      content: Container(
        padding: const EdgeInsets.only(top: 25),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(25),
          ),
        ),
        width: context.width,
        height: context.height * 0.4,
        child: Column(
          children: [
            Transform.translate(
              offset: const Offset(0, -25),
              child: SizedBox(
                height: context.height * 0.2,
                child: Image.asset(
                  imagePath,
                ),
              ),
            ),
            SizedBox(
              height: context.height * 0.04,
              child: Transform.translate(
                offset: const Offset(0, -30),
                child: PopUpDialogueTextWidget(
                  text:
                      title != '' ? title ?? 'No Connection' : 'No Connection',
                ),
              ),
            ),
            Container(
              height: context.height * 0.04,
              margin: const EdgeInsets.only(left: 20, right: 20),
              child: Transform.translate(
                offset: const Offset(0, -25),
                child: PopUpSizedBox(
                  text: content != ''
                      ? content ?? 'Connect to Internet'
                      : 'Connect to Internet',
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, 15),
              child: CustomInkWellButton(
                onTap: onPressed ??
                    () async {
                      await NavigationHelper.pushAndRemoveUntil(
                        const LandingScreen(),
                      );
                    },
                borderRadius: 13,
                height: context.height * 0.06.h,
                width: context.width,
                topPadding: const EdgeInsets.only(top: 10),
                leftPadding: const EdgeInsets.only(left: 20),
                rightPadding: const EdgeInsets.only(right: 20),
                // gradient: ColorsConstants.gradient1,
                text: buttonText != '' ? buttonText : 'Go it',
                trailingIcon: false,
                textStyle: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
