#import "@preview/gantty:0.5.1": gantt
#import "@preview/ost-ifs-thesis:1.0.0": styled-table

#set page(flipped: true)

= Projektmanagement

== Langfristiger Zeitplan

Für die Studienarbeit gilt es, *\~240 Stunden* Arbeitszeit einzuplanen. 
#figure(
    scale(80%, reflow: true, gantt(yaml("/resources/gantt.yaml"))),
    kind: image,
    caption: [Langfristiger Zeitplan],
)

#pagebreak()
#set page(flipped: false)

== Risikomanagement

=== Pre-Mitigation Risiken
#figure(
  image("/figures/risk_matrix_before_mitigation.png"),
  caption: [
    Risikomatrix vor Risikomitigation
  ],
)

#figure(
  caption: [Risikotabelle],
  styled-table(
    columns: (auto, 1fr, auto),
    header: ("Risiko-ID", "Risiko-Beschreibung", "Kategorie"),

    [R-1], [Die Dokumentation entspricht den OST-Guidelines nicht.], [#align(center)[#circle(radius: 5pt, fill: rgb("#199827"))]],
    [R-2], [Die Studienarbeit kann innerhalb des Zeitlimits nicht erfolgreich abgeschlossen werden.], [#align(center)[#circle(radius: 5pt, fill: rgb("f8f81e"))]],
    [R-3], [Die Dokumentation wird während des Projekts nicht adäquat gepflegt.], [#align(center)[#circle(radius: 5pt, fill: rgb("#f8f81e"))]],
    [R-4], [Scope Creeping (Umfangsausweitung) der Studienarbeit.], [#align(center)[#circle(radius: 5pt, fill: rgb("#f8f81e"))]],
    [R-5], [Es ist nicht möglich, eine Phishing-Landing-Page zu bauen, die Sicherheitsscanner täuschen kann.], [#align(center)[#circle(radius: 5pt, fill: rgb("#fc1c19"))]],
    [R-6], [Die Studienarbeit bietet keinen Mehrwert für avantguard.], [#align(center)[#circle(radius: 5pt, fill: rgb("#fc1c19"))]],
    [R-7], [Beim Research werden keine erfolgreiche Anti-Analysis-Techniken gegen Sicherheitsscanner gefunden.], [#align(center)[#circle(radius: 5pt, fill: rgb("#fc1c19"))]],
  ),
)

=== Post-Mitigation Risiken

#figure(
  caption: [Mitigationstabelle],
  styled-table(
    columns: (auto, auto, auto),
    header: ("Risiko-ID", "Mitigations-Beschreibung", "Neue Kategorie"),

    [R-1], [Am Anfang des Projekts soll eine Liste mit Anforderungen an die Dokumentation erstellt werden, die vor der Abgabe der Arbeit überprüft werden müssen. Die Liste soll durchgegangen werden und wie eine Checkliste abgehakt werden.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-2], [Während der Arbeit soll nicht nur qualitativ, sondern auch quantitativ 17 Stunden Arbeit in der Woche angestrebt werden. Dies sollte sicherstellen, dass aus dem Zeitbudget das bestmögliche Resultat rausgeholt wird.],[#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-3], [Von Anfang an sollte jede Woche mindestens drei Stunden lang dokumentiert werden. Diese Massnahme stellt sicher, dass die Dokumentation während des Projekts aktuell gehalten wird.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-4], [Am Anfang sollten mit Hilfe von Meetings detaillierte nicht-funktionale sowie funktionale Anforderungen erstellt werden. Diese müssen den Vorstellungen von avantguard entsprechen und ein machbares und realistisches Projekt sicherstellen.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-5], [Durch viel in Phishing-Research investierte Zeit sollte das Risiko minimiert werden, indem Strategien und Techniken gelernt werden.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-6], [Gegen Ende der Arbeit wird eine Präsentation im Büro von avantguard gehalten, um sicherzustellen, dass avantguard sich einen Überblick über die Arbeit verschaffen kann, ein Wissenstransfer stattfindet und avantguard eine Gelegenheit hat, Fragen bezüglich des Projekts zu stellen. Diese Präsentation soll den Mehrwert des Projekts für avantguard maximieren.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
    [R-7], [Ein Kurs von MaldevAcademy wird gekauft, um sich die benötigten Anti-Analysis-Techniken anzueignen.], [#align(center)[#circle(radius: 7pt, fill: rgb("#199827"))]],
  ),
)

#figure(
  image("/figures/risk_matrix_after_mitigation.png"),
  caption: [
    Risikomatrix nach Risikomitigation
  ],
)

#pagebreak()

== Zeiterfassung

=== Arbeitszeit nach Kategorie

#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": *

#figure(
  cetz.canvas({
    chart.piechart(
      (
        (86.9, "Dokumentation"),
        (80.1, "Technische Umsetzung"),
        (48.6, "Research"),
        (7.2, "Administratives"),
      ),
      value-key: 0,
      label-key: 1,
      slice-style: (rgb("#d6336c"), rgb("#51e047"), rgb("#8a6440"), rgb("#4263eb")),
      radius: 2.5,
      outer-label: (
        content: (value, label) => [#value h],
        radius: 130%,
      )
    )
  }),
  caption: [Verteilung der insgesamt rund 223 geleisteten Arbeitsstunden auf die vier Projektkategorien.]
) <zeiterfassung-kategorien-piechart>

=== Burndown-Chart

#figure(
  cetz.canvas({
    plot.plot(
      size: (12, 7),
      x-label: [Woche],
      y-label: [Verbleibende Stunden],
      x-tick-step: 1,
      y-tick-step: 40,
      legend: "inner-north-east",
      {
        plot.add(
          ((0, 240), (16, 0)),
          style: (stroke: (paint: gray, dash: "dashed")),
          label: [Ideal (linear)],
        )
        plot.add(
          (
            (0, 240), (1, 230.0), (2, 210.1), (3, 179.3), (4, 167.3),
            (5, 163.3), (6, 143.3), (7, 122.3), (8, 109.4), (9, 93.4),
            (10, 84.0), (11, 74.9), (12, 62.3), (13, 46.3), (14, 39.2),
            (15, 29.5), (16, 17.2),
          ),
          style: (stroke: (paint: rgb("#d6336c"), thickness: 1.5pt)),
          label: [Effektiv],
        )
      }
    )
  }),
  caption: [Burndown-Chart der geleisteten Arbeitszeit über 16 Wochen (Budget: 240 Stunden).]
) <zeiterfassung-burndown>

#pagebreak()

== Meetings

=== Überblick

#table(
  columns: 5,
  [Nr.], [Datum], [Zeit], [Name], [Teilnehmende],

  [1.], [29.09.2026], [11:00-11:30], [Kick-off Meeting], [Dr. Arno Wagner, András Tarlós],
  [2.], [29.09.2026], [18:00-19:00], [Requirements-Eng.], [Sandro Ackermann, András Tarlós],
  [3.], [26.10.2026], [15:10-15:30], [Statusmeeting 1], [Dr. Arno Wagner, András Tarlós],
  [4.], [02.11.2026], [19:30-20:30], [Statusmeeting 2], [Sandro Ackermann, András Tarlós],
  [5.], [18.12.2026], [13:00-15:00], [Abschlusspräsentation], [Dr. Arno Wagner, Sandro Ackermann, András Tarlós],
)

=== Protokoll

==== Kick-off Meeting

#let protocol-field(label, content) = {
  grid(
    columns: (2.8cm, 1fr),
    column-gutter: 1em,
    inset: (top: 0.30em, bottom: 0.30em),
    align: (left, left),
    [#text(weight: "bold")[#label]],
    [#content],
  )
}

#block(
  width: 100%,
  stroke: 0.7pt + luma(180),
  radius: 4pt,
  inset: 0.8em,
)[
  #protocol-field(
    "Teilnehmende",
    [Dr. Arno Wagner, András Tarlós],
  )

  #protocol-field(
    "Datum",
    [29.09.2026],
  )

  #protocol-field(
    "Uhrzeit",
    [18:00 - 19:00],
  )

  #protocol-field(
    "Ablauf",
    [
      1. Wagner stellt seine Erwartungen an die Studienarbeit (SA) vor:    
        - Das Problem wird definiert.
        - Der Stand der Technik wird beschrieben.
        - Die Motivation der Arbeit wird definiert.
        - Die Ziele der Arbeit sind definiert. 
        - Es wird beschrieben, wie getestet wird.
        - Beim Abschluss wird beschrieben, was die Arbeit gebracht hat. 
2. Tarlós stellt seine Fragen an Wagner.
3. Die erste Version der Dokumentation wird mit Wagner überprüft und unnötige Inhalte werden gelöscht.
    ],
  )

  #protocol-field(
    "Erkenntnisse",
    [
- Während der SA können potenzielle Themen für die Bachelorarbeit identifiziert werden.
- Eine Präsentation bei der SA ist nicht obligatorisch.
- Falls beim Praxispartner präsentiert wird, sollte auch Wagner  einladen werden, falls möglich.
- Meetings sind flexibel am Montag.
- Meetings sind alle zwei Wochen vorgesehen.
- Das Zertifikat vom MaldevAcademy-Kurs sowie das Inhaltsverzeichnis des Kurses dem Anhang hinzufügen.
    ],
  )
]

