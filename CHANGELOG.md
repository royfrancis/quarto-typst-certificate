---
title: Versions
---

## 0.0.4

- 2026-12-29
- Requires Quarto 1.7 or later
- Content
    - `dates` is renamed to `date-range`. The old name still works
    - Words that start with `@` can be used in the metadata
    - `lang` to set the language of the text. Labels are in Swedish for `sv`
    - Text such as `10. June` is no longer changed to a list
    - The `text` of a signer can be a list of lines
- Text and fonts
    - `fontsize` is renamed to `font-size`. The old name still works
    - `font` can be a list of fonts
    - An installed font is used if Lato is not found, and for letters that are not in the font
    - Fonts are read from the `fonts` folder without setting `font-paths`
    - Only the regular, semibold and bold weights of Lato are included
    - Sizes without a supported unit stop the rendering with a message
- Design
    - `text-color` and `accent-color` to set the colors
    - `footer-text` is shown before the version and date
    - Callouts no longer have extra space below the title
- Images
    - Images can be written as a path, or as `path` with alternative text in `alt`. This includes the images of `signers`
    - `none` removes an image
- Other
    - Warnings for unknown keys in `signers`, misspelled settings, footnotes in the footer, and the ignored options `margin` and `mainfont`
    - A brand file does not change the font, the logo, or the colors of the page, text, headings and links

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
