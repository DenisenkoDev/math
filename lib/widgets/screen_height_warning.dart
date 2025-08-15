import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ScreenHeightWarningHandler extends StatefulWidget {
  final double screenHeight;
  final bool showWarning;
  final ValueChanged<bool> onShowWarningChanged;


  const ScreenHeightWarningHandler({
    super.key,
    required this.screenHeight,
    required this.showWarning,
    required this.onShowWarningChanged,
  });

  @override
  ScreenHeightWarningHandlerState createState() => ScreenHeightWarningHandlerState();
}

class ScreenHeightWarningHandlerState extends State<ScreenHeightWarningHandler> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleWarning();
    });
  }

  @override
  void didUpdateWidget(covariant ScreenHeightWarningHandler oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleWarning();
    });
  }

  void _handleWarning() {

    final loc = AppLocalizations.of(context)!;

    if (widget.screenHeight < 400 && !widget.showWarning) {
      widget.onShowWarningChanged(true);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(loc.warning_title),
          content: Text(loc.warning_content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                widget.onShowWarningChanged(false);
              },
              child: Text(loc.ok),
            ),
          ],
        ),
      );
    } else if (widget.screenHeight >= 400 && widget.showWarning) {
      widget.onShowWarningChanged(false);
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
