#import "@preview/ost-ifs-thesis:1.0.0": styled-table

= Implementation <implementation>

== Technologien

=== GoPhish

Ein Open-Source-Phishing-Framwork das unter anderen Firmen verbreitet ist und auch beim Praxispartner dieser Arbeit eingesetzt wird. Es ist ein mächtiges, in Go geschriebenes, Tool, welches Pentestern erlaubt, Phishing-Simulationen zu verwalten; E-Mail-Vorlagen und Landing-Pages zu erstellen; geöffnete Phishing-E-Mails zu tracken; sowie Statistiken und Berichte für Kunden-Reports erstellen lässt. Wegen diesen beliebten Features wird dieses Tool oft im Rahmen von Security-Awareness-Trainings sowie Red-Team- oder Pentest-Aufträgen verwendet.   

=== Microsoft Azure

Ein weltweit bekanntes Cloud-Computing-Plattform. Für diese Arbeit wird das "Azure for Students" Angebot von Azure beansprucht, indem die für Studenten kostenlose virtuelle Maschine (Standard B2ats v2, vCPUs: 2, RAM: 1 GiB und Threads per core: 2) für den GoPhish-Server verwendet wird.

=== Ansible

Ein Open-Source-Tool für IT-Automatisierung. Dieses Tool wird mit dem Ziel eingesetzt, die Transparenz der Konfigurationen zu erhöhen und die Reproduzierbarkeit des GoPhish-Servers zu verbessern. Dafür wird für den GoPhish-Server ein Ansible-Playbook geschrieben -- ein Skript, welches die einzelnen Konfigurationsschritte des Servers automatisiert.

=== Cloudflare

Ein _Content Delivery Network (CDN)_ für Webseiten. Anstatt einen Server direkt ins Internet zu stellen, kann Cloudflares weltweites Netzwerk vor einer Webseite dazwischen geschaltet werden. Für diese Arbeit werden zwei Cloudflare-Technologien verwendet: Workers und Tunneling. _Cloudflare Workers_ agieren als serverlose Funktionen und als Eintrittspunkte ins Cloudflare-Netzwerk und können kleine Programme ausführen, um den Internet-Verkehr zu analysieren, und den verarbeiteten Verkehr schlussendlich weiterleiten. Der Cloudflare-Tunnel ist für die Verbindung zwischen dem Worker und dem GoPhish-Server verantwortlich.

#pagebreak()

== Überblick

=== Vom Design zur Implementation

Im Kapitel Konzeption unter Design wurde die fortgeschrittene Infrastruktur in @fortgeschrittene-infrastruktur dargestellt. Nun wird in diesem Kapitel die vorherige Abbildung weiter angepasst und ergänzt, damit auch die ausgewählten Technologien zu sehen sind. In @erweiterte-fortgeschrittene-infrastruktur ist diese Erweiterung ersichtlich.

Falls Empfänger `A` oder `B` auf ihren Phishing-Link im erhaltenen E-Mail klicken, werden sie in Cloudflares Netzwerk weitergeleitet, in dem spezialisierte Cloudflare Workers ihre Anfragen verarbeiten. Danach werden die Anfragen an eine Azure VM weitergeschickt, auf der GoPhish installiert ist. Damit werden auch die verwendeten Technologien ersichtlich: Die Reverse-Proxys `R1` und `R2` sind konfigurierte Cloudflare Workers, und `G` ist eine kleine, einfache virtuelle Maschine auf Azure.

#figure(
  image("/assets/fortgeschrittene-infrastruktur-mit-technologien.png"),
  caption: [Erweiteres Diagramm mit beschrifteten Technologien.]
) <erweiterte-fortgeschrittene-infrastruktur>

=== Verteidigung in der Tiefe für die Phishing-Infrastruktur <verteidigung-in-der-tiefe-implementiert>

#pagebreak()

=== Komponenten

