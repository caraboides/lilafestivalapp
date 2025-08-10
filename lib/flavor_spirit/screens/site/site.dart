import 'package:flutter/material.dart';

import '../../../widgets/scaffold.dart';
import 'site.i18n.dart';

class Site extends StatelessWidget {
  const Site();

  static Widget builder(BuildContext context) => const Site();

  static String path = '/site';
  static String title() => 'Site plan'.i18n;

  @override
  Widget build(BuildContext context) => AppScaffold.withTitle(
    title: Site.title(),
    body: ColoredBox(
      color: Colors.black,
      child: InteractiveViewer(
        panEnabled: false,
        minScale: 1,
        maxScale: 2,
        child: Image.asset('assets/site.png', height: 1015, width: 743),
      ),
    ),
  );
}
