# quarto-typst-certificate <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png"><img src="assets/logo.png" alt="NBIS and SciLifeLab" height="28" align="right"></picture>

[![deploy](https://github.com/royfrancis/quarto-typst-certificate/actions/workflows/main.yml/badge.svg)](https://github.com/royfrancis/quarto-typst-certificate/actions/workflows/main.yml)

A quarto extension that uses typst to create a PDF certificate. See the [documentation](https://royfrancis.github.io/quarto-typst-certificate/).

<img src="preview.webp" width="400px">

## Installation

:warning: Requires quarto 1.7 or later.

```
# to install extension and sample template
quarto use template royfrancis/quarto-typst-certificate

# to install only the extension
# quarto add royfrancis/quarto-typst-certificate
```

## Render

```
quarto render template.qmd
```

To modify parameters:

```
quarto render template.qmd --metadata participant:"Sanna Jonsson"
```

`quarto use template` names the sample after the new folder, so use that name instead of `template.qmd`.

## Settings

The content is set in the metadata of the sample. All settings are optional.

| Setting | Content | Default |
|---|---|---|
| `title` | Title at the top of the page, also used as the title of the PDF document | |
| `intro` | Text above the participant name | |
| `participant` | Name of the participant | |
| `statement` | Text above the workshop name | |
| `workshop` | Name of the workshop | |
| `date-range`, `location`, `length` | Workshop details | |
| `topics` | List of topics, shown in two columns | |
| `signers` | List of signers, up to three per row, each with `name`, `text` and an optional `image`. `text` can be a list of lines | |
| `footnotes` | Small text at the bottom of the page | |
| `version` | Version, shown before the date at the bottom of the page | |
| `date`, `date-format` | Date after the version. Use `date: now` for the time of rendering | |
| `footer-text` | Text before the version and date | |
| `lang` | Language code of the text, for example `sv` or `en-GB`. Labels such as "Topics covered" are in Swedish for `sv`, and in English for other languages | `en` |
| `bg-image` | Path to the background image, which covers the page | |
| `logo-image` | Path to the logo at the top left | |
| `logo-height` | Height of the logo. Wide logos are scaled down to fit | `10mm` |
| `sign-height` | Height of the signature images | `14mm` |
| `papersize` | Size of the paper, for example `us-letter` | `a4` |
| `font` | Name of a font, or a list of fonts | `"Lato"` |
| `font-size` | Base font size. Headings scale with it | `11pt` |
| `gap` | Space between the title and the text below | `96pt` |
| `text-color` | Color of all text | `"#444444"` |
| `accent-color` | Color of the lines before the workshop details and of the bullets | `"#A7C948"` |

- Settings that are left out are not shown. Any text below the metadata is placed between the topics and the signatures.
- Sizes must include a unit, for example `10mm` or `11pt`.
- Colors must be quoted, for example `"#444444"`.
- Quote the version (`version: "2.0"`), otherwise trailing zeros are dropped.
- Images can be written as a path, or as `path` with alternative text in `alt`.
- Add `brand: false` if the project has a brand file (`_brand.yml`), to turn off all of its styles.
- Fonts are read from the `fonts` folder next to the document and from the fonts installed on the system. If Lato is not found, an installed font is used.
- The name of the font must be the one that Typst uses. List the names with `quarto typst fonts --font-path fonts`.

---

2027 • Roy Francis
