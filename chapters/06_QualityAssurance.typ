#import "@preview/ost-ifs-thesis:1.0.0": styled-table

= Validierung

== Auswertung der funktionalen Anforderungen

#figure(
  caption: [Auswertung der funktionalen Anforderungen.],
  styled-table(
    columns: (auto, 1fr, 0.35fr, 1fr),
    header: ("ID", "Requirement", "Status", "Begründung / Nachweis"),

    [FR-1], [VirusTotal-Erkennungsbaseline], [unerfüllt], [Diese Anforderung erwies sich als wenig praktikabel. Ausser wenn die Microsoft-Login-Webseite für einen Phishing-Versuch geklont wurde, erkennt VirusTotals statische Analyse Phishing-Dateien nicht; besser funktionieren URLs.],
    [FR-2], [GoPhish in der Infrastruktur], [erfüllt], [Die GoPhish-Instanz wurde auf Azure mithilfe von Ansible erfolgreich installiert und getestet. Mehrere Phishing-Simulationen sind durchgeführt worden.],
    [FR-3], [Verhalten der Phishing-Landing-Page nach Veröffentlichung], [erfüllt], [Scanner- und Client-Zugriffe sind in unterschiedlichen Experimenten (@experimente) über 7 Tage protokolliert und ausgewertet. Eine Liste der URL-Scanner sowie die drei ausgewählten E-Mail-Clients sind in den Experimenten dokumentiert.],
    [FR-4], [Dokumentation von OPSEC-Techniken], [erfüllt], [Tabellarische Übersicht in @botabwehr-liste und @analyseerschwerung mit allen verwendeten Techniken erstellt.],
    [FR-5], [Reverse-Proxy vor dem GoPhish-Server], [erfüllt], [Ein Cloudflare-Worker wurde eingerichtet, der Anfragen an den GoPhish-Server weiterleitet; direkter Zugriff auf den GoPhish-Server ist nicht möglich (@kein-direkter-zugriff-auf-server).],
    [FR-6], [Kombination von OPSEC-Techniken bei der Phishing-Landing-Page], [erfüllt], [Mehrere Techniken aus FR-4 wurden kombiniert implementiert und in @opsec-faehigkeiten-phishing-landing-page dokumentiert.],
    [FR-7], [_Decoy_-Webseiten für Bots und Sicherheitsscanner], [teilweise erfüllt], [Eine Bot-Erkennung wurde implementiert; die Unterscheidung ist in Einzelfällen nicht immer eindeutig. Die verschiedenen Decoy-Webseiten sind in @decoy-webseiten dokumentiert.],
    [FR-8], [Tiefenverteidigung], [erfüllt], [Drei unabhängige Schutzschichten wurden nachgewiesen: Cloudflare Bot Fight Mode (L1), ein Cloudflare Worker (L2) und die Phishing-Landing-Page (L3). Die drei Schichten sind detailliert in @verteidigung-in-der-tiefe-implementiert beschrieben.],
  ),
)

=== Auswertung der nicht-funktionalen Anforderungen

#figure(
  caption: [Auswertung der nicht-funktionalen Anforderungen.],
  styled-table(
    columns: (auto, 1fr, auto, 1fr),
    header: ("ID", "Requirement", "Status", "Begründung / Nachweis"),

    [NFR-1], [Visuelle Täuschungsqualität der Landing-Page], [erfüllt], [4 von 5 Personen haben ihre persönlichen Zugangsdaten im Rahmen eines Experiments (@personentests) eingegeben.],
    [NFR-2], [Umgehung von Erkennungsmechanismen], [erfüllt], [Zum Zeitpunkt des Deployments wurden 0 Erkennungen bei VirusTotal verzeichnet (@0-virus-total-erkennungen).],
    [NFR-3], [Kampagnendauer], [erfüllt], [Screenshots und Uptime-Logs belegen die durchgehende Erreichbarkeit über 7 Tage (@cloudflare-berichte).],
    [NFR-4], [Nachvollziehbarkeit und Transparenz der Implementation], [erfüllt], [Die Konfiguration wurde vollständig in @implementation dokumentiert, und das Ansible-Playbook für den GoPhish-Server wurde bereitgestellt (@gophish-server-auf-azure).],
  ),
)

== Experimente <experimente>

=== Phishing-Links an 10 E-Mail-Adressen <10-emails-get-phishing-links>

==== Vorbereitung <vorbereitung-email>