Da diese Arbeit aus mehreren Komponenten besteht, wurden bei der Implementierung drei verschiedene Verzeichnisse erstellt, in denen die Logik der jeweiligen Komponenten abgespeichert wurde.

Die ganze Arbeit befindet sich in einem einzigen GitHub-Repository. Alle Projekt-Komponenten beinhalten eine `README.md`-Datei und sind sinngemäss auf Englisch dokumentiert worden.

Das erste Verzeichnis beinhaltet ein Ansible-Playbook für das Aufsetzen und die Härtung des GoPhish-Servers. Dies soll die Nachvollziehbarkeit und Transparenz der Konfiguration erhöhen, da sich im Playbook nachlesen und reproduzieren lässt, wie der GoPhish-Server dieser Arbeit konfiguriert wurde.

Das zweite Verzeichnis beinhaltet JavaScript-Code, welcher das Verhalten des Cloudflare Workers definiert, das heisst, wie er Anfragen von Clients verarbeiten soll.

Das letzte Verzeichnis beinhaltet vier Phishing-Landing-Page-Varianten. Hier soll die Entwicklung der Phishing-Landing-Pages nachvollziehbar werden, die anschliessend auf dem GoPhish-Server hochgeladen wurden, damit sie bei Phishing-Simulationen verwendet werden können. Das Verzeichnis beinhaltet einen Klon der echten Microsoft-Login-Webseite; die produktive und obfuszierte Version der Phishing-Landing-Page; eine Debug-Version mit `console.log()`-Aufrufen, damit das Verhalten der Webseite klarer wird; und eine _defanged_ Version der Phishing-Landing-Page, die das Passwort einer Zielperson nicht stehlt, sondern einfach ein GIF anzeigt.

#figure(
  image("/assets/github-komponenten-diagramm.png", width: 90%),
  caption: [Komponenten dieser Arbeit auf GitHub.]
)

#pagebreak()

=== Request-Flow der Phishing-Infrastruktur

Da die Phishing-Infrastruktur aus mehreren Komponenten besteht, die miteinander verbunden sind, ist es durchaus sinnvoll, den Request-Flow einer Zielperson zum Phishing-Server zu beschreiben.

Eine Phishing-Simulation hat begonnen: Die Phishing-E-Mails wurden an den Mitarbeiter einer Grossfirma ausgeschickt. Wie es auf dem unten stehenden Diagramm @request-flow-phishing-infrastruktur zu sehen ist, öffnet die Zielperson den Phishing-Link im E-Mail und wird zur Domain `login.secureintact.ch` weitergeleitet *(1)*. Diese Domain ist auf Cloudflares Domain-Servern eingetragen worden und zeigt auf einen _Cloudflare Worker_ in Cloudflares Netzwerk; somit wird die Anfrage der Zielperson an den diesen weitergeschickt.

Der _Cloudflare Worker_ *(2)* -- dessen Logik im Rahmen der Arbeit entwickelt wurde -- empfängt die Anfrage und verarbeitet sie. Anhand deterministischer Regeln wird die Anfrage analysiert und entschieden, ob sie von einer legitimen Zielperson oder von einm Bot / Scanner jeglicher Art stammt. In diesem Fall stuft der Worker sie als legitim ein und leitet die Anfrage an einen vordefinierten VPC-Service weiter.

Der VPC-Service *(3)* ist eine kleine, triviale, jedoch unerlässliche Komponente der Infrastruktur. Er verbindet den _Cloudflare Worker_ mit dem _Cloudflare Tunnel_.

#figure(
  image("/assets/request-flow-diagram.png"),
  caption: [Diagramm über den Request-Flow der Phishing-Infrastruktur.],
) <request-flow-phishing-infrastruktur>

