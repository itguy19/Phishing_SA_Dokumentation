#import "@preview/ost-ifs-thesis:1.0.0": appendix, template, toc
#import "meta.typ": *

#show: template.with(
  title: doc-title,
  subtitle: doc-subtitle,
  authors: doc-authors,
  advisor: doc-advisor,
  co-advisor: doc-co-advisor,
  expert: doc-expert,
  thesis-type: doc-thesis-type,
  lang: "de",
)

#set text(lang: "de")
// ─────────────────────────────────────────────
//  Preliminary Pages
// ─────────────────────────────────────────────

#include "chapters/00_Preliminary.typ"

// ─────────────────────────────────────────────
//  Table of Contents
// ─────────────────────────────────────────────

#show: toc

// ─────────────────────────────────────────────
//  Main Content
// ─────────────────────────────────────────────

#include "chapters/01_Introduction.typ"
#include "chapters/02_StateOfTheArt.typ"
#include "chapters/03_Requirements.typ"
#include "chapters/04_Design.typ"
#include "chapters/05_Implementation.typ"
#include "chapters/06_QualityAssurance.typ"
#include "chapters/08_Conclusion.typ"

// ─────────────────────────────────────────────
//  Appendix
// ─────────────────────────────────────────────

#show: appendix

#include "chapters/A_ProjectManagement.typ"
#include "chapters/B_PersonalReflection.typ"

= Diagramme
#outline(title: none, target: figure.where(kind: image))

= Tabellen
#outline(title: none, target: figure.where(kind: table))

= Listen
#outline(title: none, target: figure.where(kind: raw))

= Literaturverzeichnis
#bibliography("resources/refs.yaml", title: none, style: "ieee")

= Hilfsmittelverzeichnis
#include "chapters/G_Helps.typ"

= Maldev Academy
#include "chapters/I_MaldevAcademy.typ"

= Anhang
#include "chapters/H_Appendix.typ"