Bei diesem Experiment wird eine neu registrierte Domain verwendet, die im Rahmen einer ziellosen Phishing-Simulation verwendet wird. Ziel ist es herauszufinden, wie der Verkehr sich verändert, nachdem die Phishing-URLs ausgeschickt werden, und ob E-Mail-Clients und deren Betreiber im Hintergrund Bots einsetzen, um die URLs in E-Mails zu scannen. Dieses Verhalten ist von mehreren Firmen bereits dokumentiert worden, wie zum Beispiel in der Dokumentation von Microsoft über "Safe Links in Microsoft Defender for Office 365" @microsoft-defender-safe-links. Die Empfänger der URLs werden die Phishing-Landing-Page im Verlauf des Experiments nicht öffnen, damit die Resultate nicht verzerrt werden.

Die getesteten E-Mail-Clients sind Gmail, Protonmail und Outlook. Zusammengezählt wurden zehn E-Mail-Adressen verwendet: drei Outlook-Adressen, eine Protonmail-Adresse und sechs Gmail-Adressen. 

Das Experiment dauert sieben Tage und verwendet die neu registrierte Domain `login.consortiums.ch`, wobei der Verkehr auf Ebene der Domain sowie des Cloudflare Workers überprüft und ausgewertet wird. Logs werden auf Cloudflares webbasierter Plattform gesammelt.

==== Auswertung

In @cloudflare-berichte im Anhang ist der automatisch generierte Cloudflare-Bericht zu finden, aufgrund dessen hier Aussagen getroffen und eine Schlussfolgerung gezogen werden. Die eingesetzten Filter beim Bericht lauten: `Host does not equal consortiums.ch`, `Path does not equal /`, `Path does not equal /index.html.en` und `Path does not equal /index.html.de`. Diese Filter wurden bei diesem Experiment verwendet, da alle Pfade ausser `login.consortiums.ch/auth` als irrelevant für die Beobachtung eingestuft wurden. Andere Pfade liefern Bots keine kompromittierenden Informationen, deshalb wurden sie ausgeblendet.

Die Phishing-Landing-Page ist nach Ablauf des Experiments *immer noch erreichbar* und wurde in keinem einzigen getesteten Browser (Brave, Chrome, Edge) geblockt.

Der Rest der Auswertung basiert auf erweiterten Filtern, die im Cloudflare-Dashboard eingestellt wurden. Die meisten Anfragen, die an `login.consortiums.ch` geschickt wurden, stammten aus den Niederlanden. Keine dieser Anfragen erhielt die Phishing-Landing-Page als Antwort; alle diese Anfragen versuchten lediglich, sensitive Informationen abzugreifen.

Die IP-Adresse, von der die meisten Anfragen stammen, ist `34.38.110.58`, welche zum 34.38.0.0/16-Netzwerk der Google Cloud Platform gehört, das sich in Belgien befindet (siehe @bgp-tools-prefix-34-38-0-0-16). Die Vermutung ist, dass Gmail die Phishing-URL von dieser IP-Adresse aus analysiert hat. Diese Beobachtung unterstützt auf den ersten Blick die Vermutung aus @vorbereitung-email, doch betrachtet man die Daten im Kontext, zeigt sich, dass die abgerufenen Pfade fast alle nach sensitiven Dateien suchen (z.B. `/key.pem`, `/wp/.env` oder `ovh-backups.json`). Google würde beim Scannen von Phishing-Links solche Dateien mutmasslich nicht suchen, was zu der Schlussfolgerung führt, dass nicht Gmail selbst, sondern eine dritte Partei die Scans durchgeführt hat, die dabei die Google Cloud Platform verwendet hat.

Cloudflare konnte anhand der Header-Informationen auch nicht einordnen, von welchem Browser die Anfragen dieser IP-Adresse stammen, weshalb vermutlich unter "Top browsers" "Unknown/Others" steht. Das ist ebenfalls ein Hinweis auf Bot-Verhalten. Spannenderweise gelangte keine Anfrage von dieser IP-Adresse durch den Reverse-Proxy zum GoPhish-Server, da die meisten Statuscodes entweder `503`, `403` oder `404` waren, die mit Decoy-Webseiten beantwortet werden. Das bedeutet, dass keine der Anfragen die tatsächliche Phishing-Landing-Page erhalten hat -- genau wie vom Design her beabsichtigt.

