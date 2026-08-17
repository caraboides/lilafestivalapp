// ignore_for_file: lines_longer_than_80_chars - Copied from website

import 'package:flutter/material.dart';

import '../../../models/reference.dart';
import '../../../widgets/link_button.dart';
import '../../../widgets/scaffold.dart';
import 'faq.i18n.dart';

class FAQ extends StatelessWidget {
  const FAQ();

  static Widget builder(BuildContext context) => const FAQ();

  static String path = '/faq';
  static String title() => 'FAQ'.i18n;

  List<Widget> _buildSection(
    ThemeData theme,
    String title,
    List<Widget> content,
  ) => <Widget>[
    Text(
      title,
      style: theme.textTheme.headlineMedium,
      textAlign: TextAlign.center,
    ),
    const SizedBox(height: 20),
    ...content.expand((widget) => <Widget>[widget, const SizedBox(height: 10)]),
    const SizedBox(height: 20),
  ];

  List<Widget> _buildTextList(List<String> content) =>
      content.map((text) => Text(text)).toList();

  List<Widget> _buildList(List<String> content) => _buildTextList(content)
      .map(
        (item) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text('●', style: TextStyle(fontSize: 11)),
            ),
            Expanded(child: item),
          ],
        ),
      )
      .toList();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const emphasisStyle = TextStyle(
      fontWeight: FontWeight.w700,
      decoration: TextDecoration.underline,
    );
    return AppScaffold.withTitle(
      title: 'Fragen & Antworten',
      body: ListView(
        padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
        children: <Widget>[
          ..._buildSection(theme, 'Was ist definitiv unerwünscht?', <Widget>[
            ..._buildList([
              'Nazis, Faschos, Rassisten, AfD-Spinner, Reichsbürger, Querdenker, Aluhutträger oder sonstiges, ideologisch rechtes Pack, homo-, trans- oder queerfeindliche und sexistische Arschlöcher, (männliche) Mackerscheiße o.ä. braucht niemand, will niemand, bleibt weg!',
              'Hunde oder andere Haustiere! Ein Festival ist kein Ort für Tiere!',
              'Kein Glas auf dem gesamten Gelände!',
              'Keine Gewalt, aggressives oder übergriffiges Verhalten etc. Seid nett und freundlich zueinander, habt Spaß, ohne Stress und belästigt niemanden! NEIN heißt NEIN!',
            ]),
            ..._buildTextList([
              'Bitte nehmt diese Punkte ernst, denn wir tun es auf jeden Fall und greifen im Notfall durch. Wir wollen schließlich alle ein tolles Festival erleben! Wem irgendetwas von den obigen Punkten auffällt, kann sich jederzeit vertrauensvoll an unsere Security oder Personal wenden. Auch bei allen anderen Sorgen und Nöten stehen euch die Crew am Infostand (Areal im Biergarten) und die Security zur Verfügung. Macht davon Gebrauch!',
            ]),
          ]),
          ..._buildSection(theme, 'Geländeöffnungszeiten', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Ihr könnt ab Mittwoch, den 19.08.2026 ca. 16 Uhr anreisen. Park- und Zeltplatz sind ab dann dauerhaft geöffnet. Wir bitten euch eindringlich ',
                  ),
                  TextSpan(text: 'NICHT', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' eher Anzureisen, da dies den Aufbau stört, unnötig Personal bindet etc. Danke!',
                  ),
                ],
              ),
            ),
            const Text(
              'Das Festivalgelände, mit den Bühnen, Essens-, Getränke- und Merchandise-Ständen, ist ab folgenden Zeiten geöffnet:',
            ),
            const Row(
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Donnerstag:'),
                    Text('Freitag:'),
                    Text('Samstag:'),
                  ],
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('13:30 Uhr'),
                    Text('13:00 Uhr'),
                    Text('12:00 Uhr'),
                  ],
                ),
              ],
            ),
            ..._buildTextList([
              'Die Bar im Biergarten ist rund um die Uhr geöffnet. Dort findet ihr auch den Infostand inkl. Festivalmerchandise, Partyzelt mit Bühne und vieles mehr. Das genaue Programm könnt ihr der Running Order entnehmen. Wir haben diesen „Ort der Ruhe“ bewusst erweitert für noch mehr Spiel, Spaß und Programm. Freut euch drauf!',
            ]),
          ]),
          ..._buildSection(theme, 'Tickets', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Wir sind restlos AUSVERKAUFT! Es gibt also keine Wochenend- oder Tagestickets mehr vor Ort. Bitte reist ',
                  ),
                  TextSpan(text: 'NICHT', style: emphasisStyle),
                  TextSpan(text: ' ohne Karte an!'),
                ],
              ),
            ),
          ]),
          ..._buildSection(theme, 'Zelten & Parken', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Wie in den letzten Jahren auch, ist das Zelten und Parken ',
                  ),
                  TextSpan(text: 'NICHT', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' getrennt. Ihr dürft also neben eurem Auto campieren. Dabei gilt: Achtet auf eure Nachbarn, parkt niemanden zu, beschädigt keine Fahrzeuge. Vermeidet bitte auch zu ausschweifende Campingareale und lasst Platz für Menschen ohne Auto. Unsere Wiesen sind endlich und begrenzt. Jeder möchte sein Stück vom Campingplatzkuchen. Bitte lasst auch Platz für Menschen, die NICHT mit dem Auto anreisen. Es wird diesbezüglich auch hinreichend patrouilliert und eingewiesen. Sollte es doch derartige Vorkommnisse geben, wendet euch bitte an die Security!',
                  ),
                ],
              ),
            ),
            ..._buildTextList([
              'Es gibt in diesem Jahr eine Campingwiese zusätzlich, dass sollte etwaige Platzprobleme etwas entzerren. Wenn es möglich ist, kommt bitte in geschlossenen Gruppen, wenn ihr zusammen campen wollt. Sollte ein Campingplatz schon voll sein, dann aber noch 5 Autos anrollen, die zu irgendeiner Gruppe gehören, ist das für die Mitarbeitenden schwer zu kontrollieren und erzeugt unnötigen Stress.',
              'Traditionell wird es auch in diesem Jahr zu Stoßzeiten kommen, an denen es länger dauern kann, meistens zur „Feierabendzeit“. Beachtet dies bitte und verhaltet euch dementsprechend entspannt. Unsere Crew versucht ihr Möglichstes, aber auch sie sind nur Menschen!',
            ]),
            const Text(
              'Keine Waffen, unnötiges Werkzeug, große Messer, Hämmer etc.!',
              style: emphasisStyle,
            ),
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(text: 'Erlaubt sind normale '),
                  TextSpan(text: 'GUMMIHAMMER', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' in handelsüblicher Größe. Bitte lasst sonstiges Gerät zu Hause (Rasenmäher, Trimmer, Laubbläser etc.), es wird sonst unnötig einkassiert! Der Boden ist kein Beton und Zeltheringe bekommt ihr damit problemlos rein. MESSER bitte in handelsüblicher Größe. Normales Besteck geht klar. Keine Macheten, Fleischermesser o.ä. Sollte es diesbezüglich Probleme geben, wendet euch bitte an den Einlass/ Kassenbereich und man findet mit dem nötigen Feingefühl eine Lösung.',
                  ),
                ],
              ),
            ),
          ]),
          ..._buildSection(theme, 'Essen & Trinken', <Widget>[
            const Text(
              'Auf dem Zeltplatz ist alles an Essen und Trinken erlaubt. Es gibt lediglich 2 Einschränkungen:',
            ),
            const Text(
              'Kein Glas',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            const Text(
              'Füllt bitte ALLES in Plastikbehälter o.ä. um! Auch Gurken, Ketchup, Nutella oder dergleichen. Keine Teelichtgläser, Laternen oder sonstiger Klimbim in und aus Glas. Es wird rigoros aussortiert! All den Kram gibt es auch in Nichtglasbehältern. Die Campingflächen werden über das Jahr landwirtschaftlich genutzt, da hat Glas nichts verloren!',
            ),
            const Text(
              'Kein offenes Feuer',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            const Text(
              'Offenes Feuer ist strengstens verboten! Achtet auf die Natur und die Landschaft, in der wir feiern. Der Sommer ist heiß, der Boden entsprechend trocken.',
            ),
            ..._buildTextList([
              'Es gilt unter allen Umständen: Geht sorgsam und besonnen mit Grills, Zigaretten etc. um. Grillen bitte nicht direkt auf dem Boden, sondern mit entsprechendem Gerät ab 30cm Höhe. Habt im besten Fall bitte einen Feuerlöscher, Wasser- oder Sandeimer zum Löschen parat. Gleiches gilt für Gaskocher. Betrieb nur auf festen und geraden Unterlagen. Zigarettenstummel nicht unachtsam auf den Boden schmeißen. Taschenaschenbecher haben sich für Festivals bewährt. Es gilt die jeweilige Waldbrandstufe zu beachten. Sollte sich vorab etwas ändern, teilen wir euch das unverzüglich mit.',
              'Wir sind bemüht, ein vielfältiges Essensangebot anzubieten. Der Großteil des Angebotes wird von unserer Crew selbst zubereitet. Trotz Inflation sind wir bestrebt, euch faire Preise anzubieten. Sollte es euch also möglich sein, verzichtet einfach auf Grill und Co. und esst bei uns. Von Fleisch, vegetarisch bis vegan sollte für jeden Magen etwas dabei sein. Falls es mal eine Minute länger dauert zu den üblichen Stoßzeiten, vertreibt euch die Zeit mit einem Kaltgetränk und netten Gesprächen!',
              'Es wird in diesem Jahr an einigen Ständen möglich sein auch „cashless“, also mit Karte zu bezahlen. Wer, was, wie und wo können wir derzeit noch nicht genau sagen, also nehmt es bitte erst einmal nur als zusätzlichen Service. Es gilt auch weiterhin: Nur Bares ist Wahres! Loburg bietet zahlreiche Möglichkeiten, an Selbiges zu kommen, falls der Notgroschen für den letzten Pfeffi draufgegangen ist.',
            ]),
          ]),
          ..._buildSection(theme, 'Tiere', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text: 'Tiere haben auf Festivals grundsätzlich absolut ',
                  ),
                  TextSpan(text: 'NICHTS', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' verloren. Wir lieben Tiere. Aus genau diesem Grund ist es ganz klar der falsche Ort für die lieben Vier-, Sechs-, Achtbeiner etc.',
                  ),
                ],
              ),
            ),
            const Text(
              'Es ist zu laut, zu stressig und viel zu anstrengend für die Liebsten, also gebt sie bitte für die Tage eures Besuches in vertrauensvolle Obhut. Danke!',
            ),
          ]),
          ..._buildSection(theme, 'Anfahrt', <Widget>[
            ..._buildTextList([
              'Adresse: Festwiese, 39279 Loburg',
              'Anreise mit Zug:',
            ]),
            ..._buildList([
              'Bis Magdeburg Hauptbahnhof ab Zentraler Omnibus Bahnhof (ZOB) fährt stündlich ein regulärer Bus nach Loburg Zu den Stoßzeiten am Donnerstag und Freitag wird es einen zusätzlichen Bus geben.',
              'Das Taxiunternehmen im Ort weiß Bescheid, hat allerdings keine riesigen Kapazitäten. Stellt euch also auf 10-15min Fußmarsch ein.',
            ]),
            ..._buildTextList(['Anreise mit dem Auto:']),
            ..._buildList([
              'über die A2 Abfahrt Ziesar Beschilderung nach Loburg folgen (L55 – Chausseestraße)',
              'über die A9 Abfahrt Dessau/Roßlau Beschilderung nach Loburg folgen, ab Magdeburg über die B246 Richtung Loburg fahren',
            ]),
            const Text(
              'In Loburg einfach der Ausschilderung folgen!!! (Und bitte lasst die Beschilderung stehen. Festivalposter gibt es, sofern noch vorhanden, am Infostand!)',
            ),
          ]),
          ..._buildSection(
            theme,
            'Toiletten & Duschen',
            _buildTextList([
              'Auch 2026 wieder am Start: Die Dusch- und Kackmaut! Damit könnt ihr das ganze Wochenende per Flatrate unsere sanitären Anlagen rund um die Uhr 24/7 nutzen. Das „sogenannte“ Dixiland befindet sich jeweils auf Camping Area 1 und 2 (siehe Geländeplan). Die Bändchen bekommt ihr am Infostand im Biergarten.',
              'Es wird vor Ort wieder möglich sein, gegen eine geringe Gebühr, die Spültoiletten und Duschen auch einmalig zu nutzen.',
              'Wir wissen, dass das Dixiland mittlerweile etwas in die Jahre gekommen ist. Die Dusch- und Kackmaut wandert daher für das nächste Jahr in die Um- und Neugestaltung des Wasser-Spaß-Paradies. Bis dahin und auch danach gilt weiterhin:',
              'Der Klimawandel ist allgegenwärtig, Wasser ein rares Gut. Geht bitte vernünftig mit den Wasservorräten und der Anlage um. Mutwillig herbeigeführte Verstopfungen oder offene Hähne schaden euch und uns. Ebenso Vandalismus und mutwillige Zerstörung der Anlagen. Der „Luxus“ dieser Sanitäranlagen ist immens teuer. Zu den Stoßzeiten am Morgen kommt es traditionell zu längeren Schlangen. Bleibt bitte freundlich zu unseren Mitarbeitenden, denn die haben teilweise einen echten „Scheissjob“ und tun ihr Bestes!',
              'Für diejenigen, die auf Luxus verzichten können, gibt es natürlich auf dem gesamten Gelände jede Menge Dixi-Toiletten, die regelmäßig gereinigt werden.',
            ]),
          ),
          ..._buildSection(theme, 'Fußball: Blau-Weiß Loburg Saisoneröffnung', <
            Widget
          >[
            const Text(
              'Die Blau-Weißen Störche haben es möglich gemacht und eröffnen mit einem Heimspiel am Samstag die neue Saison der Kreisoberliga Jerichower Land gegen die Mannschaft von Karither SV. Die Loburger sind natürlich schon heiß wie Frittenfett auf das Highlight zum Auftakt der neuen Spielzeit. Auch in diesem Jahr können wir wieder allen Blau-Weiß Loburg Ultras zum Spirit-Festival ein Schmankerl fußballerischer Feinheiten anbieten. Tickets gibt es ab sofort unter: ',
            ),
            Theme(
              data: ThemeData(
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.secondary,
                  ),
                ),
              ),
              child: LinkButton(
                link: Link(
                  url: Uri.parse(
                    'https://pub-loburg.de/events/saisoneroeffnung-blau-weiss-loburg-vs-karither-sv',
                  ),
                ),
                shrink: true,
              ),
            ),
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Um 12 Uhr beginnt der traditionelle Fanmarsch zur Loburger Storchenlandebahn. Dort wird der Bernauer Kneipenchor um 12:30 Uhr das Fest feierlich eröffnen. Um 13:15 Uhr sorgt die Bernauer Fußballchansonlegende der ',
                  ),
                  TextSpan(
                    text: '„Trink und Sing-Gemeinschaft“',
                    style: emphasisStyle,
                  ),
                  TextSpan(
                    text:
                        ' erneut für eine mitreißende Einstimmung auf das Spiel. Danach sind alle Kehlen bestens aufgewärmt und geölt!',
                  ),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(text: 'Das Spiel am Spirit-Wochenende ist ein '),
                  TextSpan(
                    text: 'offizielles Punktspiel',
                    style: emphasisStyle,
                  ),
                  TextSpan(
                    text:
                        '! Daher gibt es für euch ein paar wenige Regeln an die ihr euch halten müsst, damit der Verein nicht in Schwierigkeiten kommt.',
                  ),
                ],
              ),
            ),
            ..._buildList([
              'KEINE BÖLLER!!! Es sind alle Altersgruppen vertreten, auch viele Familien mit kleinen Kindern. Überlasst den großen Knall bitte den Spielern auf dem Platz. Verletzungen, Knalltrauma o.ä. brauch niemand!',
              'Obacht bei Freikörperkultur! Traditionell ist es am Spirit-Wochenende recht warm. Bei dem ein oder anderen sitzt die Hose und das Shirt durch vieles Schwitzen recht locker. Wenn ihr euch also unbedingt genötigt fühlt, euch zu entkleiden, dann belästigt damit bitte keine Unbeteiligten und reibt eure verschwitzen Körper nicht an anderen. Im Zweifelsfall einfach die Klamotten anlassen.',
              'Flitzer! Bezieht sich quasi auf den Punkt davor. Die meist männlichen Geschöpfe, die ihre Kleidung komischerweise irgendwie immer beim Fußball verlieren, rennen dann auch noch gerne über den Rasen. Wenn ihr diesen Drang verspürt, dann nutzt dafür UNBEDINGT die Flächen vor bzw. hinter und neben dem Tor. Rennt ihr über das Spielfeld, kann das zum Spielabbruch führen, eine hohe Geldstrafe nach sich ziehen und das will niemand. Auch hier noch mal der Hinweis, dass viele Kinder anwesend sind. Vielleicht einfach mal mit nem Kostüm versuchen, dass nicht unbedingt Marke „Streichholz“ ist. 😉',
              'Viel trinken! Wie bereits erwähnt, könnte es auch in diesem Jahr wieder knackig heiß werden. Trinken ist also das A und O! Wir haben auch diesmal wieder 2 Bierwagen vor Ort, die euch mit kalten Getränken und kühlem Gerstensaft versorgen. Es soll niemand sagen, man wäre bei einem Spiel in Loburg dehydriert!',
            ]),
            const Text(
              'Haltet euch bitte an diese wenigen Regeln, damit wir gemeinsam einen tollen Fußballnachmittag für alle Fußballenthusiasten erleben können. Die Spirit-Crew und Blau-Weiß Loburg freuen sich schon auf euch.',
            ),
          ]),
          ..._buildSection(
            theme,
            'Jugendschutz (Kinder auf dem Festival)',
            _buildTextList([
              'Wir haben in den letzten Jahren verstärkt auch viele jüngere Gäste mit ihren Eltern auf dem Festival. Die Szene wird älter und produziert Nachwuchs. Wir wollen und können niemandem vorschreiben, die eigenen Kinder mitzunehmen. Es gilt gemeinhin der in Deutschland geltende Jugendschutz, der entsprechend regelt wann, wie, wo Kinder teilnehmen dürfen.',
              'Wir bitten euch einfach darum mit gesundem Menschenverstand abzuwägen, ob bzw. ab wann ihr euren Nachwuchs mit auf ein Punkfestival nehmt, vor allem wenn es mehrere Tage sind.',
            ]),
          ),
          ..._buildSection(
            theme,
            'TOMBOLA AUF DEM SPIRIT-FESTIVAL!',
            _buildTextList([
              'Neben Kaltgetränken, Musik und jeder Menge guter Laune möchten wir in diesem Jahr auch ein kleines Zeichen setzen und gemeinsam etwas Gutes tun. Deshalb gibt es auf dem Spirit 2026 zum ersten Mal eine Tombola für den guten Zweck!',
              'Der komplette Erlös der Tombola geht zu 100 % an den Tierschutzverein Burg e.V.',
              'Wann? Freitag, 12:00 – 15:00 Uhr',
              'Die Tombola findet ausschließlich am Freitag und nur in diesem Zeitraum statt. Also schaut vorbei und sichert euch eure Lose, solange der Vorrat und die Preise reichen!',
              'Wo? Im 24h-Bereich (Biergarten)',
              'So funktionierts:',
              'Los ziehen → Preis gewinnen → Direkt einlösen → Freuen!',
              'Natürlich gibt es jede Menge fantastische Preise: von kleinen Überraschungen wie Stickern, Patches und anderen coolen Kleinigkeiten bis hin zu größeren Merch-Artikeln kann alles dabei sein. Außerdem warten auch einige ganz besondere Preise auf euch. Was das genau ist, verraten wir noch nicht. Dazu folgt in den nächsten Tagen noch ein eigener Beitrag. Nur so viel sei gesagt: Glück haben wird sich definitiv lohnen.',
              'Also kommt vorbei, zieht ein paar Lose und helft mit, etwas Gutes zu tun. Mit etwas Glück nehmt ihr nicht nur einen coolen Preis mit nach Hause, sondern unterstützt gleichzeitig das örtliche Tierheim.',
              'Oi! Für den guten Zweck!',
            ]),
          ),
          ..._buildSection(theme, 'Neu: Schließfächer auf dem Spirit Festival!', <
            Widget
          >[
            ..._buildTextList([
              'In diesem Jahr gibt es auf dem Spirit-Festival erstmals Schließfächer von SafeBOXen powered by Mobile Locker. Ihr findet sie direkt am Eingang zum Infield im Biergarten-Areal.',
              'Für alle, die ihre Wertsachen nicht im Zelt/Camper/Auto lassen wollen, bieten wir einen sicheren Ort der Aufbewahrung. Dort könnt ihr eure Habseligkeiten sicher verstauen und das Festival ganz entspannt genießen. Die Schließfächer sind in zwei Größen (M und L) verfügbar und lassen sich ganz einfach am Terminal vor Ort oder bequem per Smartphone öffnen.',
              'Dank integrierter Stromversorgung könnt ihr außerdem eure Technik-Gadgets bspw. Handys direkt im Schließfach mit bis zu 15 Watt aufladen. Die gesamte Anlage wird während der Veranstaltung betreut.',
              'Wir empfehlen euch, euer Schließfach bereits vorab online zu reservieren. Sollten noch Fächer verfügbar sein, könnt ihr diese selbstverständlich auch während des Festivals direkt vor Ort buchen.',
              'Schließfach jetzt reservieren unter:',
            ]),
            Theme(
              data: ThemeData(
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.secondary,
                  ),
                ),
              ),
              child: LinkButton(
                link: Link(
                  url: Uri.parse(
                    'https://spirit-festival.app.mobilelocker.eu/',
                  ),
                ),
                shrink: true,
              ),
            ),
            Text('In diesem Sinne, viel Spaß beim Spirit 2026!'),
          ]),
        ],
      ),
    );
  }
}
