#show: nbis-certificate.with(
  $if(title)$
    title: [$title$],
  $endif$

  $if(headnotes-1)$
    headnotes-1: [$headnotes-1$],
  $endif$

  $if(headnotes-2)$
    headnotes-2: [$headnotes-2$],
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

  $if(dates)$
    dates: [$dates$],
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
          image: $if(it.image)$"$it.image$".replace("\\", "")$else$none$endif$,
          name: [$it.name$],
          text: [$it.text$]
        ),
      $endfor$
    ),
  $endif$

  $if(sign-height)$
    sign-height: $sign-height$,
  $endif$

  $if(fontsize)$
    fontsize: $fontsize$,
  $endif$

  $if(logo-height)$
    logo-height: $logo-height$,
  $endif$

  $if(bg-image)$
    bg-image: (
      path: "$bg-image.path$".replace("\\", "")
    ),
  $endif$

  $if(logo-image)$
    logo-image: (
      path: "$logo-image.path$".replace("\\", "")
    ),
  $endif$

  $if(footnotes)$
    footnotes: [$footnotes$],
  $endif$

  $if(version)$
    version: [$version$],
  $endif$

  $if(date)$
    date: [$date$],
  $endif$
)