==== Requirements-Engineering

#let protocol-field(label, content) = {
  grid(
    columns: (2.8cm, 1fr),
    column-gutter: 1em,
    inset: (top: 0.30em, bottom: 0.30em),
    align: (left, left),
    [#text(weight: "bold")[#label]],
    [#content],
  )
}

#block(
  width: 100%,
  stroke: 0.7pt + luma(180),
  radius: 4pt,
  inset: 0.8em,
)[
  #protocol-field(
    "Teilnehmende",
    [Sandro Ackermann, András Tarlós],
  )

  #protocol-field(
    "Datum",
    [29.09.2026],
  )

  #protocol-field(
    "Uhrzeit",
    [11:00 - 11:30],
  )

  #protocol-field(
    "Ablauf",
    [
     1. Ackerman stellt vor, wie eine typische Phishing-Simulation bei der avantguard cyber security AG aussieht.
     2. Tarlós stellt Fragen zur Phishing-Infrastruktur.
     3. Ackerman spezifiziert das Problem bei der Phishing-Simulation.
     4. Es wurde eine für diese Studienarbeit relevante Experimentidee entwickelt.
    ],
  )

  #protocol-field(
    "Erkenntnisse",
    [
        - Für die Phishing-Infrastruktur werden die kleinsten Ubuntu-VMs auf Azure gemietet. Auf einer VM wird der GoPhish-Server gehostet, während eine andere aktuell als Reverse-Proxy verwendet wird.
        - Das Admin-Portal des GoPhish-Servers ist nur intern von dem IP-Bereich von avantguard erreichbar; alle anderen IPs werden geblockt.
        - Avantguard hat lange Let's-Encrypt-Zertifikate verwendet, neuerdings aber von Azure ausgestellte Zertifikate (https://learn.microsoft.com/en-us/azure/virtual-machines/create-fqdn). Das hat den Vorteil, dass Microsoft Ltd. der Aussteller des Zertifikats ist.
        - Bei Phishing-Simulationen werden fast ausschliesslich Microsoft-Login-Kopien verwendet. 
        - Bei verschiedenen Kunden ist eine Änderung des Microsoft-Logos und des Hintergrunds vorgesehen, die bei der Phishing-Simulation repliziert werden muss. Firmen können das Logo und das Hintergrundbild von ihrem Microsoft-Login individualisieren.
        - Die aktuell verwendete Microsoft-Login-Kopie von avantguard basiert auf einem Template und wurde von Hand geschrieben.
        - Avantguard hat das Problem, dass ihres Phishing-Landing-Page nach dem Start der Phishing-Simulation meistens innerhalb von zwei Tagen als Phishing markiert wird. Falls die E-Mails nicht ausgeschickt werden, wird das Landing-Page nicht als Phishing markiert. Daraus haben Ackerman und Tarlós abgeleitet, dass höchstwahrscheinlich die E-Mail-Provider die Links zum Scannen weiterleiten. 
        - Um das in der letzten Bulletpoint erwähnte Problem zu bestätigen, wurde ein Experiment konzipiert, bei dem der Website-Verkehr einer Phishing-Webseite vor und nach dem Versenden von E-Mails beobachtet werden sollte.
        - Ein potenzielles IOC von GoPhish könnte der statische URL-Parameter "id" sein.
        - Die Ergebnisse der Studienarbeit sollten in Form von einer Präsentation bei avantguard vorgestellt werden. Wagner darf ebenfalls eingeladen werden. Die Präsentation sollte der Firma einen Mehrwert bieten und die Kernaussagen der Arbeit ohne schulische Formalitäten vermitteln.
    ],
  )
]


