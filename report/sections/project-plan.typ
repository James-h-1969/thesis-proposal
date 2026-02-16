#import "@preview/timeliney:0.4.0"
#import "../template/abbreviations.typ": abbr

== Deliverables
#figure(
  align(center)[
    #table(
      columns: (1.5fr, 1fr, 1.5fr),
      inset: 10pt,
      align: horizon,
      fill: (x, y) => if y == 0 { gray.lighten(80%) },
      stroke: 0.5pt + gray,
      
      // Header Row
      [*Name of Deliverable*], [*Due Date*], [*Description*],

      // Table Content
      [Thesis Proposal], 
      [17 Feb 2026], 
      [Initial document outlining the project motivation/objectives and the plan for the rest of the thesis],
      
      [Progress Report], 
      [14 Apr 2026], 
      [Report that reviews the critical literature that directly correlates to the thesis],
      
      [Draft Report], 
      [23 Jun 2026], 
      [Draft of the final report, with the goal of getting as much feedback as possible],
      
      [Final Report], 
      [21 Jul 2026], 
      [Document outlining all relevant findings of the thesis, from research as well as own experimentation],
      
      [Presentation], 
      [TBD], 
      [Presentation of findings in final report],
    )
  ],
  caption: [Summary of Thesis Deliverables and Key Milestones for 2026],
) <deliverables>
== Methodology
The methodology for this thesis will be the following:
1. Firstly, Literature review will be completed in order to gain a holistic understanding of the subject matter as well as the state of the art in the field. This research will serve as the main underpinning of the project so this is of paramount importance. This will involved reading existing papers, notably about both s well as . Finding model benchmarks in this stage is also of value so the later investigations have valid metrics to base off.
2. After investigating this, research into finding high quality data will be very important. This step is critical, as failure to do so means that it is unlikely that a consistent model will be developed. This involves finding a wide range of angles, lighting, visibility, etc. so that the model is not overfit.  
3. The next stage of the process will be building the model, with the results from the model compared against the ground truth in order to prove its validity. It can then be compared in other metrics to see if improvement will be made. This step will involve detailed review of Step 1 in order to use the knowledge from the literature review to apply to the new model that will be developed.
4. The final step is to review all the findings within the research and model construction, and to write and deliver the thesis. Ensuring that the communication is clear and effective so the results can be reproduced easily. 


== Timeline
#figure(
  timeliney.timeline(
    show-grid: true,
    {
      import timeliney: *
      
      headerline(group(([*2026*], 26)))
      
      headerline(
        group(([*Jan*], 2)),
        group(([*Feb*], 4)), 
        group(([*Mar*], 4)),
        group(([*Apr*], 4)),
        group(([*May*], 5)),
        group(([*Jun*], 4)),
        group(([*Jul*], 3)), 
      )

      headerline(
        ..range(1, 27).map(w => group((str(w), 1)))
      )

      taskgroup(title: [*Literature Review*], {
        task("Read papers on SAR imagery", (0, 10), style: (stroke: 2pt + gray))
        task("Read papers on 3D \nGaussian Splatting", (0, 10), style: (stroke: 2pt + gray))
        task("Write Thesis Proposal", (3, 4.5), style: (stroke: 2pt + gray))
        task("Write Progress Report", (10, 12), style: (stroke: 2pt + gray))
      })

      taskgroup(title: [*Data Investigation*], {
        task("Find Open source Data", (12, 14), style: (stroke: 2pt + gray))
        task("Contact Academics for Data", (12, 14), style: (stroke: 2pt + gray))
        task("Contact Industry for Data", (12, 14), style: (stroke: 2pt + gray))
        task("Validate/Clean/Format Data", (14, 17), style: (stroke: 2pt + gray))
      })

      taskgroup(title: [*Model Development*], {
        task("Finalise SAR algorithm", (17, 19), style: (stroke: 2pt + gray))
        task("Finalise 3DGS algorithm", (17, 19), style: (stroke: 2pt + gray))
        task("Combine Algorithms", (19, 21), style: (stroke: 2pt + gray))
        task("Validate results", (20, 21), style: (stroke: 2pt + gray))
      })

      taskgroup(title: [*Presenting Results*], {
        task("Write Draft Report", (21, 22.2), style: (stroke: 2pt + gray))
        task("Apply feedback to model", (22.2, 24), style: (stroke: 2pt + gray))
        task("Write Final Report", (24, 26), style: (stroke: 2pt + gray))
      })

      milestone(
        at: 4.5,
        style: (stroke: (dash: "dashed")),
        align(center, [*Thesis Proposal*\ 17 Feb 2026])
      )

      milestone(
        at: 12,
        style: (stroke: (dash: "dashed")),
        align(center, [*Progress Report*\ 14 Apr 2026])
      )

      milestone(
        at: 22.2,
        style: (stroke: (dash: "dashed")),
        align(center, [*Draft Report*\ 23 Jun 2026])
      )

      milestone(
        at: 26,
        style: (stroke: (dash: "dashed")),
        align(center, [*Final Report*\ 21 Jul 2026])
      )
    }
  ),
  caption: [Gantt chart illustrating the project timeline, major milestones, and reporting deadlines for the 2026 academic year.],
) <timeline>

