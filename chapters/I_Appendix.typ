== FR-5: Direkter Zugriff auf dem GoPhish-Server ist nicht möglich <kein-direkter-zugriff-auf-server>
#figure(
  caption: [Nmap-Scan findet keine offene Ports. Stand: 22.12.2026.],
  image("/assets/nmap-scan-gophish.png")
)

== NFR-2: 0 Erkennungen bei VirusTotal <0-virus-total-erkennungen>

#figure(
  caption: [Keine Erkennungen auf VirusTotal. Stand: 22.12.2026.],
  image("/assets/0-erkennungen-bei-virustotal.png")
)

== Cloudflare Berichte <kampagnendauer-beleg> <cloudflare-berichte>

#let cloudflare-reports = (
  ("../resources/analytics_consortiums_ch_cloudflare.pdf", "Analytics consortiums.ch Cloudflare"),
  ("../resources/analytics_enterprise4_ch_cloudflare.pdf", "Analytics enterprise4.ch Cloudflare"),
  ("../resources/analytics_secureintact_ch_cloudflare.pdf", "Analytics secureintact.ch Cloudflare"),
)
#align(center)[
  #for report in cloudflare-reports {
    for page-number in range(1, 4) {
      pagebreak()
      image(
        report.at(0),
        page: page-number,
        width: 130%,
        height: 120%,
        fit: "contain",
        alt: report.at(1) + " – Seite " + str(page-number),
      )
    }
  }
]
