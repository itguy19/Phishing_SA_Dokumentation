#import "@preview/ost-ifs-thesis:1.0.0": styled-table

= Validierung

== Guidelines

#lorem(35)

== Experimente

#lorem(35)

== Testing

#lorem(40)


== Experimente


=== Statistische und dynamische Analyse


=== Live-Analyse

#pagebreak()

=== Personentests

==== Teil 1

In diesem Experiment wird die Täuschungsfähigkeit der Phishing-Landing-Page an 10 verschiedenen Personen geprüft. Falls die Testperson überzeugt werden kann, ihre E-Mail-Adresse sowie ihr Passwort auf der Phishing-Landing-Page einzugeben, gilt der Testversuch als Erfolg. Falls die Testperson aufgrund des Designs misstrauisch wird und ihre Zugangsdaten nicht eingeben möchte, hat sie den Test bestanden; der Testversuch gilt jedoch als Misserfolg.

Da die Entwicklung einer überzeugenden Phishing-E-Mail nicht Teil dieser Arbeit ist, werden die Testpersonen mit einer anderen Art von _Social Engineering_ dazu aufgefordert, den Phishing-Link zu öffnen und ihre Zugangsdaten einzugeben.

Ziel ist es, die Zielperson davon zu überzeugen, dass sie an der Entwicklung einer Schulmanagement-Webseite mitwirken kann und dass sie die Aufgabe hat, Feedback bezüglich der Webseite zu geben. Die Schulmanagement-Webseite existiert nicht; sie ist im Wesentlichen eine gute Deckgeschichte, um das Microsoft-Login zu rechtfertigen. Hierbei wird beobachtet, wie die Testperson auf die Phishing-Landing-Page reagiert, auch im Hinblick auf die Deckgeschichte.

Bei den Testversuchen wird eine spezielle Version der Phishing-Landing-Page verwendet, die eingegebene Passwörter nicht an den GoPhish-Server schickt, sondern nur lokal ein Pop-Up anzeigt -- das heisst, die Zugangsdaten der Testpersonen gelangen in keiner Art und Weise auf den GoPhish-Server.

#figure(
  image("/assets/pop-up-alert.png", width: 70%),
  caption: [Pop-Up bei einem Anmeldeversuch.]
)

#pagebreak()

Sobald die Testperson sich auf der Phishing-Landing-Page befindet, gibt es folgende Szenarien, wie sie reagieren kann:

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge, shapes.diamond

#figure(
  diagram(
    spacing: 3em,
    node-corner-radius: 4pt,
    node-stroke: .6pt,

    node((0,0), [Die Testperson erhält den Link\ und klickt darauf.], shape: diamond),

    edge((0,0), (-0.9,1), "-|>"),
    node((-0.9,1), [Die Testperson gibt ihre Zugangsdaten\ ohne weitere Fragen ein.]),

    edge((0,0), (0,1), "-|>"),
    node((0,1), [Die Testperson ist anfangs skeptisch,\ gibt jedoch trotzdem ihre\ Zugangsdaten ein.]),

    edge((0,0), (0.9,1), "-|>"),
    node((0.9,1), [Die Testperson will ihre\ Zugangsdaten nicht eingeben.]),
  ),
  caption: [Mögliche Reaktionen einer Testperson nach dem Klick auf den Phishing-Link.],
) <testperson-reaktionen>



Nach dem Testversuch werden alle Testpersonen über die wahre Absicht des Tests aufgeklärt. Falls Zugangsdaten eingegeben wurden, wird die Person zusätzlich über die Gefahren von Phishing informiert.

#pagebreak()

==== Teil 2

Nach dem ersten Teil des Experiments wird die Testperson gefragt, welche Elemente und Komponenten der Phishing-Landing-Page sie merkwürdig oder verdächtig gefunden haben. Sie sollte an dieser Stelle die Phishing-Landing-Page nicht mit dem legitimen Microsoft-Login vergleichen; sie sollte sich lediglich auf ihre eigenen Gefühle, Eindrücke und ihr Wissen stützen.

Die Erkenntnisse der Testpersonen werden während der Durchführung dokumentiert und anschliessend ausgewertet. Für die Übersicht wurde eine durchnummerierte Liste aller Unterschiede zwischen dem legitimen und der Phishing-Microsoft-Login mit den jeweils zugehörigen Screenshots erstellt. 