Die Anfrage geht danach durch den _Cloudflare Tunnel_ *(4)*, welcher post-quantum verschlüsselt eine sichere Verbindung zwischen dem Cloudflare-Netzwerk und dem GoPhish-Server aufbaut. Damit ein solcher Tunnel erstellt werden kann, muss ein Daemon *(5)* auf dem Server gestartet werden; dies stellt sicher, dass die Verbindung ständig am Leben bleibt. 

Somit erreicht die Anfrage den GoPhish-Server, welcher die Phishing-Landing-Page der Phishing-Simulation hostet und sie der Zielperson anzeigt. Auf diese Art und Weise erreicht die Anfrage aus dem Internet, ausgehend von einer Zielperson, den GoPhish-Server hinter dem Cloudflare-Netzwerk.

=== Reverse-Proxy auf Cloudflare


DNS-Konfiguration, Transfer von Hostpoint. DNS Einträge auf Cloudflares ändern.

#figure(
  image("/assets/cloudflare-worker-code-gruppierung.png"),
  caption: []
)

#set page(flipped: true)

#import "@preview/merman:0.7.0": mermaid

#mermaid("
sequenceDiagram
    autonumber
    participant C as Client
    participant W as Worker (index.js)
    participant A as RequestAnalyzer
    participant R as RiskEvaluationEngine
    participant D as DecoyContentGenerator
    participant V as VPC_SERVICE

    C->>W: HTTP Request
    W->>A: analyze(request)
    A-->>W: analysis (IP, Geo, Route, Bot, Sandbox…)
    W->>R: shouldEvade(analysis)
    R-->>W: {shouldEvade, reason, score}

    alt shouldEvade
        W->>D: generateBenignContent(reason)
        D-->>C: Tarn-Response (404/403/503…)
    else allow
        W->>V: fetch(127.0.0.1 + path)
        V-->>W: Backend-Response
        W-->>C: Response (gehärtete Header)
    end

    Note over W,D: Bei Exception → logError → Decoy('DEFAULT') → ggf. 503
")

#set page(flipped: false)

https://developers.cloudflare.com/dns/zone-setups/full-setup/setup/

#image("/assets/image.png")

#image("/assets/image-1.png")


==== Decoy-Webseiten <decoy-webseiten>
Abhängig davon, wie eine Anfrage aufgebaut ist, werden verschiedene Decoy-Webseiten bereitgestellt. Somit wird sichergestellt, dass Bots die Phishing-Landing-Page nicht zu Gesicht bekommen. In @benign-content-generator-code ist die Logik des Cloudflare Workers zu sehen, anhand derer entschieden wird, welche Decoy-Webseite serviert wird.

Falls eine Anfrage von einer IP-Adresse stammt, die auf der Blacklist des Cloudflare Workers steht, wird zum Beispiel eine "Not Found Page" generiert.

#figure(
  ```javascript
  async generateBenignContent(reason = 'DEFAULT') {
        const generators = {
            // ── Policy blocks ─────────────────────────────────────────────
            IP_BLOCKED: () => this.#generateNotFoundPage(),
            ASN_BLOCKED: () => this.#generateServiceUnavailablePage(),
            GEO_POLICY_BLOCKED: () => this.#generateMaintenancePage(),

            // ── Route / token ─────────────────────────────────────────────
            WRONG_PATH: () => this.#generateNotFoundPage(),
            INVALID_TOKEN: () => this.#generateAccessDeniedPage(),
            MISSING_TOKEN: () => this.#generateAccessDeniedPage(),
            TOKEN_NOT_IN_WHITELIST: () => this.#generateAccessDeniedPage(),
            NO_TOKENS_CONFIGURED: () => this.#generateAccessDeniedPage(),

            // ── Score-based / risk ────────────────────────────────────────
            GEO_RISK: () => this.#generateMaintenancePage(),
            BOT_DETECTED: () => this.#generateBotPage(),
            SANDBOX_DETECTED: () => this.#generateAccessDeniedPage(),
            CF_BOT_SCORE: () => this.#generateBotPage(),
            RISK_THRESHOLD_EXCEEDED: () => this.#generateErrorPage(),

            DEFAULT: () => this.#generateNotFoundPage(),
        };

        const generator = generators[reason] || generators['DEFAULT'];
        return await generator();
    }
  ```,
  caption: [Gekürzter Code von `login.html`.],
) <benign-content-generator-code>