=== Statusmeeting 1

#let protocol-field(label, content) = {
  grid(
    columns: (2.8cm, 1fr),
    column-gutter: 1em,
    inset: (top: 0.30em, bottom: 0.30em),
    align: (left, left),
    [#text(weight: "bold")[#label]],
    [#content],
  )
}

#block(
  width: 100%,
  stroke: 0.7pt + luma(180),
  radius: 4pt,
  inset: 0.8em,
)[
  #protocol-field(
    "Teilnehmende",
    [Dr. Arno Wagner, András Tarlós],
  )

  #protocol-field(
    "Datum",
    [26.10.2026],
  )

  #protocol-field(
    "Uhrzeit",
    [15:10-15:30],
  )

  #protocol-field(
    "Ablauf",
    [
      1. Tarlós stellt die verschiedenen Layer der Verteidigung in der Tiefe vor.
      2. Tarlós versucht, den aktuellen Stand der Phishing-Landing-Page zu zeigen, wegen eines Logik-Fehlers ist das aber nicht möglich.
      3. Dr. Wagner gibt Feedback.
    ],
  )

  #protocol-field(
    "Erkenntnisse",
    [
- Reverse-DNS-Queries sind zu langsam in diesem Kontext. => Lieber diese Technik nicht verwenden.
    ],
  )
]


