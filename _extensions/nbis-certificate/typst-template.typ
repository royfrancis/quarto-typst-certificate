#let ink = rgb("#444444")
#let lime = rgb("#A7C948")

#set text(font: "Lato", fill: ink)
#set par(leading: 0.65em)
#set block(spacing: 1.4em)

// paragraph spacing is a separate setting in newer typst versions
#let has-par-spacing = sys.version >= version(0, 12, 0)
#set par(spacing: 1.4em) if has-par-spacing

// text sizes on a type scale, as multiples of the base font size
#let scale-ratio = 1.25
#let size-h1 = calc.pow(scale-ratio, 5) * 1em
#let size-h2 = calc.pow(scale-ratio, 4) * 1em
#let size-h3 = calc.pow(scale-ratio, 3) * 1em
#let size-h5 = scale-ratio * 1em
#let size-small = calc.pow(scale-ratio, -1) * 1em
#let size-smaller = calc.pow(scale-ratio, -2) * 1em

// block with a fixed distance to the content above
#let section(above, body) = block(above: above, below: 0pt, width: 100%, body)

// uppercase label
#let caption-text(body) = text(size-small, weight: 600, tracking: 0.1em, upper(body))

// bulleted topics, filled down the first column and then the second
#let topic-list(topics) = {
  set par(leading: 0.5em)
  let item(topic) = grid(
    columns: (1em, 1fr),
    pad(top: 0.27em, circle(radius: 0.16em, fill: lime)),
    topic
  )
  let half = calc.ceil(topics.len() / 2)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    stack(spacing: 0.65em, ..topics.slice(0, half).map(item)),
    stack(spacing: 0.65em, ..topics.slice(half).map(item))
  )
}

// signature image with name and details below
#let signature(signer, height) = {
  set par(leading: 0.55em)
  stack(
    spacing: 0.85em,
    // space is kept when there is no image, so that names stay aligned
    box(height: height, if signer.image != none {
      image(signer.image, height: 100%, fit: "contain")
    }),
    text(weight: 700, signer.name),
    signer.text
  )
}

#let nbis-certificate(

  title: none,
  date: none,
  headnotes-1: none,
  headnotes-2: none,
  gap: 96pt,
  intro: none,
  participant: none,
  statement: none,
  workshop: none,
  dates: none,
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
  fontsize: 11pt,
  body

) = {

  // pdf metadata
  set document(title: title)

  // body font, all other text sizes are relative to this
  set text(fontsize, font: "Lato")

  set page(
    margin: (left: 2.5cm, right: 2.5cm, top: 4.5cm, bottom: 5cm),
    header-ascent: 12mm,
    footer-descent: 0pt,
    background: if bg-image != none {
      place(center + top, image(bg-image.path, width: 100%, height: 100%, fit: "cover"))
    },

    header: grid(
      columns: (auto, 1fr),
      column-gutter: 6mm,
      align(left + horizon, stack(
        spacing: 0.6em,
        text(weight: "medium", tracking: 0.08em, headnotes-1),
        text(size-h5, weight: "medium", tracking: 0.08em, headnotes-2)
      )),
      if logo-image != none {
        align(right + horizon, image(logo-image.path, height: logo-height, fit: "contain"))
      }
    ),
    // placed from the bottom, so that longer or larger text grows upwards
    footer: align(bottom, pad(bottom: 14mm, {
      set text(size-smaller)
      set par(leading: 0.5em)
      set block(spacing: 1em)
      set par(spacing: 1em) if has-par-spacing
      set par(justify: true)
      footnotes
      pad(top: 1pt, (version, date).filter(it => it != none).join([ ]))
    }))
  )

  // configure headings.
  show heading.where(level: 1): set text(1.1em)
  show heading.where(level: 1): set par(leading: 0.4em)
  show heading.where(level: 1): set block(below: 0.8em)
  show heading: it => {
    set text(weight: 600) if it.level > 2
    it
  }

  // underline links.
  show link: underline

  // title
  section(0pt, text(size-h1, weight: 700, tracking: 0.03em, title))

  // participant and workshop
  if intro != none { section(gap, intro) }
  section(if intro != none { 15pt } else { gap }, text(size-h2, weight: 700, participant))
  if statement != none { section(20pt, statement) }
  if workshop != none { section(13pt, text(size-h3, weight: 600, workshop)) }

  // workshop details, columns fit their content with a thin line in between
  let details = (
    ("Date", dates),
    ("Location", location),
    ("Duration", length),
  ).filter(it => it.at(1) != none)
  if details.len() > 0 {
    section(28pt, grid(
      columns: 2 * details.len() - 1,
      column-gutter: 6mm,
      ..details.map(it => stack(
        spacing: 0.65em,
        caption-text(it.at(0)),
        text(size-h5, weight: 600, it.at(1))
      )).intersperse(line(angle: 90deg, length: 2.15em, stroke: 0.75pt + lime))
    ))
  }

  // topics
  if topics.len() > 0 {
    section(30pt, caption-text("Topics covered"))
    section(11pt, topic-list(topics))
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
