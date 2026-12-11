import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Maps portfolio labels to Font Awesome icons.
/// Skill and category names come from the API as plain text, so the UI
/// chooses an icon from the name instead of a single shared placeholder.
class IconHelper {
  static FaIconData skill(String name) {
    final key = _normalize(name);
    if (key == 'go') return FontAwesomeIcons.golang;
    for (final entry in _skillIcons) {
      if (key.contains(entry.$1)) return entry.$2;
    }
    return FontAwesomeIcons.code;
  }

  static FaIconData category(String name) {
    final key = name.toLowerCase();
    if (key.contains('mobile') ||
        key.contains('android') ||
        key.contains('ios')) {
      return FontAwesomeIcons.mobileScreen;
    }
    if (key.contains('front') || key.contains('web') || key.contains('ui')) {
      return FontAwesomeIcons.laptopCode;
    }
    if (key.contains('back') || key.contains('server') || key.contains('api')) {
      return FontAwesomeIcons.server;
    }
    if (key.contains('data') || key.contains('sql')) {
      return FontAwesomeIcons.database;
    }
    if (key.contains('cloud') || key.contains('devops')) {
      return FontAwesomeIcons.cloud;
    }
    if (key.contains('design')) return FontAwesomeIcons.penNib;
    if (key.contains('tool')) return FontAwesomeIcons.screwdriverWrench;
    if (key.contains('language')) return FontAwesomeIcons.code;
    if (key.contains('state')) return FontAwesomeIcons.cubes;
    return skill(name);
  }

  static FaIconData social(String platform) {
    final key = platform.toLowerCase().trim();
    if (key.contains('github')) return FontAwesomeIcons.github;
    if (key.contains('gitlab')) return FontAwesomeIcons.gitlab;
    if (key.contains('bitbucket')) return FontAwesomeIcons.bitbucket;
    if (key.contains('linkedin')) return FontAwesomeIcons.linkedin;
    if (key == 'x' || key.contains('twitter')) return FontAwesomeIcons.xTwitter;
    if (key.contains('instagram')) return FontAwesomeIcons.instagram;
    if (key.contains('facebook')) return FontAwesomeIcons.facebook;
    if (key.contains('youtube')) return FontAwesomeIcons.youtube;
    if (key.contains('whatsapp')) return FontAwesomeIcons.whatsapp;
    if (key.contains('telegram')) return FontAwesomeIcons.telegram;
    if (key.contains('discord')) return FontAwesomeIcons.discord;
    if (key.contains('dribbble')) return FontAwesomeIcons.dribbble;
    if (key.contains('behance')) return FontAwesomeIcons.behance;
    if (key.contains('medium')) return FontAwesomeIcons.medium;
    if (key.contains('stack')) return FontAwesomeIcons.stackOverflow;
    if (key.contains('email') || key.contains('mail')) {
      return FontAwesomeIcons.envelope;
    }
    if (key.contains('phone') || key.contains('tel')) {
      return FontAwesomeIcons.phone;
    }
    if (key.contains('location') || key.contains('map')) {
      return FontAwesomeIcons.locationDot;
    }
    if (key.contains('web') || key.contains('site') || key.contains('portfolio')) {
      return FontAwesomeIcons.globe;
    }
    return FontAwesomeIcons.link;
  }

  static FaIconData project(List<String> technologies) {
    final key = technologies.join(' ').toLowerCase();
    if (key.contains('flutter') ||
        key.contains('android') ||
        key.contains('ios') ||
        key.contains('kotlin') ||
        key.contains('swift')) {
      return FontAwesomeIcons.mobileScreen;
    }
    if (key.contains('react') ||
        key.contains('web') ||
        key.contains('html') ||
        key.contains('vue') ||
        key.contains('angular')) {
      return FontAwesomeIcons.laptopCode;
    }
    if (key.contains('python') ||
        key.contains('django') ||
        key.contains('fastapi') ||
        key.contains('node')) {
      return FontAwesomeIcons.server;
    }
    return FontAwesomeIcons.folderOpen;
  }

