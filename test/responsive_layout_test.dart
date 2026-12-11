import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:portfolioweb/data/repositories/data_repository.dart';
import 'package:portfolioweb/data/services/portfolio_api_client.dart';
import 'package:portfolioweb/presentation/pages/home_page.dart';
import 'package:portfolioweb/presentation/providers/portfolio_provider.dart';

void main() {
  for (final size in const [
    Size(390, 844),
    Size(768, 1024),
    Size(1440, 900),
  ]) {
    testWidgets('home layout fits ${size.width.toInt()}px', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repository = DataRepository(
        apiClient: PortfolioApiClient(
          client: MockClient((request) async {
            if (request.url.path.contains('blogs')) {
              return http.Response(
                jsonEncode({'items': <Object>[], 'total': 0}),
                200,
              );
            }
            return http.Response(jsonEncode(_portfolio), 200);
          }),
        ),
      );
      addTearDown(repository.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [dataRepositoryProvider.overrideWithValue(repository)],
          child: const MaterialApp(home: HomePage()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('Jatin'), findsWidgets);
      expect(tester.takeException(), isNull);

      for (final heading in [
        'About Me',
        'Skills & Expertise',
        'Featured Projects',
        'Work Experience',
        'Blog & Articles',
        'Get In Touch',
      ]) {
        await tester.scrollUntilVisible(
          find.text(heading),
          500,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pump(const Duration(milliseconds: 50));
        expect(tester.takeException(), isNull, reason: heading);
      }

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }
}

const _portfolio = {
  'profile': {
    'id': 1,
    'name': 'Jatin',
    'headline': 'Mobile App Developer',
    'bio': 'I build mobile applications for Android and iOS.',
    'location': 'India',
    'available_for_work': true,
    'email': 'jatin@example.com',
    'phone': '+91 12345 67890',
    'years_experience': 2.5,
    'photo_url': null,
    'resume_url': '/api/v1/resume',
  },
  'skills': [
    {'id': 1, 'name': 'Dart', 'category': 'Languages', 'display_order': 0},
    {'id': 2, 'name': 'Flutter', 'category': 'Mobile', 'display_order': 1},
    {'id': 3, 'name': 'Python', 'category': 'Languages', 'display_order': 2},
  ],
  'projects': [
    {
      'id': 7,
      'title': 'Portfolio app',
      'slug': 'portfolio-app',
      'summary': 'A concise project summary.',
      'description': 'Full project description.',
      'featured': true,
      'display_order': 4,
      'repository_url': 'https://github.com/example/app',
      'demo_url': 'https://example.com/demo',
      'play_store_url': 'https://play.google.com/store/apps/details?id=app',
      'app_store_url': 'https://apps.apple.com/app/id123',
      'image_url': null,
      'skills': [
        {'id': 2, 'name': 'Flutter', 'category': 'Mobile', 'display_order': 1},
      ],
    },
  ],
  'experiences': [
    {
      'id': 4,
      'company': 'Example Company',
      'role': 'Flutter developer',
      'location': 'India',
      'start_month': '2024-02',
      'end_month': null,
      'highlights': ['Built the mobile application.'],
      'display_order': 0,
    },
  ],
  'education': <Map<String, dynamic>>[],
  'social_links': [
    {
      'id': 1,
      'platform': 'GitHub',
      'url': 'https://github.com/example',
      'display_order': 0,
    },
    {
      'id': 2,
      'platform': 'LinkedIn',
      'url': 'https://linkedin.com/in/example',
      'display_order': 1,
    },
  ],
};
