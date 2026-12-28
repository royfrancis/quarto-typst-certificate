# Changelog

## 0.0.3

- 2026-12-28
- Content
    - Metadata fields for the certificate content: `intro`, `statement`, `workshop`, `dates`, `location`, `length` and `topics`
    - `teacher` and `sign-image` are replaced by `signers`, a list of up to three signers with `name`, `text` and an optional `image`
    - Signature columns fill the page width for one, two or three signers
    - Strip with date, location and duration, with columns that fit their content and a thick green line before each
- Typography
    - `font` to set the font family (default `Lato`). Only this font is used, without fallback to other fonts
    - `fontsize` to set the base font size (default `11pt`)
    - `gap` to set the space between the title and the text below (default `96pt`)
    - Text sizes follow a 1.250 type scale
        - Title (h1), participant (h2), workshop (h3) and workshop details (h5)
        - Uppercase labels one step below base
        - Footer two steps below base
        - Base size for all other text
- Header and footer
    - Updated logo, placed at the top left
    - `logo-height` to set the logo height (default `10mm`)
    - Wide logos are scaled to fit instead of being cropped
    - Logo image and version are optional
    - Removed `headnotes-1` and `headnotes-2`
    - `footer-text` to add text after the version and date in the footer
    - Footer is placed from the bottom of the page
- Assets
    - Replaced `background.png` with the halftone images in `assets/background`
    - Removed the lua filter for `.article` divs
- Other
    - PDF title metadata
    - Printed date in `index.qmd` is the time of rendering instead of the last modified date
    - Added a documentation website. The sample certificate is now `template.qmd` instead of `index.qmd`