  static String _normalize(String name) {
    return name
        .toLowerCase()
        .replaceAll('node.js', 'nodejs')
        .replaceAll('c++', 'cpp')
        .replaceAll('c#', 'csharp')
        .replaceAll('.', ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  // Longer phrases first so "react native" is not matched as "react".
  static const List<(String, FaIconData)> _skillIcons = [
    ('react native', FontAwesomeIcons.mobileScreen),
    ('flutter', FontAwesomeIcons.flutter),
    ('dart', FontAwesomeIcons.dartLang),
    ('kotlin', FontAwesomeIcons.mobileScreen),
    ('swift', FontAwesomeIcons.swift),
    ('android', FontAwesomeIcons.android),
    ('ios', FontAwesomeIcons.apple),
    ('typescript', FontAwesomeIcons.typescript),
    ('javascript', FontAwesomeIcons.js),
    ('nodejs', FontAwesomeIcons.nodeJs),
    ('node', FontAwesomeIcons.nodeJs),
    ('react', FontAwesomeIcons.react),
    ('vue', FontAwesomeIcons.vuejs),
    ('angular', FontAwesomeIcons.angular),
    ('html', FontAwesomeIcons.html5),
    ('css', FontAwesomeIcons.css3),
    ('sass', FontAwesomeIcons.sass),
    ('bootstrap', FontAwesomeIcons.bootstrap),
    ('python', FontAwesomeIcons.python),
    ('django', FontAwesomeIcons.python),
    ('fastapi', FontAwesomeIcons.python),
    ('flask', FontAwesomeIcons.python),
    ('php', FontAwesomeIcons.php),
    ('laravel', FontAwesomeIcons.laravel),
    ('java', FontAwesomeIcons.java),
    ('csharp', FontAwesomeIcons.microsoft),
    ('cpp', FontAwesomeIcons.code),
    ('golang', FontAwesomeIcons.golang),
    ('rust', FontAwesomeIcons.rust),
    ('firebase', FontAwesomeIcons.fire),
    ('supabase', FontAwesomeIcons.database),
    ('postgresql', FontAwesomeIcons.postgresql),
    ('postgres', FontAwesomeIcons.postgresql),
    ('mysql', FontAwesomeIcons.database),
    ('sqlite', FontAwesomeIcons.database),
    ('mongo', FontAwesomeIcons.database),
    ('redis', FontAwesomeIcons.database),
    ('sql', FontAwesomeIcons.database),
    ('graphql', FontAwesomeIcons.diagramProject),
    ('docker', FontAwesomeIcons.docker),
    ('kubernetes', FontAwesomeIcons.kubernetes),
    ('aws', FontAwesomeIcons.aws),
    ('azure', FontAwesomeIcons.microsoft),
    ('github', FontAwesomeIcons.github),
    ('gitlab', FontAwesomeIcons.gitlab),
    ('git', FontAwesomeIcons.gitAlt),
    ('figma', FontAwesomeIcons.figma),
    ('linux', FontAwesomeIcons.linux),
    ('ubuntu', FontAwesomeIcons.ubuntu),
    ('windows', FontAwesomeIcons.windows),
    ('wordpress', FontAwesomeIcons.wordpress),
    ('shopify', FontAwesomeIcons.shopify),
    ('stripe', FontAwesomeIcons.stripe),
    ('unity', FontAwesomeIcons.unity),
    ('blender', FontAwesomeIcons.blender),
    ('jira', FontAwesomeIcons.jira),
    ('slack', FontAwesomeIcons.slack),
    ('npm', FontAwesomeIcons.npm),
    ('riverpod', FontAwesomeIcons.cubes),
    ('bloc', FontAwesomeIcons.cubes),
    ('provider', FontAwesomeIcons.cubes),
    ('rest', FontAwesomeIcons.plug),
    ('api', FontAwesomeIcons.plug),
  ];
}
