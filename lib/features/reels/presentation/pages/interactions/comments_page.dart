import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class CommentsPage extends StatelessWidget {
  final String reelId;
  const CommentsPage({super.key, required this.reelId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.comments)),
      body: Center(child: Text(context.l10n.noCommentsYet)),
    );
  }
}
