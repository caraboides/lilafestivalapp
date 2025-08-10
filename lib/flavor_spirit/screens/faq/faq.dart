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
              'Nazis, Faschos, Rassisten, AFD-Spinner, Reichsbürger, Querdenker, Aluhutträger oder sonstiges, ideologisch rechtes Pack, homo-/transphobe, queerfeindliche und sexistische Arschlöcher, Mackerscheisse o.ä. Braucht niemand, will niemand, bleibt weg!',
              'Hunde oder andere Haustiere! Ein Festival ist kein Ort für'
                  ' Tiere!',
              'Kein Glas auf dem gesamten Gelände!',
              'Keine Gewalt, aggressives oder übergriffiges Verhalten etc. Seid'
                  ' nett und freundlich zueinander, habt einfach Spaß, kein'
                  ' Stress und belästigt niemanden! Nein heißt Nein!',
            ]),
            ..._buildTextList([
              'Bitte nehmt diese Punkte ernst, denn wir tun es auf jeden Fall und greifen im Notfall durch. Wir wollen schließlich alle ein tolles Festival erleben! Wem irgendetwas von den obigen Punkten auffällt, kann sich jederzeit vertrauensvoll an unsere Security/ Personal wenden. Auch bei allen anderen Sorgen und Nöten stehen euch die Crew am Infostand (Areal im Biergarten) und die Security zur Verfügung. Macht davon Gebrauch!',
            ]),
          ]),
          ..._buildSection(theme, 'Geländeöffnungszeiten', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Ihr könnt ab Mittwoch, den 13.08.2024 ca. 16 Uhr'
                        ' anreisen. Park- und Zeltplatz sind ab dann dauerhaft'
                        ' geöffnet. Wir bitten euch eindringlich ',
                  ),
                  TextSpan(text: 'NICHT', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' eher Anzureisen, da dies den Aufbau stört, unnötig'
                        ' Personal bindet etc. Danke!',
                  ),
                ],
              ),
            ),
            const Text(
              'Das Festivalgelände, mit den Bühnen, Essens-, Getränke- und'
              ' Merchandise-Ständen, ist ab folgenden Zeiten geöffnet:',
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
                    Text('13 Uhr'),
                    Text('11 Uhr'),
                    Text('11 Uhr'),
                  ],
                ),
              ],
            ),
            ..._buildTextList([
              'Der Biergarten ist von 9 Uhr - 5 Uhr geöffnet. Dort findet ihr'
                  ' auch den Infostand, Festivalmerchandise andere'
                  ' Merchverkäufer, das Partyzelt mit Bühne und vieles vieles'
                  ' mehr. Das genaue Programme könnt ihr der Running Order'
                  ' entnehmen. Wir haben diesen „Ort der Ruhe“ bewusst'
                  ' erweitert für noch mehr Spaß. Freut euch drauf!',
            ]),
          ]),
          ..._buildSection(theme, 'Tickets', <Widget>[
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(
                    text:
                        'Wir sind restlos AUSVERKAUFT! Es gibt also keine'
                        ' Wochenend- oder Tagestickets mehr vor Ort. Bitte'
                        ' reist ',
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
                        'Wie in den letzten Jahren auch, ist das Zelten und'
                        ' Parken ',
                  ),
                  TextSpan(text: 'NICHT', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' getrennt. Ihr dürft also neben eurem Auto campieren.'
                        ' Dabei gilt: Achtet auf eure Nachbarn, parkt niemanden'
                        ' zu, beschädigt keine Fahrzeuge. Vermeidet bitte auch'
                        ' zu ausschweifende Campingareale und lasst Platz für'
                        ' Menschen ohne Auto. Unsere Wiesen sind endlich und'
                        ' begrenzt. Jeder möchte sein Stück vom'
                        ' Campingplatzkuchen. Bitte lasst auch Platz für'
                        ' Menschen, die NICHT mit dem Auto anreisen und'
                        ' entsprechend nur mit Zelt anreisen. Es wird'
                        ' diesbezüglich auch hinreichend patrouilliert und'
                        ' eingewiesen. Sollte es  doch derartige Vorkommnisse'
                        ' geben, wendet euch bitte an die Security!',
                  ),
                ],
              ),
            ),
            ..._buildTextList([
              'Es gibt in diesem Jahr eine Campingwiese zusätzlich, dass sollte'
                  ' etwaige Platzprobleme etwas entzerren. Wenn es möglich ist,'
                  ' kommt bitte in geschlossenen Gruppen, wenn ihr zusammen'
                  ' campen wollt. Sollte ein Campingplatz schon voll sein, dann'
                  ' aber noch 5 Autos anrollen, die zu irgendeiner Gruppe'
                  ' gehören, ist das für die Mitarbeitenden schwer zu'
                  ' kontrollieren und erzeugt unnötigen Stress.',
              'Traditionell wird es auch in diesem Jahr zu Stoßzeiten kommen,'
                  ' an denen es länger dauern kann, meistens zur'
                  ' „Feierabendzeit“. Beachtet dies bitte und verhaltet euch'
                  ' dementsprechend entspannt. Unsere Crew versucht ihr'
                  ' Möglichstes, aber sind auch nur Menschen!',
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
                        ' in handelsüblicher Größe. Bitte lasst sonstiges Gerät zu Hause (Rasenmäher, Trimmer, Laubbläser etc.), es wird sonst unnötig einkassiert! Der Boden ist kein Beton und Zeltheringe bekommt ihr damit problemlos rein. MESSER bitte in handelsüblicher Größe. Normales Besteck geht klar. Keine Macheten, Fleischermesser o.ä. Sollte es diesbezüglich Probleme geben, wendet euch bitte an den Einlass/ Kassenbereich und man findet mit dem nötigen Feingefühl eine Lösung!',
                  ),
                ],
              ),
            ),
          ]),
          ..._buildSection(theme, 'Essen & Trinken', <Widget>[
            const Text(
              'Auf dem Zeltplatz ist alles an Essen und Trinken erlaubt. Es'
              ' gibt lediglich 2 Einschränkungen:',
            ),
            const Text(
              'Kein Glas',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            const Text(
              'Füllt bitte ALLES in Plastikbehälter o.ä. um! Auch Gurken,'
              ' Ketchup, Nutella oder dergleichen. Keine Teelichtgläser,'
              ' Laternen oder sonstiger Klimbim in und aus Glas. Es wird'
              ' rigoros aussortiert! All den Kram gibt es auch in'
              ' Nichtglasbehältern. Die Campingflächen werden über das Jahr'
              ' landwirtschaftlich genutzt, da hat Glas nichts verloren!',
            ),
            const Text(
              'Kein offenes Feuer',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
              ),
            ),
            const Text(
              'Offenes Feuer ist strengstens verboten! Achtet auf die Natur und'
              ' die Landschaft in der wir feiern. Der Sommer ist heiß, der'
              ' Boden entsprechend trocken.',
            ),
            ..._buildTextList([
              'Es gilt unter allen Umständen: Geht sorgsam und besonnen mit'
                  ' Grills, Zigaretten etc. um. Grillen bitte nicht direkt auf'
                  ' dem Boden, sondern mit entsprechendem Gerät ab 30cm Höhe.'
                  ' Habt im besten Fall bitte einen Feuerlöscher, Wasser- oder'
                  ' Sandeimer zum Löschen parat. Gleiches gilt für Gaskocher.'
                  ' Betrieb nur auf festen und geraden Unterlagen.'
                  ' Zigarettenstummel nicht unachtsam auf den Boden schmeißen.'
                  ' Taschenaschenbecher haben sich für Festivals bewährt. Es'
                  ' gilt die jeweilige Waldbrandstufe zu beachten. Sollte sich'
                  ' vorab etwas ändern, teilen wir euch das unverzüglich mit.',
              'Wir sind bemüht, ein vielfältiges Essensangebot anzubieten. Der'
                  ' Großteil des Angebotes wird von unserer Crew selbst'
                  ' zubereitet. Trotz Inflation sind wir bemüht euch faire'
                  ' Preise anzubieten. Sollte es euch also möglich sein,'
                  ' verzichtet einfach auf Grill und Co. und esst bei uns. Von'
                  ' Fleisch, vegetarisch bis vegan sollte für jeden Magen etwas'
                  ' dabei sein. Falls es mal eine Minute länger dauert zu den'
                  ' üblichen Stoßzeiten, vertreibt euch die Zeit mit einem'
                  ' Kaltgetränk und netten Gesprächen!',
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
                        ' verloren. Wir lieben Tiere. Aus genau diesem Grund'
                        ' ist es ganz klar der falsche Ort für die lieben'
                        ' Vier-, Sechs-, Achtbeiner etc.',
                  ),
                ],
              ),
            ),
            const Text(
              'Es ist zu laut, zu stressig und viel zu anstrengend für die'
              ' Liebsten, also gebt sie bitte für die Tage eures Besuches'
              ' in vertrauensvolle Obhut. Danke!',
            ),
          ]),
          ..._buildSection(theme, 'Anfahrt', <Widget>[
            ..._buildTextList([
              'Adresse: Festwiese, 39279 Loburg',
              'Anreise mit Zug:',
              'Bis Magdeburg Hauptbahnhof, danach gilt:',
              'Auch in diesem Jahr ermöglicht die Nahverkehrsgesellschaft'
                  ' Jerichower Land zusätzliche Kapazitäten ab ZOB Magdeburg'
                  ' nach Loburg auf der Linie 720, Haltestelle Loburg'
                  ' Bahnhofstraße. Von dort sind es zu Fuß ca. 15min zum'
                  ' Gelände.',
            ]),
            ..._buildList([
              'Mittwoch und Freitag: normaler Fahrplan mit stündlichen Bussen'
                  ' zwischen 6 und 23 Uhr',
              'Donnerstag zwischen 10 und 17 Uhr: Busse fahren alle 30 Minuten'
                  ' fahren, danach jede Stunde (letzte Abfahrt 22:22 Uhr ab'
                  ' Magdeburg)',
              'Sonntagvormittag: zwischen 09 Uhr und 13 Uhr insgesamt 7'
                  ' Rückfahrten nach Magdeburg, danach gilt normaler Fahrplan'
                  ' im Zweistunden-Takt',
              'Deutschland-Ticket ist regulär gültig. Einzelfahrscheine gibt es'
                  ' beim Busfahrer für ca. 7€ (nur Barzahlung)!',
            ]),
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: const [
                  TextSpan(text: 'ACHTUNG:', style: emphasisStyle),
                  TextSpan(text: ' Es herrscht striktes '),
                  TextSpan(text: 'RAUCHVERBOT', style: emphasisStyle),
                  TextSpan(
                    text:
                        ' in den Bussen. Haltet euch bitte daran und'
                        ' hinterlasst die Fahrzeuge ',
                  ),
                  TextSpan(text: 'SAUBER', style: emphasisStyle),
                  TextSpan(
                    text:
                        ', ansonsten können wir den Service nicht mehr'
                        ' anbieten!',
                  ),
                ],
              ),
            ),
            ..._buildTextList([
              'Auch das Taxiunternehmen im Ort weiß Bescheid, hat allerdings'
                  ' keine riesigen Kapazitäten.',
              'Anreise mit dem Auto:',
            ]),
            ..._buildList([
              'über die A2 Abfahrt Ziesar Beschilderung nach Loburg folgen (L55'
                  ' - Chausseestraße)',
              'über die A10 Abfahrt Dessau/Roßlau Beschilderung nach Loburg'
                  ' folgen',
              'ab Magdeburg über die B246 Richtung Loburg fahren',
            ]),
            const Text(
              'In Loburg einfach der Ausschilderung folgen!!! (Und bitte lasst'
              ' die Beschilderung stehen. Festivalposter gibt es, sofern'
              ' vorhanden, am Infostand!)',
            ),
          ]),
          ..._buildSection(
            theme,
            'Toiletten & Duschen',
            _buildTextList([
              'Auch 2025 wieder am Start: Die Dusch- und Kackmaut! Damit könnt ihr das ganze Wochenende per Flatrate unsere sanitären Anlagen rund um die Uhr 24/7 nutzen. Das „sogenannte“ Dixiland befindet sich jeweils auf Camping Area 1 und 2 (siehe Geländeplan). Die Bändchen bekommt ihr am Infostand im Biergarten.',
              'Es wird vor Ort wieder möglich sein, gegen eine geringe Gebühr,'
                  ' die Spültoiletten und Duschen auch einmalig zu nutzen.',
              'Auch bei Sanitär gilt: Der Klimawandel ist allgegenwärtig,'
                  ' Wasser ein rares Gut. Geht bitte vernünftig mit den'
                  ' Wasservorräten und der Anlage um. Mutwillig herbeigeführte'
                  ' Verstopfungen oder offene Hähne schaden euch und uns.'
                  ' Ebenso Vandalismus und mutwillige Zerstörung der Anlagen.'
                  ' Der „Luxus“ dieser Sanitäranlagen ist immens teuer und wir'
                  ' wollen länger was davon. Zu den Stoßzeiten am Morgen kommt'
                  ' es traditionell zu längeren Schlangen. Bleibt bitte'
                  ' freundlich zu unseren Mitarbeitenden, denn die haben'
                  ' teilweise einen echten „Scheissjob“ und tun ihr Bestes!',
              'Für diejenigen, die auf Luxus verzichten können, gibt es'
                  ' natürlich auf dem gesamten Gelände jede Menge'
                  ' Dixi-Toiletten, die regelmäßig gereinigt werden. ',
            ]),
          ),
          ..._buildSection(theme, 'Fußball: Blau-Weiß Loburg Saisoneröffnung', <
            Widget
          >[
            const Text(
              'Die Blau-Weißen Störche haben es möglich gemacht und eröffnen'
              ' mit einem Heimspiel am Samstag die neue Saison der'
              ' Kreisoberliga Jerichower Land gegen die Mannschaft von SV'
              ' Traktor Tucheim. Die Loburger sind natürlich schon heiß wie'
              ' Frittenfett auf das Highlight zum Auftakt neuen Saison. Auch in'
              ' diesem Jahr können wir wieder allen Blau-Weiß Loburg Ultras zum'
              ' Spirit-Festival ein Schmankerl fußballerischer Feinheiten'
              ' anbieten. Tickets gibt es ab sofort unter:',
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
                    'https://www.eventbrite.de/e/saisonauftakt-blau-wei-loburg-gegen-traktor-tucheimtickets-1458494278649?aff=ebdssbdestsearch',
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
                        'Der traditionelle Fanmarsch erfolgt bereits ab 12:30'
                        ' Uhr. Um 13 Uhr spielt als besonderes Highlight und'
                        ' zur Einstimmung auf das Spiel die Bernauer'
                        ' Fussballchansonlegende der ',
                  ),
                  TextSpan(
                    text: '„Trink und Sing-Gemeinschaft“',
                    style: emphasisStyle,
                  ),
                  TextSpan(
                    text:
                        '. Danach sollten alle Kehlen aufgewärmt und geölt'
                        ' sein!',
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
                        '! Daher gibt es für euch ein paar wenige Regeln an die'
                        ' ihr euch halten müsst, damit der Verein nicht in'
                        ' Schwierigkeiten kommt',
                  ),
                ],
              ),
            ),
            ..._buildList([
              'KEINE BÖLLER!!! Es sind alle Altersgruppen vertreten, auch viele'
                  ' Familien mit kleinen Kindern. Überlasst den großen Knall'
                  ' bitte den Spielern auf dem Platz. Verletzungen, Knalltrauma'
                  ' o.ä. brauch niemand!',
              'Obacht bei Freikörperkultur! Traditionell ist es am'
                  ' Spirit-Wochenende recht warm. Bei dem ein oder anderen'
                  ' sitzt die Hose und das Shirt durch vieles Schwitzen recht'
                  ' locker. Wenn ihr euch also unbedingt genötigt fühlt euch zu'
                  ' entkleiden, dann belästigt damit bitte keine Unbeteiligten'
                  ' und reibt eure verschwitzen Körper nicht an anderen. Im'
                  ' Zweifelsfall einfach die Klamotten anlassen.',
              'Flitzer! Bezieht sich quasi auf den Punkt davor. Die meist'
                  ' männlichen Geschöpfe, die ihre Kleidung komischerweise'
                  ' irgendwie immer beim Fußball verlieren, rennen dann auch'
                  ' noch gerne über den Rasen. Wenn ihr diesen Drang verspürt,'
                  ' dann nutzt dafür UNBEDINGT die Flächen vor bzw. hinter und'
                  ' neben dem Tor. Rennt ihr über das Spielfeld, kann das zum'
                  ' Spielabbruch führen, eine hohe Geldstrafe nach sich ziehen'
                  ' und das will niemand. Auch hier noch mal der Hinweis, dass'
                  ' viele Kinder anwesend sind. Vielleicht einfach mal mit nem'
                  ' Kostüm versuchen, dass nicht unbedingt Marke „Streichholz“'
                  ' ist.',
              'Viel trinken! Wie bereits erwähnt, könnte es auch in diesem Jahr'
                  ' wieder knackig heiß werden. Trinken ist also das A und O!'
                  ' Wir haben auch diesmal wieder 2 Bierwagen vor Ort, die euch'
                  ' mit kalten Getränken und kühlem Gerstensaft versorgen. Es'
                  ' soll niemand sagen man wäre bei einem Spiel in Loburg'
                  ' dehydriert!',
            ]),
            const Text(
              'Haltet euch bitte an diese wenigen Regeln, damit wir gemeinsam'
              ' einen tollen Fußballnachmittag für alle Fußballenthusiasten'
              ' erleben können. Die Spirit-Crew und Blau-Weiß Loburg freuen'
              ' sich schon auf euch.',
            ),
          ]),
          ..._buildSection(
            theme,
            'Jugendschutz (Kinder auf dem Festival)',
            _buildTextList([
              'Wir haben in den letzten Jahren verstärkt auch viele jüngere Gäste mit ihren Eltern auf dem Festival. Die Szene wird älter und produziert Nachwuchs. Wir wollen und können niemandem vorschreiben die eigenen Kinder mitzunehmen. Es gilt gemeinhin der in Deutschland geltende Jugendschutz, der entsprechend regelt wann/ wie/ wo Kinder entsprechend teilnehmen dürfen.',
              'Wir bitte euch einfach darum mit gesundem Menschenverstand'
                  ' abzuwägen, ob bzw. ab wann ihr euren Nachwuchs mit auf ein'
                  ' Punkfestival nehmt, vor allem wenn es mehrere Tage sind. ',
            ]),
          ),
        ],
      ),
    );
  }
}