Alle vorherigen Beobachtungen wurden auf Layer 2 des Proxys erfasst. Man kann auch eine Ebene höher gehen und die Anfragen auf dem ersten Layer betrachten, wo Cloudflares eingebaute Bot-Abwehr-Massnahmen eingesetzt wurden. Dort zeigt sich, dass während des siebentägigen Experiments `1.13k` Anfragen geblockt wurden. Nur ganz wenige der Anfragen hatten eindeutige Bot-Header (z.B. GoogleBot, YandexBot, AppleBot), die gerade nach dem Versand der E-Mails eintrafen; es lässt sich aber nicht mit hundertprozentiger Sicherheit sagen, dass die E-Mail-Provider diese Bots ausgelöst haben. Schlussendlich gibt es bei diesem Experiment nur schwache Hinweise darauf, dass die getesteten E-Mail-Provider die gesamte Phishing-URL in einer Phishing-E-Mail scannen, inklusive Pfad und Parameter.

#pagebreak()

=== Phishing-Links an Online-Scanner geben <phishing-experiment-online-scanner>

==== Vorbereitung

Bei diesem Experiment wird eine frische, neu registrierte Domain (`login.enterprise4.ch`) in der Phishing-URL verwendet und geschaut, was passiert, wenn auf diversen Online-Scannern die vollständige Phishing-URL gescannt wird. Dieses Experiment dauert sieben Tage lang und prüft einerseits die Resistenz der Bot-Abwehr- sowie Anti-Analysis-Massnahmen der Phishing-Infrastruktur, den Verkehr nach den Scans, sowie den Effekt der Scans auf die Phishing-Landing-Page. 

Für dieses Experiment werden die folgenden Scanner verwendet:
#link("https://tools.malwaretips.com/")[MalwareTips], #link("https://www.malwarebytes.com/scam-check/link")[Malwarebytes], #link("https://radar.cloudflare.com/scan")[Cloudflare Radar], #link("https://checkphish.bolster.ai/")[CheckPhish], #link("https://phishscan.io/")[PhishScan], #link("https://www.virustotal.com/gui/home/url")[VirusTotal], #link("https://geopeeker.com/")[GeoPeeker], #link("https://www.eset.com/us/home/link-checker/")[ESET Link Checker], #link("https://urlscan.io/")[urlscan.io], #link("https://rootscribe.com/tools/url-scanner")[RootScribe] und #link("https://scanify.to/app#/url")[Scanify].

==== Auswertung

Die Phishing-Landing-Page ist nach Ablauf des Experiments *immer noch erreichbar* und wurde in keinem einzigen getesteten Browser (Brave, Chrome, Edge) geblockt.

Zur Zeit, als die Scans durchgeführt wurden, ist ein Spike im Verkehr zu sehen, aber danach sind nur ganz wenige Anfragen eingegangen. Keiner der getesteten Scanner hat die Phishing-Landing-Page als Phishing eingestuft.

=== Phishing-Landing-Page mit Geoblocking ausgestellt

==== Vorbereitung

Bei diesem Experiment wird eine registrierte Domain (`login.secureintact.ch`) in der Phishing-URL verwendet, und es wird beobachtet, was passiert, wenn Geo-Blocking im Reverse-Proxy ausgestellt wird. Das Ziel dieses Experiments ist es, zu sehen, wie sich der Reverse-Proxy verhält, wenn eine der effektivsten Bot-Abwehr-Methoden deaktiviert wird. Normalerweise akzeptiert der Proxy nur Anfragen aus der Schweiz, wodurch die meisten im Ausland betriebenen Bots geblockt werden.

Die Phishing-Landing-Page wird bei den folgenden Online-Scannern eingereicht: Malwarebytes, VirusTotal, `app.checkphish.ai`, `scanify.to` und `scan.safetoopen.com`.

==== Auswertung

*Malwarebytes* zeigt lediglich die Decoy-Webseite "Welcome to Our Website" an: #link("https://www.malwarebytes.com/scam-check/link#/results?url=https%3A%2F%2Flogin.secureintact.ch%2Fauth%3Fclient_id%3Dfd59912d-2938-4dce-8b4b-2826d14f9941%26openaccess%3DUeiDYpRBZ7qa99")[Malwarebytes-Scan-Ergebnis]. Dies deutet darauf hin, dass die Anfrage von der Bot-Abwehr des Layers 2 als verdächtig eingestuft und daher nicht an den eigentlichen GoPhish-Server weitergeleitet wurde, sodass Malwarebytes die tatsächliche Phishing-Landing-Page nicht zu sehen bekam.

