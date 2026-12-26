# Changelog

## 0.0.3

- 2026-12-26
- `teacher` and `sign-image` are replaced by `signers`, a list of up to three signers with `name`, `text` and an optional `image`
- Removed the lua filter for `.article` divs
- Metadata fields for the certificate content: `intro`, `statement`, `workshop`, `dates`, `location`, `length` and `topics`
- `fontsize` to set the base font size (default `11pt`)
- `logo-height` to set the logo height (default `10mm`)
- `gap` to set the space between the title and the text below (default `96pt`)
- Strip with date, location and duration, with columns that fit their content and thin divider lines
- PDF title metadata
- Replaced `background.png` with `arch.jpg` and `straight.jpg`
- Text sizes follow a 1.250 type scale: title (h1), participant (h2), workshop (h3), second header line and workshop details (h5), uppercase labels one step below base, footer two steps below base and base size for all other text
- Signature columns fill the page width for one, two or three signers
- Footer is placed from the bottom of the page
- Updated logo
- Printed date in `index.qmd` is the time of rendering instead of the last modified date
- Wide logos are scaled to fit instead of being cropped
- Logo image and version are optional
