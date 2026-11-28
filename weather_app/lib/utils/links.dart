import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a web page or mailto: link, or shows a SnackBar if it can't.
Future<void> openLink(BuildContext context, String url) async {
  final ok =
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open $url')),
    );
  }
}