*VirusTotal* zeigt die Phishing-Webseite auf dem Screenshot an, jedoch erkennt keiner der eingesetzten Antivirenscanner die Webseite als Phishing oder als bösartig (siehe @virustotal-secureintact-overview). Dies bestätigt, dass die vorgenommenen Analyseerschwerungsmassnahmen  erfolgreich waren, um signaturbasierte Erkennungsmechanismen zu umgehen.

#figure(
  caption: [VirusTotal-Übersicht der eingereichten Phishing-URL: Keine Sicherheitsanbieter stufen die URL als bösartig ein.],
  image("../assets/image-2.png")
) <virustotal-secureintact-overview>

*`scanify.to`* bewertet die Seite mit einem Risiko-Score von 58 von 100 Punkten, was als "Moderate Risk" eingestuft wird (siehe @scanify-score-explained). Der Bericht begründet diesen Score folgendermassen: Negativ bewertet wird, dass auf der erfassten Seite weder eine direkte Kontakt-E-Mail-Adresse noch ein benannter Betreiber gefunden wurde. Positiv bewertet wird hingegen, dass keine der 93 geprüften Antiviren-Engines eine schädliche oder verdächtige Erkennung meldete, dass der Browser-Bedrohungsfeed keine Warnung zurückgab und dass eine gültige, verschlüsselte TLS-Verbindung festgestellt wurde. Bemerkenswert ist, dass `scanify.to` offenbar keinen Screenshot der tatsächlichen Phishing-Landing-Page erfassen konnte, sondern nur generische Metainformationen auswertete. Ob der Screenshot wegen der Bot-Abwehr nicht funktionierte oder `scanify.to` einfach Probleme hatte, lässt sich nicht entscheiden.

#figure(
  caption: [Von scanify.to generierte Risikobewertung samt Begründung der Scoring-Faktoren.],
  image("/assets/image-3.png")
) <scanify-score-explained>

*`app.checkphish.ai`* zeigt als Ergebnis lediglich eine Seite mit dem Hinweis "Scheduled Maintenance" an und stuft die Seite als "Clean" ein (siehe @checkphish-scheduled-maintenance). Als Hosting-Anbieter wird korrekt Cloudflare, Inc. erkannt, die Kategorie wird jedoch als "Error Pages" klassifiziert und die Marke ("Brand") bleibt "Unknown". Dieses Resultat zeigt deutlich, dass der Reverse-Proxy die Anfrage von CheckPhish als Bot identifiziert und stattdessen eine harmlose Decoy-Webseite ausgeliefert hat, anstatt die eigentliche Phishing-Landing-Page preiszugeben.

#figure(
  caption: [Scan-Resultat von app.checkphish.ai: Anstelle der Phishing-Landing-Page wird eine Decoy-Webseite mit der Meldung "Scheduled Maintenance" angezeigt und als unbedenklich eingestuft.],
  image("/assets/image-4.png")
) <checkphish-scheduled-maintenance>

Im Gegensatz zu den vorherigen Scannern erhält *`scan.safetoopen.com`* tatsächlich die echte Phishing-Landing-Page ausgeliefert, wie im Vorschau-Screenshot der Microsoft-Login-Imitation erkennbar ist (siehe @safetoopen-no-threats). Trotzdem kommt der Scanner zum Verdikt "No threats found" und bewertet die Seite als unbedenklich. Als Begründung wird angegeben, dass die Domain nicht unter den meistbesuchten Webseiten registriert ist, jedoch weder Antivirenscanner noch Google Safe Browsing eine Bedrohung erkannt hätten. Dieses Resultat ist besonders relevant, da es zeigt, dass selbst beim Anzeigen der tatsächlichen Phishing-Seite eine rein heuristische bzw. reputationsbasierte Analyse ohne Inhaltsverständnis nicht ausreicht, um den Phishing-Versuch zu erkennen.

#figure(
  caption: [Scan-Resultat von scan.safetoopen.com: Die tatsächliche Phishing-Landing-Page wird angezeigt, dennoch lautet das Verdikt "No threats found".],
  image("/assets/image-5.png")
) <safetoopen-no-threats>

