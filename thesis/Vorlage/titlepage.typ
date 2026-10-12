#import "locale.typ": *

#let aligned-label-grid(cells, language, university-short) = context {
  let labels = (
    text(weight: "semibold")[Name:],
    text(weight: "semibold")[Kurs:],
    text(weight: "semibold")[Matrikelnummer:],
    text(weight: "semibold")[Unternehmen:],
    text(weight: "semibold", TITLEPAGE_TIME.at(language) + [:]),
    text(weight: "semibold", TITLEPAGE_COMPANY_SUPERVISOR.at(language) + [:]),
    text(weight: "semibold", TITLEPAGE_SUPERVISOR.at(language) + university-short + [:]),
    text(weight: "semibold", TITLEPAGE_SIGNATURE.at(language) + [:]),
  )

  let label-width = 0pt
  for label in labels {
    let measured-width = measure(label).width
    if measured-width > label-width {
      label-width = measured-width
    }
  }

  block(width: 100%)[
    #grid(
      columns: (label-width, 1fr),
      row-gutter: 11pt,
      column-gutter: 2.5em,
      ..cells,
    )
  ]
}

#let titlepage(
  authors,
  date,
  heading-font,
  language,
  left-logo-height,
  logo-left,
  logo-right,
  many-authors,
  right-logo-height,
  supervisor,
  title,
  type-of-degree,
  type-of-thesis,
  university,
  university-location,
  at-university,
  date-format,
  show-confidentiality-statement,
  confidentiality-marker,
  university-short,
  project-timeframe,
) = {
  if (many-authors) {
    v(-1.5em)
  } else {
    v(-1em)
  }

  // logos (optional)
  stack(dir: ltr,
    spacing: 1fr,
   // Logo at top left if given
    align(horizon,
      if logo-left != none {
        set image(height: left-logo-height)
        logo-left
      }
    ),
    // Logo at top right if given
    align(horizon,
      if logo-right != none {
        set image(height: right-logo-height)
        logo-right
      }
    )
  )

  if (many-authors) {
    v(1fr)
  } else {
    v(1.5fr)
  }

  // title
  align(center, text(weight: "semibold", font: heading-font, 18pt, title))

  if (many-authors) {
    v(0.5em)
  } else {
    v(1.5em)
  }

  // confidentiality marker (optional)
  if (confidentiality-marker.display) {
    let size = 7em
    let display = false
    let title-spacing = 2em
    let x-offset = 0pt

    let y-offset = if (many-authors) {
      7pt
    } else {
      0pt
    }

    if (type-of-degree == none and type-of-thesis == none) {
      title-spacing = 0em
    }

    if ("display" in confidentiality-marker) {
      display = confidentiality-marker.display
    }
    if ("offset-x" in confidentiality-marker) {
      x-offset = confidentiality-marker.offset-x
    }
    if ("offset-y" in confidentiality-marker) {
      y-offset = confidentiality-marker.offset-y
    }
    if ("size" in confidentiality-marker) {
      size = confidentiality-marker.size
    }
    if ("title-spacing" in confidentiality-marker) {
      confidentiality-marker.title-spacing
    }

    v(title-spacing)

    let color = if (show-confidentiality-statement) {
      red
    } else {
      green.darken(5%)
    }

    place(
      right,
      dx: 35pt + x-offset,
      dy: -70pt + y-offset,
      circle(radius: size / 2, fill: color),
    )
  }

  // type of thesis (optional)
  if (type-of-thesis != none and type-of-thesis.len() > 0) {
    align(center, text(weight: "semibold", 1.25em, type-of-thesis))
    v(0.5em)
  }

  // type of degree (optional)
  if (type-of-degree != none and type-of-degree.len() > 0) {
    align(center, text(1em, TITLEPAGE_SECTION_A.at(language)))
    v(-0.25em)
    align(center, text(weight: "semibold", 1.25em, type-of-degree))
  }

  v(1.5em)

  // course of studies
  align(
    center,
    text(
      1.2em,
      TITLEPAGE_SECTION_B.at(language) + authors.map(author => author.course-of-studies).dedup().join(" | "),
    ),
  )

  if (many-authors) {
    v(0.75em)
  } else {
    v(1em)
  }

  // university
  align(
    center,
    text(
      1.2em,
      TITLEPAGE_SECTION_C.at(language) + university + [ ] + university-location,
    ),
  )

  if (many-authors) {
    v(0.8em)
  } else {
    v(3em)
  }

  align(center, text(1em, BY.at(language)))

  if (many-authors) {
    v(0.8em)
  } else {
    v(2em)
  }

  // date
  align(
    center,
    text(
      if (type(date) == datetime) {
        date.display(date-format)
      } else {
        date.at(0).display(date-format) + [ -- ] + date.at(1).display(date-format)
      },
    ),
  )

  v(4em)

  // Keep each author's details together so they are easy to associate.
  let author-cells = ()
  for (index, author) in authors.enumerate() {
    if index > 0 {
      author-cells.push([])
      author-cells.push([])
    }

    let company-address = ""
    if (
      "name" in author.company and
      author.company.name != none and
      author.company.name != ""
    ) {
      company-address += author.company.name
    } else {
      panic("Author '" + author.name + "' is missing a company name. Add the 'name' attribute to the company object.")
    }
    if (
      "post-code" in author.company and
      author.company.post-code != none and
      author.company.post-code != ""
    ) {
      company-address += ", " + author.company.post-code
    }
    if (
      "city" in author.company and
      author.company.city != none and
      author.company.city != ""
    ) {
      company-address += ", " + author.company.city
    } else {
      panic("Author '" + author.name + "' is missing the city of the company. Add the 'city' attribute to the company object.")
    }
    if (
      "country" in author.company and
      author.company.country != none and
      author.company.country != ""
    ) {
      company-address += ", " + author.company.country
    }

    author-cells.push(text(weight: "semibold")[Name:])
    author-cells.push(author.name)
    author-cells.push(text(weight: "semibold")[Kurs:])
    author-cells.push(author.course)
    author-cells.push(text(weight: "semibold")[Matrikelnummer:])
    author-cells.push(author.student-id)
    if (not at-university) {
      author-cells.push(text(weight: "semibold")[Unternehmen:])
      author-cells.push(text(company-address))
    }
  }

  aligned-label-grid(author-cells, language, university-short)

  if (many-authors) {
    v(0.8em)
  } else {
    v(2em)
  }

  v(1em)

  // author information
  // Build the list of label/value cells dynamically so that rows for
  // optional information (e.g. only a university supervisor) don't leave
  // behind an empty row that still consumes `row-gutter` space.
  let author-info-cells = ()

  // project time frame
  if (project-timeframe != none) {
    author-info-cells.push(text(weight: "semibold", TITLEPAGE_TIME.at(language)) + [:])
    author-info-cells.push(text(project-timeframe))
  }

  // company supervisor
  if ("company" in supervisor) {
    author-info-cells.push(text(weight: "semibold", TITLEPAGE_COMPANY_SUPERVISOR.at(language)))
    author-info-cells.push(if (type(supervisor.company) == str) {
      text(supervisor.company)
    })
  }

  // university supervisor
  if ("university" in supervisor) {
    author-info-cells.push(text(
      weight: "semibold",
      TITLEPAGE_SUPERVISOR.at(language) +
      university-short +
      [:]
    ))
    author-info-cells.push(if (type(supervisor.university) == str) {
      text(supervisor.university)
    })
  }

  // signature
  author-info-cells.push(v(11pt) + text(
    weight: "semibold",
    TITLEPAGE_SIGNATURE.at(language) + [:]
  ))
  author-info-cells.push(v(11pt) + align(bottom)[#line(length: 8em)])

  aligned-label-grid(author-info-cells, language, university-short)
}