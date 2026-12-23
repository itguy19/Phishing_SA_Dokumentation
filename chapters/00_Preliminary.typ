#import "@preview/ost-ifs-thesis:1.0.0": styled-table


#align(center)[
  #text(size: 14pt, smallcaps[Abstract])
]

#v(1em)

Gängige Sicherheitsscanner und Bots im Internet erkennen Phishing-Webseiten immer häufiger. Aus dem beabsichtigten Grund, Computernutzer vor echten Phishing-Versuchen zu schützen, sind die Bemühungen rund um dieses Thema wünschenswert. Bei Phishing-Simulationen jedoch, bei denen das Training von Mitarbeitenden oberste Priorität geniesst, sollte die genehmigte Phishing-Webseite nicht geblockt werden; solche Phishing-Erkennungen sind in diesem Kontext unerwünscht und beeinträchtigen das Ziel der Phishing-Simulationen.

Das Ziel dieser Arbeit war die Entwicklung einer scannerresilienten Phishing-Infrastruktur und deren Testen, um die Lebensdauer -- die Zeit, bis eine Phishing-Webseite erkannt wird und Browser Nutzer mit einem roten Bildschirm warnen -- einer Phishing-Simulation zu verlängern.

Die Phishing-Infrastruktur wurde mit der Philosophie "Verteidigung in der Tiefe" gebaut, wobei mehrere Bot-Abwehr- und Anti-Analysis-Massnahmen eingesetzt wurden (z.B. Geoblocking, User-Agent-Analysen, Webdriver-Erkennung, etc.), um die Entdeckung der Phishing-Webseite zu verhindern. Zuerst wurden Cloudflare Workers verwendet, um Anfragen von Zielpersonen auszuwerten, zu verarbeiten und zu loggen. Anschliessend wurde eine Azure-VM mit einer installierten GoPhish-Instanz genutzt, um Phishing-Webseiten zu veröffentlichen. Das Aufsetzen des GoPhish-Servers wurde teils mit einem Ansible-Playbook automatisiert, um die Reproduzierbarkeit zu verbessern. Die Infrastruktur wurde anschliessend mit vier kleinen, diversen Experimenten getestet, um deren Qualität zu verifizieren.

Die Phishing-Infrastruktur erwies sich als besonders scannerresilient, da bei keinem der durchgeführten Experimente die Phishing-Webseiten als solche erkannt wurden. Die Täuschungsqualität konnte durch kleine Personentests bestätigt werden: 5 von 6 Personen haben ihre Zugangsdaten auf der Phishing-Webseite eingegeben. 

Die eingesetzten Verteidigungstechniken der Phishing-Infrastruktur sind durchaus erfolgreich gewesen. Angreifer können auch moderne Phishing-Erkennungsmechanismen umgehen, um ihr Ziel zu erreichen. In der Weiterentwicklung und Optimierung der Infrastruktur besteht weiterhin viel Potenzial.

*Schlüsselwörter*: Cybersicherheit, Phishing, Operational Security, Cloudflare

#pagebreak()
#align(center)[
  #text(size: 14pt, smallcaps[Danksagung])
]

An dieser Stelle möchte ich mich herzlich für die Unterstützung während der Studienarbeit bedanken. Ich danke Dr. Arno Wagner, dass er sich bereit erklärt hat, diese Studienarbeit zu betreuen und mich bei allfälligen Schwierigkeiten zu unterstützen. Ebenso danke ich der avantguard cyber security AG, dass ich dieses Projekt im Rahmen meiner Studienarbeit für sie dürchführen durfte. Insbesondere möchte ich mich bei Pascal Sommer für die Idee zur Studienarbeit bedanken, sowie bei Sandro Ackermann, der während des Semesters als Ansprechsperson zur Verfügung stand.

#v(1em)
#align(center)[
  #text(size: 14pt, smallcaps[Stellungnahme zum Einsatz von Künstlicher Intelligenz])
]

Trotz der Erlaubnis des Departements Informatik an der OST, KI-Tools frei zu verwenden, wurde in der gesamten Dokumentation dieser Studienarbeit auf die Verwendung von _Generative AI_ zur Generierung von Text verzichtet. Sämtliche Texte wurden zunächst vollständig selbst verfasst; erst im Anschluss wurde _Generative AI_ ergänzend eingesetzt, um Grammatikfehler zu korrigieren, Gegenlesen durchzuführen, Widersprüche als externer Reviewer aufzudecken und den Textfluss zu verbessern.

Wäre die gesamte Dokumentation von _Generative AI_ generiert worden, würde ich den Leser damit nicht würdigen, da dieser den Text ebenso gut selbst mittels _Generative AI_ bewerten lassen könnte. Zudem hätte eine solche Dokumentation für mich als Verfasser der Arbeit keinen didaktischen bzw. epistemischen Wert, da das Schreiben selbst überflüssig geworden wäre.


#pagebreak()

#align(center)[
  #text(size: 14pt, smallcaps[Abkürzungsverzeichnis])
]


#figure(
  caption: [Liste aller Abkürzungen],
  styled-table(
    columns: (auto, auto),
    header: ("Abkürzung", "Bedeutung"),

    [ML], [Machine Learning],
    [DL], [Deep Learning],
    [CNN], [Convolutional Neural Network],
    [OPSEC], [Operational Security],
    [VPC], [Virtual Private Cloud],
  ),
)