Zusammenfassend zeigt dieses Experiment, dass die Deaktivierung des Geo-Blockings im Reverse-Proxy inkonsistente Resultate zur Folge hat: Während einige Scanner (Malwarebytes, `app.checkphish.ai`) offenbar weiterhin durch die Bot-Abwehr-Mechanismen des Layers 2 erkannt und mit Decoy-Inhalten bedient wurden, erhielten andere Scanner (`scan.safetoopen.com`) tatsächlich Zugriff auf die echte Phishing-Landing-Page, ohne dass diese jedoch als bösartig identifiziert wurde. Dies unterstreicht, dass Geo-Blocking zwar eine wirksame, jedoch keine alleinstehend ausreichende Verteidigungsmassnahme darstellt, und dass die inhaltliche Tarnung der Phishing-Landing-Page (siehe @aufbau-phishing-landing-page) selbst bei direktem Zugriff durch Sicherheitsscanner erfolgreich Erkennung verhindert.

#pagebreak()

=== Personentests <personentests>

==== Teil 1

In diesem Experiment wird die Täuschungsfähigkeit der Phishing-Landing-Page an 5 verschiedenen Personen geprüft. Falls die Testperson überzeugt werden kann, ihre E-Mail-Adresse sowie ihr Passwort auf der Phishing-Landing-Page einzugeben, gilt der Testversuch als Erfolg. Falls die Testperson aufgrund des Designs misstrauisch wird und ihre Zugangsdaten nicht eingeben möchte, hat sie den Test bestanden; der Testversuch gilt jedoch als Misserfolg.

Da die Entwicklung einer überzeugenden Phishing-E-Mail nicht Teil dieser Arbeit ist, werden die Testpersonen mit einer anderen Art von _Social-Engineering_ dazu aufgefordert, den Phishing-Link zu öffnen und ihre Zugangsdaten einzugeben.

Ziel ist es, die Zielperson davon zu überzeugen, dass sie an der Entwicklung einer Schulmanagement-Webseite mitwirken kann und dass sie die Aufgabe hat, Feedback bezüglich der Webseite zu geben. Die Schulmanagement-Webseite existiert nicht; sie ist im Wesentlichen eine gute Deckgeschichte, um das Microsoft-Login zu rechtfertigen. Hierbei wird beobachtet, wie die Testperson auf die Phishing-Landing-Page reagiert, auch im Hinblick auf die Deckgeschichte.

Bei den Testversuchen wird eine spezielle Version der Phishing-Landing-Page verwendet, die eingegebene Passwörter nicht an den GoPhish-Server schickt, sondern nur lokal ein Pop-Up anzeigt -- das heisst, die Zugangsdaten der Testpersonen gelangen in keiner Art und Weise auf den GoPhish-Server.

#figure(
  image("/assets/pop-up-alert.png", width: 65%),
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

Nach dem ersten Teil des Experiments wird die Testperson gefragt, welche Elemente und Komponenten der Phishing-Landing-Page sie merkwürdig oder verdächtig gefunden hat. Sie sollte an dieser Stelle die Phishing-Landing-Page nicht mit dem legitimen Microsoft-Login vergleichen; sie sollte sich lediglich auf ihre eigenen Gefühle, Eindrücke und ihr Wissen stützen.

Die Erkenntnisse der Testpersonen werden während der Durchführung dokumentiert und anschliessend ausgewertet. Für die Übersicht wurde eine durchnummerierte Liste aller Unterschiede zwischen dem legitimen und dem Phishing-Microsoft-Login mit den jeweils zugehörigen Screenshots erstellt. 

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

==== Vorbereitung: Skript

Genau wie die Verfasser einer Phishing-E-Mail muss auch hier die Zielperson davon überzeugt werden, ihre Zugangsdaten auf der Phishing-Landing-Page einzugeben. Um die Glaubwürdigkeit der Schulmanagement-Webseite zu erhöhen, wurde allen Testpersonen eine grobe Version dieses Skripts präsentiert:

`Dieses Semester arbeite ich an einer Webseite im Rahmen eines Moduls an der Ostschweizer Fachhochschule. Damit die Qualität der Webseite sichergestellt wird, führe ich Tests durch und hole Feedback von Personen ein, damit das Endprodukt für die Endnutzer den grössten Mehrwert bringt. Die Webseite ist eine Plattform, die es Schulen ermöglicht, ihr Lager, ihre Hardware und diverse Ausrüstungen zu tracken und neue Ausrüstung zu kaufen, damit sie die Übersicht behalten und ihr Budget optimieren können.

Die Webseite ist noch nicht fertig und im Wesentlichen eine Testversion. Damit ich dir eine Einladung schicken kann, benötige ich deine E-Mail-Adresse -- am besten eine Microsoft-E-Mail-Adresse. Somit wird die Webseite exklusiv für dich freigeschaltet.`

