#import "@preview/ost-ifs-thesis:1.0.0": styled-table

= Einleitung

== Hintergrund

Um Phishing zu bekämpfen, wurden viele Strategien entwickelt; einerseits existieren technische Sicherheitslösungen, die dabei helfen können, Nutzer vor Phishing-Versuchen zu bewahren, indem sie bösartige oder verdächtige Webseiten blockieren.
Solche technischen Sicherheitsmassnahmen sind effektiv. Doch genau wie bei Maschinen, muss auch das Fachpersonal eines Unternehmens gehärtet werden, indem es trainiert wird, Phishing-Webseiten zu erkennen.  Die Arbeit von Ho et al. @ho-2025-understanding diskutiert, wie _Security Awareness Trainings_ an sich gemäss empirischen Untersuchungen die Phishing-Awareness nicht zwangsläufig verbessern. Was bei diesem Problem hilft, ist ein praktisches, simulationsbasiertes _Security Awareness Training_, eine Phishing-Simulation. Wie die zentralen Ergebnisse von Alluqmani et al. @alluqmani-2025-assessing zeigen, verringert eine Phishing-Simulation die Anfälligkeit von Nutzern für Phishing-Webseiten signifikant.

avantguard cyber security AG, der Praxispartner dieser Arbeit, bietet Phishing-Simulationen für ihre Kunden an.
In letzter Zeit erkennen Sicherheitssysteme jedoch die Phishing-Landing-Pages des Praxispartners, was zur gekürzten Verfügbarkeit der Simulationsumgebung führt und deren Effektivität senkt.

Eine Phishing-Simulation läuft im Allgemeinen wie in @phishing-simulation-ablauf dargestellt ab:

#figure(
  image("/assets/phishing-simulation.png"),
  caption: [
    Ablauf einer Phishing-Simulation
  ],
) <phishing-simulation-ablauf>

== Ziele

Ziel dieser Arbeit ist, eine Phishing-Landing-Page für avantguard cyber security AG zu entwickeln, welche gängige Sicherheitssysteme umgeht. Dadurch soll die Verfügbarkeit der Simulationsumgebung verlängert werden, damit das Personal der Kunden reibungslos von den positiven Lerneffekten der Phishing-Simulationen profitieren kann.

== Begriffsdefinitionen

In der Arbeit kommen gewisse Wörter immer wieder vor, deren Bedeutung am Anfang geklärt werden muss. In diesem Kapitel werden mithilfe einer Liste ein gemeinsames Verständnis und ein gemeinsamer Wortschatz etabliert.

#figure(
  caption: [Liste von Begriffsdefinitionen.],
  styled-table(
    columns: (auto, auto),
    header: ("Wort", "Bedeutung"),

    [Zielperson], [Eine Person, an die im Rahmen einer Phishing-Simulation ein Phishing-E-Mail ausgeschickt wird; das könnte zum Beispiel eine Angestellte eines Unternehmens sein.],
    [Phishing-Landing-Page], [In dieser Arbeit verwendete Synonyme sind Phishing-Webseite und Landing-Page. Gemeint ist eine täuschend echt aussehende Login-Webseite, die Zielpersonen auffordert, ihre Zugangsdaten einzugeben, um sie zu stehlen.],
    [Sicherheitsscanner], [Automatisierte Prüf- oder Überwachungssysteme, die versteckte Gefahren, Zutritte oder Schwachstellen erkennen. ],
    [Crawler], [Automatisierte Computerprogramme, die das Web systematisch über Hyperlinks durchsuchen.],
    [Scanner], [Eine Software, die Webseiten automatisiert durchsucht.],
    [Bots], [In dieser Arbeit sind mit Bots die verschiedenen Sicherheitsscanner, Crawler und Scanner gemeint, die das Internet durchforsten.],
  ),
)

== Rahmenbedingungen

Dies ist eine Studienarbeit in Informatik, die an der Ostschweizer Fachhochschule verfasst wird. Für die Arbeit sind 240 Stunden vorgesehen (\~17 Stunden pro Woche während des Semesters). Nach einem erfolgreichen Abschluss werden dem Studierenden 8 ECTS-Credits in der Kategorie "Studien- und Bachelorarbeit" angerechnet.