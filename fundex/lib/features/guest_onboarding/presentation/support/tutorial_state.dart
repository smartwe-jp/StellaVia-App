import 'dart:convert';

class TutorialState {
  const TutorialState(this.index, this.count, this.dark, this.skip);

  final int index;
  final int count;
  final bool dark;
  final bool skip;
  bool get last => index == count - 1;

  static TutorialState? parse(String message) {
    if (message.length > 512) return null;
    try {
      return switch (jsonDecode(message)) {
        {'index': int i, 'count': int n, 'dark': bool dark, 'skip': bool skip}
            when i >= 0 && i < n =>
          TutorialState(i, n, dark, skip),
        _ => null,
      };
    } on FormatException {
      return null;
    }
  }
}