#pagebreak()

==== Psychologie der Testmethodik

Vertrauen ist ein wichtiges Element jedes _Social-Engineering_-Versuchs. Besonders überzeugend sind Angriffe, die Vertrauen zur Zielperson aufbauen, um sie zu einer Handlung zu bewegen @hadnagy-social-engineering.

Alle Testpersonen werden gemäss Skript dazu aufgefordert, Feedback zu geben. Das signalisiert eine Bereitschaft seitens des Testleiters, Feedback und Kritik anzunehmen. Dies kann der Zielperson ein Gefühl vermitteln, Einfluss auf den Testleiter zu haben. Es ist daher denkbar, dass sie weniger aufmerksam auf Gefahren achtet. In diesem Test wird dies als Annahme behandelt und nicht gesondert überprüft.

Die exklusive Freischaltung der Webseite für die Zielperson wirkt wie Sonderbehandlung. Nach dem Knappheitsprinzip von Cialdini @cialdini-influence[Kap. 7] wirkt Exklusivität attraktiv. Als psychologischer Hintergrund gilt das grundlegende Bedürfnis des Menschen nach Zugehörigkeit Baumeister et al. @baumeister-leary-belong. Übertragen auf diesen Test ist denkbar, dass sich die Zielperson durch die Sonderbehandlung gesehen und wertgeschätzt fühlt.

Hinzu kommt, dass die Testpersonen bereit sind, beim Testen der Schulmanagement-Webseite mitzuhelfen. Alle Testpersonen haben bereits eine persönliche Beziehung mit dem Testleiter, was die Vertrautheit und Sympathie erhöht und damit auch die Bereitschaft, ihm zu folgen @cialdini-influence[Kap. 5].

Zugegebenermassen bildet dieser Test die Reaktionen des Empfängers einer echten Phishing-E-Mail nicht vollständig realitätsgetreu ab. Aus rechtlichen und ethischen Gründen wäre das Verschicken von Phishing-E-Mails an mehrere Testpersonen, ohne dass sie zuvor informiert worden wären, problematisch. Trotzdem beinhaltet die Testmethodik viele Elemente der _Social-Engineering_-Techniken, die Betrüger beim Verschicken von Phishing-E-Mails verwenden. Insgesamt werden bei dieser Testmethodik ähnliche _Social-Engineering_-Techniken von versierten Verfassern eingesetzt, nämlich das Ausnutzen einer vertrauten Beziehung, das Gefühl der Sonderbehandlung und die Ausnutzung der Hilfsbereitschaft und des Vertrauens einer kooperativen Zielperson.
#pagebreak()

==== Durchführung

#figure(
  caption: [Resultat des ersten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nr.], [1],
    [In Ausbildung], [Business and Administration (Bachelor)],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [22],
    [Browser], [Firefox],
    [Ergebnis], [Die Testperson gibt ihre Zugangsdaten ohne weitere Fragen ein.],
    [Bemerkungen], [Die Buttons funktionierten nicht. E-Mail-Adresse und Passwort wurden eingegeben. Die Domain login.secureintact.ch kam ihm komisch vor, ansonsten fiel ihm nichts auf. Das Hintergrundbild wirkte etwas seltsam, aber nicht auffällig genug, um Verdacht zu schöpfen. Es ist ihm nicht in den Sinn gekommen, dass es sich nicht um die echte Microsoft-Login-Webseite handelt. In Firefox und Edge wurde die Person nicht weitergeleitet. Visuell sieht die Seite dem Original sehr ähnlich.],
    [\# Erkannte Unterschiede], [1]
  ),
)

#figure(
  caption: [Resultat des zweiten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nr.], [2],
    [In der Ausbildung], [Wirtschaftsinformatik Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [23],
    [Browser], [Chrome],
    [Reaktion], [Die Testperson gibt ihre Zugangsdaten ohne weitere Fragen ein.],
    [Kommentar], [Der Link `Send code to authenticate` funktioniert nicht. Die Verbindung sieht sicher aus; Microsoft ist richtig geschrieben; die Webseite sieht realistisch aus; die URL sieht nicht verdächtig aus.],
    [\# Erkannte Unterschiede], [1]
  ),
)

#pagebreak()

