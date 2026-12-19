import 'package:flowbase/exports.dart';

/// A one-time message for the screen to show as a snack bar.
///
/// Compared by identity, so every new message reaches listeners even when
/// the text repeats.
class UiMessage {
  UiMessage(this.text, {this.type = SnackBarType.info});

  UiMessage.success(this.text) : type = SnackBarType.success;

  UiMessage.error(this.text) : type = SnackBarType.error;

  final String text;
  final SnackBarType type;
}
