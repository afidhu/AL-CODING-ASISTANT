import 'package:flutter/material.dart';
import 'code_block_widget.dart';

class MessageContent extends StatelessWidget {
  final String text;

  const MessageContent({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final regex = RegExp(
      r'```(\w+)?\n([\s\S]*?)```',
      multiLine: true,
    );

    final match = regex.firstMatch(text);

    /// NO CODE BLOCK → normal text
    if (match == null) {
      return SelectableText(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          height: 1.5,
        ),
      );
    }

    final language = match.group(1) ?? "text";
    final code = match.group(2) ?? "";

    final before = text.substring(0, match.start).trim();
    final after = text.substring(match.end).trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (before.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SelectableText(
              before,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ),

        CodeBlockWidget(
          language: language,
          code: code,
        ),

        if (after.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: SelectableText(
              after,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ),
      ],
    );
  }
}