#figure(
  caption: [Resultat des dritten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nr.], [3],
    [Höchster Bildungsgrad], [Internationaler Wirtschaft Master],
    [Berufstätigkeit], [Internal-Auditor bei einer Bank],
    [Geschlecht], [Mann],
    [Alter], [24],
    [Browser], [Safari],
    [Reaktion], [Die Testperson ist anfangs skeptisch, gibt jedoch trotzdem ihre Zugangsdaten ein.],
    [Kommentar], [Andere Links funktionieren nicht; er persönlich testet potentielle Phishing-Webseiten mit einem falschen Passwort, um zu schauen, wie die Webseite reagiert; anhand der Domain kann er nicht sagen, ob das einfach eine legitime Webseite ist, die Microsoft verwendet.],
    [\# Erkannte Unterschiede], [1]
  ),
)

#figure(
  caption: [Resultat des vierten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nr.], [4],
    [Höchster Bildungsgrad], [Informatik Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Frau],
    [Alter], [23],
    [Browser], [Firefox],
    [Reaktion], [Die Testperson ist anfangs skeptisch, gibt jedoch trotzdem ihre Zugangsdaten ein.],
    [Bemerkung], [Hintergrundbild ist nicht das gleiche; Sprache sollte Deutsch sein; Knöpfe und der Schlüssel sehen verdächtig aus; "Sign in or register" ist anders (halluziniert).],
    [\# Erkannte Unterschiede], [4],
  ),
)

#pagebreak()

#figure(
  caption: [Resultat des fünten Testversuchs.],
  table(
    columns: (auto, 1fr),
    align: (center + horizon, center + horizon),
    stroke: 0.5pt + black,

    [Testperson-Nr.], [5],
    [Höchster Bildungsgrad], [Informatik Bachelor],
    [Berufstätigkeit], [Student],
    [Geschlecht], [Mann],
    [Alter], [23],
    [Browser], [Zen],
    [Reaktion], [Zugangsdaten nicht eingegeben.],
    [Bemerkungen], [Die Testperson hat die Webseite zuerst vorsichtig im Incognito-Modus geöffnet und wurde dabei zum echten Microsoft-Login weitergeleitet. Als sie skeptisch wurde, probierte sie die verschiedenen Buttons auf der Webseite aus -- es passierte aber nichts. Der Hintergrund sieht professionell aus. Die Umrahmung des E-Mail-Felds ist zu klein. Sie findet, dass der Next-Button bei Schritt 2 zu gross sei (obwohl das bei Microsoft gleich ist). Idee: Bei den Buttons auf eine 404-Seite weiterleiten. Eventuell sollte das Passwort schon während der Eingabe zusammen mit der E-Mail-Adresse übermittelt werden.],
    [\# Erkannte Unterschiede], [2],
  ),
)

#pagebreak()

==== Auswertung

Im Bewusstsein, dass die Stichprobe der Testpersonen klein ist, müssen die Resultate vorsichtig interpretiert werden und erlauben keine weitreichenden Schlussfolgerungen. Trotzdem ist es aufschlussreich, die generelle Tendenz der Resultate auszuwerten, um die gewonnenen Erkenntnisse in zukünftigen Phishing-Simulationen nutzen zu können.

Im ersten Teil des Experiments liessen sich vier von den fünf Testpersonen durch die _Social-Engineering_-Technik täuschen und versuchten, ihr Passwort auf der Phishing-Landing-Page einzugeben. Einige taten das trotz eigener Skepsis, obwohl sie die Möglichkeit gehabt hätten, den Login zu verweigern. Weshalb dies geschah, bleibt vorerst offen. Es liegt jedoch die Vermutung nahe, dass diese Testpersonen lieber eine unangenehme Konfrontation vermeiden wollten, da sie, falls sie sich für eine Konfrontation entschieden hätten, auch begründen müssten, aus welchem Grund sie sich nicht einloggen wollen. 

Bemerkenswert ist, dass genau zwei der fünf Personen -- die Skeptiker -- eher bereit waren, ihr privates Passwort auf einer verdächtigen Webseite einzugeben, als das vorübergehend unangenehme Gefühl einer zwischenmenschlichen Konfrontation in Kauf zu nehmen. Diese menschliche Tendenz kann gezielt im _Social Engineering_ ausgenutzt werden, um Personen zu einer ungewollten Handlung zu bewegen, oder sogar beim Verkauf eines Produkts, um Kunden trotz innerer Vorbehalte zu einem Kauf zu überreden.