Zusammengezählt wurden sechs Decoy-Webseiten erstellt. Auf der nächsten Seiten in @all-decoy-pages sind alle diese Decoy-Seiten ersichtlich.

#set page(flipped: true)

#figure(
  caption: [Alle mögliche Decoy-Webseiten.],
  image("/assets/decoy-pages-flipped.png")
) <all-decoy-pages>
#set page(flipped: false)

=== GoPhish-Server auf Azure

Damit die einmalige Konfiguration des GoPhish-Servers auch für diese Arbeit transparent bleibt, wurde grössteils Ansible verwendet. Damit kann sichergestellt werden, dass bei einem zweiten Setup die Konfiguration identisch bleibt.

==== Ansible-Playbook des GoPhish-Servers <ansible-playbook-gophish-server>



#pagebreak()

=== Phishing-Landing-Page

==== Entwicklung

Beim Starten einer Phishing-Simulation in GoPhish ist es wichtig, dass eine HTML-Dateie unter _Landing Pages_ abgespeichert wird, damit diese unter _Campaigns_ ausgewählt werden kann. Es gibt verschiedene Arten und Weisen, wie eine Phishing-Landing-Page entwickelt werden kann. Oft schreiben Pentester eine Landing-Page in einem einzigen File, welches den Code für die Struktur der Webseite (HTML), den Design-Code (CSS) sowie den Logik-Code (JavaScript) enthält. Dieser Lösungsansatz ist simpel und funktioniert einwandfrei; jedoch kommt er mit dem Nachteil, dass ein Security-Analyst oder ein Sicherheitsscanner ohne grossen Aufwand herausfinden kann, mit was für einer Webseite sie zu tun hat.

Um das Leben von Security-Analysten und Scannern zu erschweren, wurde in dieser Arbeit die Landing-Page in mehreren kleineren Files aufgeteilt, wie das in @aufbau-phishing-landing-page ersichtlich ist.

#figure(
  image("/assets/landing-page-calls.png"),
  caption: [
    Aufbau der Phishing-Landing-Page.
  ],
) <aufbau-phishing-landing-page>

#figure(
  caption: [Kurze Beschreibung der Verantwortungsbereiche von Landing-Page-Dateien.],
  styled-table(
    columns: (4.3cm, 1fr),
    header: ("Filename", "Beschreibung"),

    [`styles.css`], [Verantwortlich für das massgeschneiderte Design.],
    [`output.css`], [Von Tailwind CSS generiertes File.],
    [`days.min.js`], [Decoy-File, dessen Inhalt nicht verwendet wird. Es ist eine beliebte JavaScript-Bibliothek, die für das Manipulieren, Vergleichen und Formatieren von Daten verwendet wird.],
    [`lodash.min.js`], [Decoy-File und eine beliebte minifizierte Version der JavaScript-Bibliothek Lodash, die eine grosse Sammlung von Hilfsfunktionen bereitstellt.],
    [`jquery.slim.min.js`], [Eine beliebte JavaScript-Bibliothek, jedoch mit verstecktem, massgeschneidertem und obfusziertem JavaScript-Code, der überprüft, ob der Client den Webserver im Incognito-Modus oder mit einem Headless-Browser aufruft.],
    [`login.js`], [Das Herzstück der Landing-Page, JavaScript-Code, der die Microsoft-Phishing-Landing-Page dynamisch von Grund auf aufbaut.],
    [`font.woff`], [Ist ein online heruntergeladenes Font-File, welches am Ende obfuszierten und base64-enkodierten JavaScript-Code beinhaltet, der von `login.js` geladen wird.],
    [`login.html`], [Das HTML-File, welches dem Client geliefert wird und alle zuvor genannten Files zusammenbündelt. Im Körper des Files steht übrigens Decoy-Login-Code.],
  ),
)

