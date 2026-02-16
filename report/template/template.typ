#import "abbreviations.typ": abbr

#let title_page(document_name:"", document_type:"", student_name:"", student_id:"", extra_desc:"", school:"") = {
  set page(margin: (x: 2cm, y: 2cm))

  align(center)[
    #v(1fr)

    #image("../images/usyd.png", width: 30%)
    
    #v(1cm)

    #text(size: 1.2em, weight: "bold")[
      #smallcaps(school)
    ]
    
    #v(1.5cm)

    // Title Section
    #line(length: 100%, stroke: 0.5mm)
    #v(0.4cm)
    #text(size: 2em, weight: "bold")[
      #document_name
    ]
    #v(0.4cm)
    #line(length: 100%, stroke: 0.5mm)

    // Document Type
    #text(size: 2.0em)[
      #smallcaps(document_type)
    ]

    // Author
    #text(size: 1.5em)[
      #student_name - #student_id
    ]

    #text(size: 1em)[
      #extra_desc
    ]  

    #v(6fr)

    // Date
    #text(size: 1.6em)[
      #datetime.today().display()
    ]

    #v(1fr)
  ]

  // Start a new page after the title page
  pagebreak()
}

#let project(project_name:"", student_name: "", student_id:"", document_type:"", document_name: "", school:"", extra_desc:"",sections: (), body) = {
  set page(
    margin: (top: 3cm, bottom: 2cm),
    header: context {
      // Only show header if we are past page 1
      if counter(page).get().first() > 1 [
        #set text(9pt, style: "italic", fill: gray.darken(50%))
        #grid(
          columns: (1fr, 1fr),
          align(left)[#project_name],
          align(right)[#student_name - #student_id],
        )
        #v(-0.5em)
        #line(length: 100%, stroke: 0.5pt + gray)
      ]
    },
    footer: context {
      // Only show footer if we are past page 1
      if counter(page).get().first() >= 1 [
        #align(center)[
          #counter(page).display("1")
        ]
      ]
    },
  )
  set heading(numbering: "1.1")
  show figure.where(kind: table): set figure.caption(position: top)

  title_page(
    document_name: document_name,
    document_type: document_type,
    student_name: student_name,
    student_id: student_id,
    school: school,
    extra_desc: extra_desc,
  )

  // default contents
  outline()
  pagebreak()

  // figures
  outline(
    title: [List of Figures],
    target: figure.where(kind: image),
  )
  pagebreak()

  // tables
  outline(
    title: [List of Tables],
    target: figure.where(kind: table),
  )
  pagebreak()

  // abbreviations
  {set text(size: 14pt, weight: "bold")
  [List of Abbreviations]
  }
  table(
    columns: (80pt, 1fr),
    stroke: none,     
    ..for (key, value) in abbr.pairs().sorted() {
      (strong(key), value)
    }
  )
  pagebreak()

  // show sections
  for section_file in sections {
    let section_title = section_file.split(".").at(0).replace("-", " ").split(" ").map(word => upper(word.at(0)) + word.slice(1)).join(" ")
    heading(level: 1, section_title)
    include "../sections/" + section_file + ".typ"
    pagebreak()
  }

  heading(level: 1, numbering: "1.1")[Bibliography]
  bibliography("references.bib", title: none)
  pagebreak()

  heading(level: 1, "Appendix")
  include "appendix.typ" 
}