=== Statusmeeting 2


#let protocol-field(label, content) = {
  grid(
    columns: (2.8cm, 1fr),
    column-gutter: 1em,
    inset: (top: 0.30em, bottom: 0.30em),
    align: (left, left),
    [#text(weight: "bold")[#label]],
    [#content],
  )
}

#block(
  width: 100%,
  stroke: 0.7pt + luma(180),
  radius: 4pt,
  inset: 0.8em,
)[
  #protocol-field(
    "Teilnehmende",
    [Sandro Ackermann, András Tarlós],
  )

  #protocol-field(
    "Datum",
    [02.11.2026],
  )

  #protocol-field(
    "Uhrzeit",
    [19:30-20:30],
  )

  #protocol-field(
    "Ablauf",
    [
      1. Die Idee des _Cloudflare Workers_ wird präsentiert.
      2. Die aktuelle Phishing-Landing-Page-Version wird demonstriert.
      3. Ackermann gibt Feedback.
    ],
  )

  #protocol-field(
    "Erkenntnisse",
    [
- Es ist wichtig, dass die E-Mail-Adresse beim Öffnen der Phishing-Landing-Page schon vorgefüllt ist.
    ],
  )
]

=== Abschlusspräsentation

#let protocol-field(label, content) = {
  grid(
    columns: (2.8cm, 1fr),
    column-gutter: 1em,
    inset: (top: 0.30em, bottom: 0.30em),
    align: (left, left),
    [#text(weight: "bold")[#label]],
    [#content],
  )
}

#block(
  width: 100%,
  stroke: 0.7pt + luma(180),
  radius: 4pt,
  inset: 0.8em,
)[
  #protocol-field(
    "Teilnehmende",
    [Dr. Arno Wagner, Sandro Ackermann, András Tarlós],
  )

  #protocol-field(
    "Datum",
    [18.12.2026],
  )

  #protocol-field(
    "Uhrzeit",
    [13:00-15:00],
  )

  #protocol-field(
    "Ablauf",
    [
      1. Tarlós präsentiert die Ergebnisse der Studienarbeit.
        - Überblick über das Projekt zeigen.
        - GoPhish-Demonstration.
        - Phishing-Landing-Page-Variationen zeigen.
        - Ansible-Playbook des GoPhish-Servers zeigen.
        - _Cloudflare Worker_ inklusive Cloudflare Dashboard zeigen. 
      2. Dr. Wagner und Ackermann stellen Fragen während der Präsentation.
      3. Abschluss.
    ],
  )

  #protocol-field(
    "Erkenntnisse",
    [
- Dr. Arno Wagner und Sandro Ackermann sind über den Endzustand der Studienarbeit zumindest oberflächlich informiert.
    ],
  )
]