#pagebreak()
== Responsibility Matrix
#figure(
  align(center)[
    #table(
      columns: (1fr, 1.2fr, 1fr, 1fr), 
      inset: 10pt,
      align: horizon,
      stroke: 0.5pt + gray,
      fill: (x, y) => if y == 0 { gray.lighten(80%) },
      
      // Header Row
      [*Task*], [*Student*], [*Supervisor*], [*Industry Partner*],

      // Table Content
      [Literature Review], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: orange.lighten(80%))[C], 
      table.cell(fill: green.lighten(80%))[I],

      [Data Collection], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: orange.lighten(80%))[C], 
      table.cell(fill: green.lighten(80%))[I],

      [Data Cleaning], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: green.lighten(80%))[I], 
      table.cell(fill: green.lighten(80%))[I],

      [Model Creation], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: orange.lighten(80%))[C], 
      table.cell(fill: green.lighten(80%))[I],

      [Model Validation], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: orange.lighten(80%))[C], 
      table.cell(fill: green.lighten(80%))[I],

      [Documentation], 
      table.cell(fill: blue.lighten(80%))[A & R], 
      table.cell(fill: green.lighten(80%))[I], 
      table.cell(fill: green.lighten(80%))[I],
    )
  ],
  caption: [Responsibility Matrix identifying expectations for the Student, Academic Supervisor, and Industry Partner (Accenture). This follows the RACI matrix framework of #underline[R]esponsible (person doing the work), #underline[A]ccountable (owns the outcome), #underline[C] Consulted (input or advice is needed) and #underline[I]nformed (people up to date on the progress)]
) <raci-matrix>

== Risk Analysis
#figure(
  align(center)[
    #table(
      columns: (1fr, 1.5fr, 0.5fr, 1fr), // Set Description and Mitigation to 1fr for better wrapping
      inset: 10pt,
      align: horizon,
      stroke: 0.5pt + gray,
      // Logic for cell coloring
      fill: (x, y) => {
        if y == 0 { return gray.lighten(80%) } // Header color
        
        // Color the 'Risk' column (index 2) based on severity
        if x == 2 {
          let cell-content = [High] // This is a placeholder logic for the demo
          // In a real table, we check the row content manually or use 'if' blocks
        }
      },
      
      // Header Row
      [*Hazard*], [*Description*], [*Risk*], [*Mitigation*],

      // Table Content
      [Low Time Availability],
      [Due to conflict with tasks from Accenture, allocating the required time to complete the thesis to a high standard is a risk.], 
      table.cell(fill: red.lighten(80%))[*High*], 
      [Ensure strong communication with both Accenture and my Academic Advisor to ensure that my thesis takes priority.],

      [Technical Complexity],
      [Difficulty in fusing SAR and optical data for Geospatial AI targets.],
      table.cell(fill: orange.lighten(80%))[*Medium*],
      [Utilize existing pre-trained models and simplify the initial scope to ensure a working baseline.],

      [Data Scarcity],
      [Inability to find sufficient high-quality SAR datasets for training.],
      table.cell(fill: yellow.lighten(80%))[*Low*],
      [Augment existing datasets and use synthetic SAR data generators.]
    )
  ],
  caption: [Risk Matrix identifying potential issues and mitigation techniques.],
) <risks>


== Stakeholder Analysis
#figure(
  align(center)[
    #table(
      columns: (1fr, 1fr, 1fr, 1fr),
      inset: 10pt,
      align: horizon,
      fill: (x, y) => if y == 0 { gray.lighten(80%) },
      stroke: 0.5pt + gray,
      
      // Header Row
      [*Stakeholder*], [*Motivation*], [*Influence*], [*Engagement Strategy*],

      // Table Content
      [Student],
      [They are the one that needs to complete the research and construct the thesis to a high quality], 
      [High], 
      [Will always be engaged],

      [Academic Supervisor],
      [Desire to guide the student, as well as help explore a new topic of research], 
      [High], 
      [Have weekly meetings to discuss current progress and gain feedback],

      [Industry Partner],
      [Show interest in how the solution can be applied to the business], 
      [Medium], 
      [Have weekly meeting to discuss progress and ideas],

      [Desired user],
      [They are the one that needs to complete the research and construct the thesis to a high quality], 
      [Low], 
      [Will always be engaged.],
      
    )
  ],
  caption: [Matrix showing why each stakeholder is involved, how important this involvement is,  as well as how the student will engage with them],
) <stakeholders>


== Quality Assurance Plan 
A quality assurance plan ensures that the thesis is reproducible, robust and valid. Throughout the project, this plan will continually be referenced and reviewed to ensure the work is to a high standard.

This will be done through the following:
- Having regular meetings with the Academic and Industry supervisors. Their experience should ensure that the thesis is completed to a high standard, and that the above points are met. 
- Documentation and transparency will be a high priority at _all _times, meaning that any process that is done for the thesis - including writing code, documents read, etc. - will be available and can be used as validation. 
- Data will be continually validated and quality checked - as well as made fully available within the thesis for others to validate as well. 
- Results will be compared against current systems for validity, then compared against in other benchmarks such as speed, memory, etc.
- Keeping up to date with recent papers and discoveries, to ensure that the work is recent and not use outdated work as a basis.

== Budget
The current budget for the project is *\$0* as within the scope there should be no cost. 

Some potential reasons for there being costs associated with this thesis is training cost (potentially could pay for #abbr.GPU on the cloud) if training a large model is required, subscription cost (vender software), or data access cost.