#figure(
  caption: [Liste der Unterschiede zwischen dem legitimen und dem Phishing-Microsoft-Login.],
  styled-table(
    columns: (4.3cm, 1fr),
    header: ("Nummer", "Beschreibung"),

    [1], [Das Hintergrundbild ist anders.],
    [2], [Die Farben des Microsoft-Logos wurden geändert.],
    [3], [Der Text im Input-Feld beim ersten Schritt des Logins ist geändert. Anstatt "Email, phone, or Skype" steht jetzt "Email or phone number".],
    [4], [Die erste Zeile unter dem Input-Feld enthält eine geänderte Version des Originaltexts: Anstatt "No account? Create one!" steht "Don't have an account? Create one!"],
    [5], [Der "Back"-Knopf fehlt auf der Phishing-Landing-Page, da es verhindert werden soll, dass die Zielperson die Webseite verlässt.],
    [6], [Das Schlüssel-Symbol sieht anders aus und die Einrückung von links fehlt.],
    [7], [Die Ecken der weissen Karten sind nicht abgerundet.],
    [8], [Die abgerundete graue Box der zuvor eingegebenen E-Mail-Adresse ist auf der legitimen Microsoft-Webseite weiss.],
    [9], [Beim Passwort-Input-Feld fehlt das Augen-Symbol in der rechten Ecke.],
    [10], [Die Info-Bar unten auf der Webseite fehlt komplett.],
  ),
)

#figure(
  caption: [Unterschiede Phishing-Microsoft-Login (1/2), Zoom: 250%.],
  image("/assets/schritt-1-unterschiede.png")
)

#figure(
  caption: [Unterschiede Phishing-Microsoft-Login (2/2), Zoom: 250%.],
  image("/assets/schritt-2-unterschiede.png")
)


#pagebreak()

==== Skript

Genau wie die Autoren einer Phishing-E-Mail muss auch hier die Zielperson davon überzeugt werden, ihre Zugangsdaten auf der Phishing-Landing-Page einzugeben. Um die Glaubwürdigkeit der Schulmanagement-Webseite zu erhöhen, wurde allen Testpersonen eine grobe Version dieses Skripts präsentiert:

`Dieses Semester arbeite ich an einer Webseite im Rahmen eines Moduls an der Ostschweizer Fachhochschule. Damit die Qualität der Webseite sichergestellt wird, führe ich Tests durch und hole Feedback von Personen ein, damit das Endprodukt für die Endnutzer den grössten Mehrwert bringt. Die Webseite ist eine Plattform, die es Schulen ermöglicht, ihr Lager, ihre Hardware und diverse Ausrüstungen zu tracken und neue Ausrüstung zu kaufen, damit sie die Übersicht behalten und ihr Budget optimieren können.

Die Webseite ist noch nicht fertig und im Wesentlichen eine Testversion. Damit ich dir eine Einladung schicken kann, benötige ich deine E-Mail-Adresse -- am besten eine Microsoft-E-Mail-Adresse. Somit wird die Webseite exklusiv für dich freigeschaltet.`

#pagebreak()

==== Psychologie der Testmethodik

Vertrauen ist ein zentrales Element jeglicher Art von _Social Engineering_-Versuchen. Die überzeugendsten Versuche sind immer jene, die Vertrauen zur Zielperson aufbauen, um sie zu einer Handlung zu bewegen.

Alle Zielpersonen werden anhand des Skripts dazu aufgefordert, Feedback zu geben. Das zeigt eine gewisse Bereitschaft seitens des Entwicklers, Feedback und Kritik von der Testperson anzunehmen. Diese Tatsache vermittelt der Zielperson eine Art Machtgefühl gegenüber dem Entwickler und versetzt sie in einen Gemütszustand, in dem sie nicht mehr so aufmerksam nach Gefahren Ausschau hält.

Der Umstand, dass die Webseite exklusiv für die Zielperson freigeschaltet wird, vermittelt eine Art Sonderbehandlung. Da Menschen gerne speziell behandelt werden und Exklusivität schätzen, fühlen sie sich dadurch gesehen und akzeptiert.

Selbstverständlich kommt auch der Faktor hinzu, dass die Testpersonen Bereitschaft zeigen, bei der Entwicklung der Schulmanagement-Webseite mitzuhelfen. Genau solche "guten" Menschen werden bei Phishing-Versuchen gezielt ins Visier genommen, da sie aufgrund ihres Charakters mit höchster Wahrscheinlichkeit kooperieren.

#pagebreak()

==== Durchführung

Kelen
#figure(
  caption: [Resultat des ersten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [1],
    [In der Ausbildung], [Betriebsökonomie Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [23],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Nerojan
#figure(
  caption: [Resultat des zweiten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [2],
    [In der Ausbildung], [Wirtschaftsinformatik Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [25],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Marci
#figure(
  caption: [Resultat des dritten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [3],
    [In der Ausbildung], [Maschinenbau Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [19],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Bazsi
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [4],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Bianka
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [5],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Anna
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [6],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Silas
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [7],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

Lorris
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [8],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)


Jasmin
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [9],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)


Szabi
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [10],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)


Szabi
#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [10],
    [Höchster Bildungsgrad], [Internationale Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [],
    [Reaktion], [],
    [Kommentar], [],
  ),
)

=== Auswertung

