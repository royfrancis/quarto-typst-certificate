// text sizes on a type scale, as multiples of the base font size
#let scale-ratio = 1.25
#let size-h1 = calc.pow(scale-ratio, 5) * 1em
#let size-h2 = calc.pow(scale-ratio, 4) * 1em
#let size-h3 = calc.pow(scale-ratio, 3) * 1em
#let size-h5 = scale-ratio * 1em
#let size-small = calc.pow(scale-ratio, -1) * 1em
#let size-smaller = calc.pow(scale-ratio, -2) * 1em

// convert hex string to color, the dollar sign is doubled for pandoc
#let parse-color(name, value) = {
  assert(
    type(value) == str and value.match(regex("^#([0-9a-fA-F]{3,4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$$")) != none,
    message: name + " must be a quoted hex color that starts with #, for example \"#444444\""
  )
  rgb(value)
}

// stop if a size has no unit or a unit that is not supported, or is negative
#let check-sizes(sizes) = {
  for (name, value) in sizes {
    assert(
      type(value) == length,
      message: name + " needs a unit (mm, cm, in, pt or em), for example 8mm or 11pt"
    )
    assert(value.abs >= 0pt and value.em >= 0, message: name + " must not be negative")
  }
}

// fixed text, in english for languages that are not listed
#let default-labels = (
  date: "Date",
  location: "Location",
  length: "Duration",
  topics: "Topics covered"
)
#let label-translations = (
  sv: (
    date: "Datum",
    location: "Plats",
    length: "Omfattning",
    topics: "Innehåll"
  )
)

// block with a fixed distance to the content above
#let section(above, body) = block(above: above, below: 0pt, width: 100%, body)

// uppercase label
#let caption-text(body) = text(size-small, weight: 600, tracking: 0.1em, upper(body))

// bulleted topics, filled down the first column and then the second
#let topic-list(topics, color) = {
  set par(leading: 0.55em)
  let item(topic) = grid(
    columns: (1em, 1fr),
    pad(top: 0.27em, circle(radius: 0.16em, fill: color)),
    topic
  )
  let half = calc.ceil(topics.len() / 2)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    stack(spacing: 0.75em, ..topics.slice(0, half).map(item)),
    stack(spacing: 0.75em, ..topics.slice(half).map(item))
  )
}

// signature image with name and details below
#let signature(signer, height) = {
  set par(leading: 0.55em)
  stack(
    spacing: 0.85em,
    // space is kept when there is no image, so that names stay aligned
    box(height: height, if signer.image != none {
      image(signer.image.path, alt: signer.image.alt, height: 100%, fit: "contain")
    }),
    ..(
      if signer.name != none { text(weight: 700, signer.name) },
      signer.text,
    ).filter(it => it != none)
  )
}

#let nbis-certificate(

  title: none,
  document-title: none,
  date: none,
  gap: 96pt,
  intro: none,
  participant: none,
  statement: none,
  workshop: none,
  date-range: none,
  location: none,
  length: none,
  topics: (),
  signers: (),
  sign-height: 14mm,
  bg-image: none,
  logo-image: none,
  logo-height: 10mm,
  footnotes: none,
  version: none,
  footer-text: none,
  lang: "en",
  region: none,
  font: "Lato",
  font-size: 11pt,
  text-color: "#444444",
  accent-color: "#A7C948",
  body

) = {

  check-sizes((
    gap: gap,
    sign-height: sign-height,
    logo-height: logo-height,
    font-size: font-size,
  ))
  assert(font-size.abs > 0pt or font-size.em > 0, message: "font-size must be larger than zero")
  let text-color = parse-color("text-color", text-color)
  let accent-color = parse-color("accent-color", accent-color)
  let labels = label-translations.at(lang, default: default-labels)

  // pdf metadata
  set document(title: document-title)

  // body font, all other text sizes are relative to this
  // letters that the font does not have are taken from other installed fonts
  set text(
    font-size,
    font: font,
    fill: text-color,
    weight: "regular",
    lang: lang,
    region: region
  )
  show raw: set text(font: font)
  set par(leading: 0.65em, spacing: 1.4em)
  set line(stroke: black)
  set table.hline(stroke: black)

  set page(
    fill: auto,
    margin: (left: 2.5cm, right: 2.5cm, top: 4.5cm, bottom: 5cm),
    header-ascent: 12mm,
    footer-descent: 0pt,
    background: if bg-image != none {
      place(center + top, image(bg-image.path, alt: bg-image.alt, width: 100%, height: 100%, fit: "cover"))
    },

    header: if logo-image != none {
      align(left, image(logo-image.path, alt: logo-image.alt, height: logo-height, fit: "contain"))
    },
    // placed from the bottom, so that longer or larger text grows upwards
    footer: align(bottom, pad(bottom: 14mm, {
      set text(size-smaller)
      set par(leading: 0.5em, spacing: 1em, justify: true)
      set block(spacing: 1em)
      footnotes
      let stamp = (version, date).filter(it => it != none).join([ ])
      pad(top: 1pt, (footer-text, stamp).filter(it => it != none).join([ • ]))
    }))
  )

  // configure headings. styles that a brand file can change are set, so that the template keeps its own
  show heading: set text(font: font, fill: text-color, weight: "bold", style: "normal")
  show heading: set par(leading: 0.65em)
  show heading.where(level: 1): set text(1.1em)
  show heading.where(level: 1): set par(leading: 0.4em)
  show heading.where(level: 1): set block(below: 0.8em)
  show heading: it => {
    set text(weight: 600) if it.level > 2
    it
  }

  // underline links.
  show link: underline
  show link: set text(fill: text-color)

  // title
  section(0pt, text(size-h1, weight: 700, tracking: 0.03em, title))

  // participant and workshop
  if intro != none { section(gap, intro) }
  section(if intro != none { 15pt } else { gap }, text(size-h2, weight: 700, participant))
  if statement != none { section(20pt, statement) }
  if workshop != none { section(13pt, text(size-h3, weight: 600, workshop)) }

  // workshop details, columns fit their content with a thick line before each
  let details = (
    (labels.date, date-range),
    (labels.location, location),
    (labels.length, length),
  ).filter(it => it.at(1) != none)
  if details.len() > 0 {
    // strokes are centered on the edge, so half the width is added to stay within the margin
    let bar = 3pt
    section(28pt, pad(left: bar / 2, grid(
      columns: details.len(),
      column-gutter: 9mm,
      ..details.map(it => block(
        stroke: (left: bar + accent-color),
        inset: (left: 4mm, y: 0.5mm),
        stack(
          spacing: 0.65em,
          caption-text(it.at(0)),
          text(size-h5, weight: 600, it.at(1))
        )
      ))
    )))
  }

  // topics
  if topics.len() > 0 {
    section(30pt, caption-text(labels.topics))
    section(11pt, topic-list(topics, accent-color))
  }

  // optional free text, when there is none the larger space below applies
  v(24pt, weak: true)
  {
    set par(justify: true)
    body
  }

  // signatures, kept together on the same page
  if signers.len() > 0 {
    v(36pt, weak: true)
    // equal columns that fill the width, at most three per row
    block(breakable: false, width: 100%, grid(
      columns: (1fr,) * calc.min(signers.len(), 3),
      column-gutter: 6mm,
      row-gutter: 20pt,
      ..signers.map(it => signature(it, sign-height))
    ))
  }
}