Beim Aufruf der Phishing-Landing-Page wird dem _Client_ das `login.html`-File geliefert. Die Landing-Page dieser Arbeit ist so designt worden, dass der Phishing-Code möglichst versteckt wird, sodass die Analyseerschwerungsmassnahmen nicht sofort erkennbar sind. Im `<head>`-Teil des HTML-Codes werden zuerst die zwei CSS-Files `styles.css` und `output.css` geladen. Diese Files sind für das Design verantwortlich und enthalten Tailwind.css Code. 

`lodash.min.js` und `dayjs.min.js` sind ausschliesslich als Decoy importiert worden und deren Code wird nicht verwendet. `jquery.slim.min.js` ist auch eine Decoy-Bibliothek, enthält jedoch obfuszierten und massgeschneiderten Code, welcher den _Client_ auf die echte Microsoft-Webseite weiterleitet, falls: *1)* der Client Incognito-Modus im Webbrowser verwendet oder *2)* der _Client_ mit einem Headless-Browser die Landing-Page aufruft.   

Nach dem alles in `<head>` geladen wurde, wird der `<body>`-Tag gerendert. Der `<body>` enthält eine Decoy-Login-Webseite, welcher in @aufbau-phishing-landing-page weggelassen wurde; dieser Code wird aber nur ausgeführt, aber dem _Client_ ist es unsichtbar. Die tatsächliche Phishing-Landing-Page wird in `login.js` dynamisch aufgebaut. `login.js` ist obfusziert und ladet zusätzlich `font.woff`, was auf dem ersten Blick wie eine ganz normale Web-Schriftarten-Dateiformat aussieht. Nach ein wenig mehr Recherche fällt jedoch auf, dass das File am Ende nach einem Pipe ("|") base64-Code enthält. Dieser Code wird von `login.js` dynamisch geladen, dekodiert und ausgeführt. 

#figure(
  ```html
<!DOCTYPE html>
<html lang="en">

  <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <link rel="icon"
          href="data:image/png;base64,iVBORw0KGgoAAAANSU......">
      <link rel="stylesheet" href="static/styles.css">
      <link rel="stylesheet" href="static/output.css">
      <title>Sign in or register an account</title>
      <script src="static/lodash.min.js"></script>
      <script src="static/jquery.slim.min.js"></script>
      <script src="static/dayjs.min.js"></script>
  </head>

  <body class="login-font">
      <!--......... <DECOY LOGIN-CODE> ..................-->                     
      <script src="static/login.js" data-recipient-email="<EMAIL-DER-ZIELPERSON>"></script>
      <!--......... <DECOY LOGIN-CODE> ..................--> 
  </body>

</html>
  ```,
  caption: [Gekürzter Code von `login.html`.],
)
==== OPSEC-Techniken und Fähigkeiten der Phishing-Landing-Page <opsec-faehigkeiten-phishing-landing-page>

In diesem Abschnitt werden, unabhängig vom jeweiligen Experiment, alle Fähigkeiten der finalen Phishing-Landing-Page aufgelistet. Alle diese Techniken wurden ausführlich in @bot-abwehr-massnahmen und @analyseerschwerung beschrieben. Im Verzeichnis `Phishing-Landing-Page-Variations` unter `defanged` kann in den Dateien `antiAnalysis1.js` und `antiAnalysis2.js` der dazugehörige Code betrachtet werden.