#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": *
#figure(
  cetz.canvas({
    chart.piechart(
      ((1, "Zugangsdaten nicht eingegeben."), (2, "Skeptisch Zugangsdaten eingegeben."), (2, "Zugangsdaten eingegeben.")),
      value-key: 0,
      label-key: 1,
      slice-style: (rgb("#ff2828"), rgb("#00ff51"), rgb("#7edc2c")),
      radius: 2.5,
      outer-label: (
        content: (value, label) => [#value],
        radius: 130%,
      )
    )
  }),
  caption: [Übersicht der Reaktionen von den Testpersonen.]
)

#pagebreak()

Im zweiten Teil des Experiments, nachdem die Testpersonen über die Natur des Tests aufgeklärt worden waren, wurden sie gefragt, ob sie Unterschiede zwischen der Phishing-Landing-Page und der legitimen Microsoft-Login-Webseite erkennen -- ohne dabei die echte Webseite zu öffnen. Da die Phishing-Landing-Page nicht identisch nachgebaut wurde, weist sie insgesamt zehn Abweichungen auf. Überraschenderweise konnten die fünf Testpersonen durchschnittlich nur `1.8` der `10` Unterschiede erkennen; damit blieben im Schnitt `8.2` unentdeckt.

Häufig nahmen die Testpersonen bestimmte Eigenschaften der Phishing-Landing-Page fälschlicherweise als Unterschied wahr, obwohl diese identisch mit der legitimen Microsoft-Login-Seite waren. Basierend auf der Auswertung der Resultate lässt sich vorsichtig folgende Aussage treffen: Solange eine Phishing-Landing-Page der legitimen Seite ausreichend ähnlich aussieht, bemerken Zielpersonen die Abweichungen nicht. Dies ist eine relevante Erkenntnis, da kleinere Anpassungen die Erkennungsrate visueller Phishing-Signaturen gezielt senken können.

#figure(
  cetz.canvas({
    chart.piechart(
      ((8.2, "Unentdeckte Unterschiede."), (1.8, "Entdeckte Unterschiede.")),
      value-key: 0,
      label-key: 1,
      slice-style: (rgb("#ff2828"), rgb("#00ff51"), rgb("#7edc2c")),
      radius: 2.5,
      outer-label: (
        content: (value, label) => [#value],
        radius: 130%,
      )
    )
  }),
  caption: [Durchschnittliche Entdeckung der zehn Unterschiede auf der Phishing-Landing-Page.]
)

#pagebreak()

=== Einschränkungen

Die generellen Einschränkungen dieser Arbeit sind die Grösse der durchgeführten Experimente und die Länge der Durchführungen.

Beim Experiment in @10-emails-get-phishing-links wurden nur zehn Phishing-Links in E-Mails ausgeschickt, was für ein typisches KMU, welches über 1 bis 10 Angestellte verfügt -- ungefähr 90% der KMUs in der Schweiz laut Fust et al. @unisg-kmu-in-zahlen --, eine Phishing-Simulation dieser Grösse perfekt abdeckt. Die Reaktionen von Bots und Scannern der E-Mail-Clients können somit in dieser Grösse ziemlich nah nachsimuliert werden. Die Einschränkung dieses Experiments ist, dass die E-Mail-Clients anders reagieren könnten, wenn Hunderte der gleichen Phishing-E-Mails in Inboxen von riesigen internationalen Unternehmen ankommen, anstatt nur zehn bei KMUs. Im Rahmen dieses Experiments wurden nur kleine Phishing-Simulationen getestet.

Die Länge der Beobachtungen in den Experimenten in @10-emails-get-phishing-links und @phishing-experiment-online-scanner ist auf sieben Tage eingeschränkt worden. Eine Phishing-Simulation dauert meistens viel kürzer als das: Laut Oest @oest-2020-sunrise dauert eine durchschnittliche Phishing-Simulation lediglich 21 Stunden vom Beginn bis zur letzten Zielperson -- viel weniger als sieben Tage. Langfristige Effekte sind in diesen Experimenten also nicht getestet worden. 

Der _Pool_ der Personen, die beim Experiment teilgenommen haben, ist so klein -- nur fünf Personen --, dass ein Fazit aus den Resultaten nicht oder nur ganz vorsichtig gezogen werden darf. Das Wertvollste bei den Testpersonen war ihr Feedback für die Verbesserung der Phishing-Landing-Page; generalisieren darf man bei so einer kleinen _Sample Size_ nicht.

