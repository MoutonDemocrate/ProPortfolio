// =======================================================================
// CV — Laérian Bontinck
// Compile with:  typst compile CV_Bontinck.typ
// (or "typst watch CV_Bontinck.typ" to preview live while you edit)
//
// Everything you're likely to tweak is in the two blocks below:
// the CONTENT variables, and the STYLE variables (colors, fonts, spacing).
// The rest of the file just lays things out using those variables.
// =======================================================================

// ---------- CONTENT ----------
#let name = "Laérian Bontinck"
#let headline = "Ingénieur en Sciences du Numérique — Spécialité Science et Ingénierie du Logiciel"
#let location = "Toulouse, France"
#let email = "laerian.bontinck@gmail.com"
#let phone = "+33 (0)7 82 66 74 76"
#let website = "laerian.com"

// ---------- STYLE ----------
#let primary = rgb("#31004E")   // primary accent (headings, name)
#let secondary = rgb("#370055")   // secondary accent (rules, highlights)
#let ink = rgb("#1A1A1A")   // body text color
#let muted = rgb("#666666")   // dates / secondary text
#let body-font = "Libertinus Serif"
#let body-size = 10pt

#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm))
#set text(font: body-font, size: body-size, fill: ink, lang: "fr")
#set par(justify: false, leading: 0.58em)

// ---------- HELPERS ----------
// A section title with a colored rule underneath.
#let section(title) = [
  #v(0.55em)
  #text(size: 12pt, weight: "bold", fill: primary)[#upper(title)]
  #v(-0.2em)
  #line(length: 100%, stroke: 1pt + secondary)
  #v(0.25em)
]

// One experience / project / education entry.
// `meta` is the right-aligned date or duration; `bullets` is an array of strings.
#let entry(title, meta: none, bullets: ()) = [
  #grid(
    columns: (1fr, auto),
    gutter: 1em,
    strong[#title], if meta != none [#text(size: 9pt, fill: muted)[#meta]] else [],
  )
  #for b in bullets [
    - #b
  ]
  #v(0.35em)
]

// A simple "label: value" line, e.g. for the skills block.
#let field(label, value) = [
  #text(weight: "bold")[#label] #value \
]

// ---------- HEADER ----------
#align(center)[
  #text(size: 22pt, weight: "bold", fill: primary)[#name]
  #v(0.1em)
  #text(size: 11pt, fill: muted)[#headline]
  #v(0.3em)
  #text(size: 9.5pt)[
    #location #h(0.6em) • #h(0.6em)
    #link("mailto:" + email)[#email] #h(0.6em) • #h(0.6em)
    #phone #h(0.6em) • #h(0.6em)
    #link("https://" + website)[#website]
  ]
]
#v(0.3em)
#line(length: 100%, stroke: 1.2pt + primary)

// ---------- PROFIL ----------
#section("Profil")
Ingénieur en informatique diplômé de l'ENSEEIHT (Toulouse, 2026), spécialisé en programmation orientée objet et génie logiciel. Expérience en cryptographie post-quantique, développement de jeux vidéo et gestion de projet, acquise au fil de trois stages et de plusieurs projets menés en équipe. Autodidacte en programmation depuis l'âge de 9 ans, créatif, habitué à prendre des responsabilités d'architecture technique et de leadership d'équipe.
Très familier avec les environnements Linux, que j'utilise depuis que je suis petit sur l'ordinateur familial, et avec lesquels je travaille maintenant quotidiennement depuis 10 ans.
#v(0.2em)
*Recherche actuelle :* un poste d'ingénieur logiciel en CDI, à Toulouse ou dans ses environs.

// ---------- COMPÉTENCES ----------
#section("Compétences")
#field(
  "Langages et outils :",
  "Python, C++, C, C#, Java, Rust, Ada, Shell, HTML/CSS, Godot Engine, Blender",
)
#field(
  "Domaines :",
  "Génie logiciel, développement de jeux vidéo, game design, gestion de projet et architecture logicielle",
)
#field(
  "Transversales :",
  "Leadership, résolution de problèmes, créativité, apprentissage rapide",
)

// ---------- EXPÉRIENCE ----------
#section("Expérience professionnelle")

