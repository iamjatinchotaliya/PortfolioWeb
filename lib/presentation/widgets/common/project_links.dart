import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/utils/url_helper.dart';
import '../../../data/models/project.dart';

class ProjectLinks extends StatelessWidget {
  const ProjectLinks({super.key, required this.project, this.compact = false});

  final Project project;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final links = [
      (project.github, 'Source code', FontAwesomeIcons.github),
      (project.liveUrl, 'Live demo', FontAwesomeIcons.arrowUpRightFromSquare),
      (project.playStoreUrl, 'Google Play', FontAwesomeIcons.googlePlay),
      (project.appStoreUrl, 'App Store', FontAwesomeIcons.appStore),
    ].where((link) => link.$1.isNotEmpty);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: links.map((link) {
        if (compact) {
          return IconButton.outlined(
            tooltip: link.$2,
            onPressed: () => UrlHelper.launchURL(link.$1),
            icon: FaIcon(link.$3, size: 18),
          );
        }
        return OutlinedButton.icon(
          onPressed: () => UrlHelper.launchURL(link.$1),
          icon: FaIcon(link.$3, size: 18),
          label: Text(link.$2),
        );
      }).toList(),
    );
  }
}