#figure(
  caption: [Übersicht der OPSEC-Techniken der Phishing-Landing-Page],
  styled-table(
    columns: (auto,),
    header: ("Beschreibung"),

    [Incognito-Modus-Erkennung: Falls ein Benutzer die Phishing-Landing-Page in diesem Modus öffnet, wird das als verdächtiges Verhalten eingestuft, und der Benutzer wird auf die echte Microsoft-Login-Webseite weitergeleitet.],
    [Headless-Browser-Erkennung: Browser, die als Headless-Browser identifiziert werden, werden auf die echte Microsoft-Login-Webseite weitergeleitet.],
    [File-Extension-Spoofing: JavaScript wurde am Ende einer `.woff`-Datei hinzugefügt und dynamisch geladen.],
    [Dynamische HTML-Generierung: Anstatt statischem HTML-Code werden alle HTML-Elemente dynamisch von JavaScript gerendert.],
    [Code-_Obfuscation_: Die JavaScript-Logik wurde mit diversen JavaScript-_Obfuscator_-Tools obfusziert.],
    [Dateiaufteilung: Die Phishing-Webseite wird aus mehreren kleinen Dateien zusammengestellt.],
    [Populäre JavaScript-Bibliotheken: Massgeschneiderter JavaScript-Code wurde in eine beliebte JavaScript-Bibliothek eingebettet.],
    [Tastenshortcuts-Erkennung: `F12` und weitere verdächtige Tastenshortcuts werden verhindert.],
    [Tastenschreibgeschwindigkeit: Diese wird analysiert und bei unmenschlichen Geschwindigkeiten wird der Benutzer auf die echte Microsoft-Login-Webseite weitergeleitet.],
    [Kursorgeschwindigkeit: Diese wird analysiert und bei unmenschlichen Geschwindigkeiten wird der Benutzer auf die echte Microsoft-Login-Webseite weitergeleitet.],
  ),
)

#pagebreak()

==== Design

Wie im letzten Kapitel erwähnt, war das Entwicklungs-Motto der Phishing-Landing-Page *"Ähnlich, jedoch nicht identisch."* Deswegen kann ein perfekter Klon der Phishing-Landing-Page nicht einfach so verwendet werden. Falls ein Phishing-Klon der Microsoft-Login-Webseite mit der `SingleFile`-Extension in einem Browser heruntergeladen und in VirusTotals Sandbox-Analyse unterzogen wird, erkennt VirusTotal sofort, dass es sich um ein Phishing-File handelt. Klone sind also leider ausser Frage.

Beim Design der Phishing-Landing-Page wurde das typische Microsoft-Hintergrundbild mit den geometrischen Figuren durch neuen Formationen ersetzt (Siehe @schritt-1-phishing-page). Die bekannten vier Farben des Microsoft-Logos wurden leicht verändert, damit die RGB-Hexadezimalwerte nicht mit den Originalwerten übereinstimmen. Die typischen Microsoft-Login-Texte wurden leicht umgeschrieben, damit Sicherheitsscanner die Landing-Page nicht  anhand von Text-Signaturen erkennen können. Alle anderen Links im ersten Schritt, wie zum Beispiel #text(fill: blue)[Create one!] oder #text(fill: blue)[Can't access your account?], leiten den Benutzer nicht auf andere Seiten weiter.

#figure(
  image("/assets/schritt-1-phishing-page.png", width: 100%),
  caption: [
    Phishing-Login-Seite (1/2), Zoom: 250%.
  ],
) <schritt-1-phishing-page>

#pagebreak()

Bei der Passworteingabe hat der Benutzer die Möglichkeit, entweder mit dem Pfeil in der linken oberen Ecke zu Schritt eins zurückzuspringen oder mit dem `Next`-Knopf das Passwort zusammen mit der zuvor eingegebenen E-Mail-Adresse an den Phishing-Server abzusenden. #text(fill: blue)[Send a code to test.user\@ost.ch] ist funktionsunfähig.

#figure(
  image("/assets/schritt-2-phishing-page.png", width: 100%),
  caption: [
    Phishing-Login-Seite (2/2), Zoom: 250%.
  ],
) <schritt-2-phishing-page>

