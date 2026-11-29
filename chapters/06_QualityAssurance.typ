#import "@preview/ost-ifs-thesis:1.0.0": styled-table

= Validierung

== Guidelines

#lorem(35)

== Experimente


=== Statistische und dynamische Analyse


=== Live-Analyse

#pagebreak()

=== Personentests

==== Teil 1

In diesem Experiment wird die Täuschungsfähigkeit der Phishing-Landing-Page an 10 verschiedenen Personen geprüft. Falls die Testperson überzeugt werden kann, ihre E-Mail-Adresse sowie ihr Passwort auf der Phishing-Landing-Page einzugeben, gilt der Testversuch als Erfolg. Falls die Testperson aufgrund des Designs misstrauisch wird und ihre Zugangsdaten nicht eingeben möchte, hat sie den Test bestanden; der Testversuch gilt jedoch als Misserfolg.

Da die Entwicklung einer überzeugenden Phishing-E-Mail nicht Teil dieser Arbeit ist, werden die Testpersonen mit einer anderen Art von _Social-Engineering_ dazu aufgefordert, den Phishing-Link zu öffnen und ihre Zugangsdaten einzugeben.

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

Genau wie die Verfasser einer Phishing-E-Mail muss auch hier die Zielperson davon überzeugt werden, ihre Zugangsdaten auf der Phishing-Landing-Page einzugeben. Um die Glaubwürdigkeit der Schulmanagement-Webseite zu erhöhen, wurde allen Testpersonen eine grobe Version dieses Skripts präsentiert:

`Dieses Semester arbeite ich an einer Webseite im Rahmen eines Moduls an der Ostschweizer Fachhochschule. Damit die Qualität der Webseite sichergestellt wird, führe ich Tests durch und hole Feedback von Personen ein, damit das Endprodukt für die Endnutzer den grössten Mehrwert bringt. Die Webseite ist eine Plattform, die es Schulen ermöglicht, ihr Lager, ihre Hardware und diverse Ausrüstungen zu tracken und neue Ausrüstung zu kaufen, damit sie die Übersicht behalten und ihr Budget optimieren können.

Die Webseite ist noch nicht fertig und im Wesentlichen eine Testversion. Damit ich dir eine Einladung schicken kann, benötige ich deine E-Mail-Adresse -- am besten eine Microsoft-E-Mail-Adresse. Somit wird die Webseite exklusiv für dich freigeschaltet.`

#pagebreak()

==== Psychologie der Testmethodik

Vertrauen ist ein zentrales Element jedes _Social-Engineering_-Versuchs. Besonders überzeugend sind Angriffe, die Vertrauen zur Zielperson aufbauen, um sie zu einer Handlung zu bewegen @hadnagy-social-engineering.

Alle Testpersonen werden gemäss Skript dazu aufgefordert, Feedback zu geben. Das signalisiert eine Bereitschaft seitens des Testleiters, Feedback und Kritik anzunehmen. Dies kann der Zielperson ein Gefühl vermitteln, Einfluss auf den Testleiter zu haben. Es ist daher denkbar, dass sie weniger aufmerksam auf Gefahren achtet. In diesem Test wird dies als Annahme behandelt und nicht gesondert überprüft.

Die exklusive Freischaltung der Webseite für die Zielperson wirkt wie Sonderbehandlung. Nach dem Knappheitsprinzip von Cialdini @cialdini-influence[Kap. 7] wirkt Exklusivität attraktiv. Als psychologischer Hintergrund gilt das grundlegende Bedürfnis des Menschen nach Zugehörigkeit Baumeister et al. @baumeister-leary-belong. Übertragen auf diesen Test ist denkbar, dass sich die Zielperson durch die Sonderbehandlung gesehen und wertgeschätzt fühlt.

Hinzu kommt, dass die Testpersonen bereit sind, beim Testen der Schulmanagement-Webseite mitzuhelfen. Alle Testpersonen haben bereits eine persönliche Beziehung mit dem Testleiter, was die Vertrautheit und Sympathie erhöht und damit auch die Bereitschaft, ihm zu folgen @cialdini-influence[Kap. 5].

Zugegebenermassen bildet dieser Test die Reaktionen des Empfängers einer echten Phishing-E-Mail nicht vollständig realitätsgetreu ab. Aus rechtlichen und ethischen Gründen wäre das Verschicken von Phishing-E-Mails an mehrere Testpersonen, ohne dass sie zuvor informiert worden wären, problematisch. Trotzdem beinhaltet die Testmethodik viele Elemente der _Social-Engineering_-Techniken, die Betrüger beim Verschicken von Phishing-E-Mails verwenden. Insgesamt werden bei dieser Testmethodik ähnliche _Social-Engineering_-Techniken von versierten Verfassern eingesetzt, nämlich das Ausnutzen einer vertrauten Beziehung, das Gefühl der Sonderbehandlung und die Ausnutzung der Hilfsbereitschaft und des Vertrauens einer kooperativen Zielperson.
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
    [In Ausbildung], [Business and Administration (Bachelor)],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [22],
    [Browser], [Firefox],
    [Gerät], [Smartphone],
    [Ergebnis], [Die Testperson erhält den Link und klickt darauf.],
    [Bemerkungen], [Die Buttons funktionierten nicht. E-Mail-Adresse und Passwort wurden eingegeben. Die Domain login.secureintact.ch kam ihm komisch vor, ansonsten fiel ihm nichts auf. Das Hintergrundbild wirkte etwas seltsam, aber nicht auffällig genug, um Verdacht zu schöpfen. Es ist ihm nicht in den Sinn gekommen, dass es sich nicht um die echte Microsoft-Login-Webseite handelt. In Firefox und Edge wurde die Person nicht weitergeleitet. Visuell sieht die Seite dem Original sehr ähnlich.],
    [\# Erkannte Unterschiede], [1]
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

Kevin
#figure(
  caption: [Resultat des zehnten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nummer], [10],
    [Höchster Bildungsgrad], [Informatik (Bachelor)],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [23],
    [Browser], [Zen],
    [Reaktion], [Zugangsdaten nicht eingegeben.],
    [Bemerkungen], [Die Testperson hat die Webseite zuerst vorsichtig im Inkognito-Modus geöffnet und wurde dabei zum echten Microsoft-Login weitergeleitet. Als sie skeptisch wurde, probierte sie die verschiedenen Buttons auf der Webseite aus -- es passierte aber nichts. Der Hintergrund sieht professionell aus. Die Umrahmung des E-Mail-Felds ist zu klein. Sie findet, dass der Next-Button bei Schritt 2 zu gross sei (obwohl das bei Microsoft gleich ist). Idee: Bei den Buttons auf eine 404-Seite weiterleiten. Eventuell sollte das Passwort schon während der Eingabe zusammen mit der E-Mail-Adresse übermittelt werden.],
    [\# Erkannte Unterschiede], [2],
  ),
)


==== Auswertung

