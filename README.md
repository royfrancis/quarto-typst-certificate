# quarto-typst-certificate

A quarto extension that uses typst to create a PDF certificate

<img src="preview.webp" width="400px">

## Installation

:warning: Requires quarto 1.4.

```
# to install extension and sample template
quarto use template royfrancis/quarto-typst-certificate

# to install only the extension
# quarto add royfrancis/quarto-typst-certificate
```

## Render

```
quarto render index.qmd
```

To modify parameters;

```
quarto render index.qmd --metadata participant:"Sanna Jonsson"
```

The content is set in the metadata of `index.qmd`.

| Field | Content |
|---|---|
| `intro` | Text above the participant name |
| `participant` | Name of the participant |
| `statement` | Text above the workshop name |
| `workshop` | Name of the workshop |
| `dates`, `location`, `length` | Workshop details |
| `topics` | List of topics, shown in two columns |
| `signers` | List of up to three signers, each with `name`, `text` and an optional `image` |
| `sign-height` | Height of the signature images, for example `14mm` |
| `font` | Font family, for example `"Nunito"` (default `Lato`) |
| `fontsize` | Base font size, for example `11pt`. Headings scale with it |
| `logo-height` | Height of the logo, for example `10mm`. Wide logos are scaled down to fit |
| `footer-text` | Text after the version and date at the bottom of the page |
| `gap` | Space between the title and the text below, for example `96pt` |

- Fields that are left out are not shown. Any text below the metadata is placed between the topics and the signatures.
- Quote the version (`version: "2.0"`), otherwise trailing zeros are dropped.
- Fonts are read from the `fonts` folder. If the folder is moved, update `font-paths`.
- To use another font, place the font files in the `fonts` folder and set `font`.
    - The name must be the one that Typst uses. It can differ from the name on Google Fonts, for example `Roboto` for Roboto Condensed. List the names with `quarto typst fonts --font-path fonts`.
    - If two fonts in the folder share a name, keep only one of them in the folder.
    - Only the selected font is used. Letters that it does not have are left blank, and all text is blank if the font is not found. Math uses a math font.
    - The design uses the weights regular, semibold and bold.

---

2026 • Roy Francis