#entry(
  "Projet de Fin d'Études — Université de Sherbrooke × Banque Nationale du Canada",
  meta: "6 mois · 2026",
  bullets: (
    "Étude et formalisation de la transition cryptographique vers la cryptographie post-quantique",
    "Constitution d'un registre cryptographique et d'un CBOM au format CycloneDX ; travaux sur l'agilité et la gouvernance cryptographiques et sur les racines de confiance HSM",
    "Développement d'applications en Rust (signature de documents, client de coffre de clés) pour appliquer la théorie et vérifier les hypothèses",
    "Benchmarks comparatifs RSA-2048, ECDSA-P256, ML-DSA-65 et SLH-DSA-128f/s avec Criterion",
  ),
)

#entry(
  "Stage de 2e année — Lux Nova Studio (studio indépendant de développement de jeux vidéo)",
  meta: "3 mois · 2025",
  bullets: (
    "Directeur créatif, programmeur, designer et artiste sur le jeu narratif \"Dying To Get In\" (Godot 4)",
    "Responsable de l'architecture du projet, de l'organisation de l'équipe, de la gestion du code via GitHub et des décisions créatives finales",
  ),
)

#entry(
  "Stage de 1re année — IRIT (Institut de Recherche en Informatique de Toulouse)",
  meta: "2 mois · 2024",
  bullets: (
    "Recréation d'un prototype d'appareil de reconstruction 3D",
    "Génération d'un dataset artificiel pour l'entraînement de l'algorithme",
    "Création de modèles et matériaux pour tester les limites du système",
  ),
)

// ---------- PROJETS ----------
#section("Projets académiques et personnels")

#entry(
  "C.A.R.T.E.L — Application web pour la ludothèque étudiante \"Le Cartel\"",
  meta: "Projet d'études · 2025",
  bullets: (
    "Frontend Svelte/Vite, backend Spring Boot/Maven, base HSQLDB",
    "Responsable du frontend côté admin (Svelte, SCSS, direction artistique brutaliste)",
  ),
)

#entry(
  "F.R.E.D — Framework de Review d'Exercices en Direct",
  meta: "Projet long · 2026",
  bullets: (
    "Framework Java open-source pour la correction automatique de code étudiant (compilation, JUnit, Checkstyle, Valgrind, tests boîte noire)",
    "Responsable de l'architecture, de la documentation et des tests pour le langage Ada",
  ),
)

#entry(
  "M.I.A.O.U — Dispositif sonore contrôlable collectivement",
  meta: "Projet associatif · 2026",
  bullets: (
    "Bot Discord en Java (JDA) et couche Python (RPi.GPIO, yt-dlp) sur Raspberry Pi",
    "Détection d'occupation de la salle par capteur d'ouverture pour couper la musique automatiquement",
  ),
)

#entry(
  "Drehmal : PRIMΩRDIAL",
  meta: "Jeu communautaire, moteur Godot",
  bullets: (
    "Model artist / animateur ; développement d'un installateur autonome",
    "Contribution au moteur open-source Godot Engine",
  ),
)

#entry(
  "MATh.en.JEANS — \"Avalanches\"",
  meta: "2017–2018",
  bullets: ("Modélisation du problème en Python pour permettre des simulations",),
)

// ---------- FORMATION ----------
#section("Formation")

#entry("ENSEEIHT, Toulouse — Diplôme d'ingénieur en Sciences du Numérique, spécialité Science et Ingénierie du Logiciel", meta: "2023 – 2026")
#entry("CPGE Châtelet, Douai — PSI* (Physique – Sciences pour l'Ingénieur)", meta: "2022 – 2023")
#entry("CPGE Châtelet, Douai — PCSI (Physique – Chimie – Sciences pour l'Ingénieur)", meta: "2021 – 2022")
#entry(
  "Baccalauréat Scientifique, section bilingue — Lycées Queneau (Villeneuve-d'Ascq) et Rostand (Roubaix)",
  meta: "2021",
)

// ---------- LANGUES ----------
#section("Langues")
- Français — langue maternelle
- Anglais — C2 (2026), C1 (2021)
- Allemand — B1 (2018)

// ---------- ENGAGEMENT ASSOCIATIF ----------
#section("Engagement associatif")
- Président, AC7PT (association d'inclusivité et de bien-être étudiant)
- Président, !mprobables (club d'improvisation théâtrale)
- Vice-Président, 7Fault (club de développement de jeux vidéo)
- Délégué du département Sciences du Numérique (3e année)

// ---------- CENTRES D'INTÉRÊT ----------
#section("Centres d'intérêt")
Modélisation 3D, musique, développement de jeux vidéo, animation, peinture, photographie expérimentale

#v(0.4em)
#align(center)[
  #text(size: 9pt, fill: muted)[Portfolio : laerian.com]
]
