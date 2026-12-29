#show: nbis-certificate.with(
  $if(title)$
    title: [$title$],
  $endif$

  $if(document-title)$
    document-title: [$document-title$],
  $endif$

  $if(gap)$
    gap: $gap$,
  $endif$

  $if(intro)$
    intro: [$intro$],
  $endif$

  $if(participant)$
    participant: [$participant$],
  $endif$

  $if(statement)$
    statement: [$statement$],
  $endif$

  $if(workshop)$
    workshop: [$workshop$],
  $endif$

  $if(date-range)$
    date-range: [$date-range$],
  $elseif(dates)$
    date-range: [$dates$],
  $endif$

  $if(location)$
    location: [$location$],
  $endif$

  $if(length)$
    length: [$length$],
  $endif$

  $if(topics)$
    topics: (
      $for(topics)$
        [$it$],
      $endfor$
    ),
  $endif$

  $if(signers)$
    signers: (
      $for(signers)$
        (
          image: $if(it.image)$ $it.image$ $else$none$endif$,
          name: $if(it.name)$[$it.name$]$else$none$endif$,
          text: $if(it.text)$[$it.text$]$else$none$endif$
        ),
      $endfor$
    ),
  $endif$

  $if(sign-height)$
    sign-height: $sign-height$,
  $endif$

  $if(lang)$
    lang: "$lang$",
  $endif$

  $if(region)$
    region: "$region$",
  $endif$

  $if(font)$
    font: $font$,
  $endif$

  $if(font-size)$
    font-size: $font-size$,
  $elseif(fontsize)$
    font-size: $fontsize$,
  $endif$

  $if(logo-height)$
    logo-height: $logo-height$,
  $endif$

  $if(text-color)$
    text-color: $text-color$,
  $endif$

  $if(accent-color)$
    accent-color: $accent-color$,
  $endif$

  $if(bg-image)$
    bg-image: $bg-image$,
  $endif$

  $if(logo-image)$
    logo-image: $logo-image$,
  $endif$

  $if(footnotes)$
    footnotes: [$footnotes$],
  $endif$

  $if(version)$
    version: [$version$],
  $endif$

  $if(footer-text)$
    footer-text: [$footer-text$],
  $endif$

  $if(date)$
    date: [$date$],
  $endif$
)
