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
| `fontsize` | Base font size, for example `11pt`. Headings scale with it |
| `logo-height` | Height of the logo, for example `10mm`. Wide logos are scaled down to fit |
| `gap` | Space between the title and the text below, for example `96pt` |

- Fields that are left out are not shown. Any text below the metadata is placed between the topics and the signatures.
- Quote the version (`version: "2.0"`), otherwise trailing zeros are dropped.
- The certificate uses the Lato font from the `fonts` folder. If the folder is moved, update `font-paths`.

---

2026 • Roy Francis
