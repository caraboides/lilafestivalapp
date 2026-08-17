import 'package:flutter/material.dart';
import 'package:immortal/immortal.dart';

import '../models/app_route.dart';
import '../models/festival_config.dart';
import '../models/lat_lng.dart';
import '../models/reference.dart';
import 'screens/faq/faq.dart';
import 'screens/site/site.dart';

final FestivalConfig config = FestivalConfig(
  festivalId: 'spirit_2026',
  festivalName: 'Spirit',
  festivalFullName: 'Spirit Festival',
  festivalUrl: Uri.parse('https://www.spirit-festival.com'),
  startDate: DateTime(2026, 8, 20),
  endDate: DateTime(2026, 8, 22),
  daySwitchOffset: const Duration(hours: 3),
  fontReferences: ImmortalList([
    Reference(
      label: 'Dirnaith',
      links: ImmortalList([
        Link(
          url: Uri.parse('https://www.facebook.com/typesgal'),
          label: 'Typesgal',
        ),
      ]),
    ),
  ]),
  aboutMessages: ImmortalList([
    Reference(
      label: 'Seenotrettung ist kein Verbrechen!',
      links: ImmortalList([Link(url: Uri.parse('https://sea-watch.org/'))]),
    ),
  ]),
  stageAlignment: (stage) {
    switch (stage) {
      case 'Mainstage':
        return CrossAxisAlignment.start;
      case 'Stage 2':
        return CrossAxisAlignment.end;
      default:
        return CrossAxisAlignment.center;
    }
  },
  routes: ImmortalList([
    FlatAppRoute(
      path: Site.path,
      getName: Site.title,
      icon: Icons.map,
      builder: Site.builder,
    ),
    FlatAppRoute(
      path: FAQ.path,
      getName: FAQ.title,
      icon: Icons.help,
      builder: FAQ.builder,
    ),
  ]),
  weatherGeoLocation: const LatLng(lat: 52.1133042, lng: 12.0743505),
  weatherCityId: '2876682',
  history: ImmortalList([const NestedRoute(key: 'spirit_2025', title: '2025')]),
);
