# quarto-typst-certificate

A quarto extension that uses typst to create a PDF certificate

<img src="preview.jpg" width="400px">

## Installation

:warning: Requires quarto 1.4.

```
quarto use template royfrancis/quarto-typst-certificate
```

## Render

```
quarto render index.qmd
```

To modify parameters;

```
quarto render index.qmd --metadata participant:"Sanna Jonsson"
```

- Quote the version (`version: "2.0"`), otherwise trailing zeros are dropped.
- The certificate uses the Lato font from the `fonts` folder. If the folder is moved, update `font-paths`.

---

2026 • Roy Francis
