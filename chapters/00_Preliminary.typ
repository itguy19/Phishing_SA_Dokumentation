#import "@preview/ost-ifs-thesis:1.0.0": styled-table


#align(center)[
  #text(size: 14pt, smallcaps[Abstract])
]

#v(1em)


Diese Arbeit 
*B* Background information  

*P* Purpose of study  

*M* Method used  

*R* Results  

*C* Conclusions and discussion 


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
