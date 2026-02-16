// Which learning objectives are you planning to include from the two elective units you have chosen to replace for your 24cp ESIPS unit? You should achieve a minimum of 75% of the learning outcomes from the UoS outline from each of the 2 units you have chosen in conjunction with your academic supervisor

The two elective units that I have chosen to replace are AMME4710: Computer Vision and Image Processing and COMP5318: Machine Learning and Data Mining. The following section will outline the learning outcomes from the unit of study outline, and how I will achieve them through this project. This will allow me to achieve at least 75% of the outcomes from each unit. Further descriptions of the learning outcomes can be found in the appendix.

== AMME4710: Computer Vision and Image Processing
#figure(
  align(center)[
    #table(
      columns: (1fr, 0.5fr, 1.5fr),
      inset: 10pt,
      align: horizon,
      fill: (x, y) => if y == 0 { gray.lighten(80%) },
      stroke: 0.5pt + gray,
      
      // Header Row
      [*Learning Outcome*], [*Ability to Achieve*], [*Plan to Achieve*],

      [_LO1_: Presentation of Final Design],
      [High],
      [Produce a comprehensive final thesis report and a technical demonstration of the SAR-GS reconstruction pipeline],

      [_LO2_: Teamwork & Project Management],
      [High],
      [Working in the Accenture EventsOps team will allow me to achieve this, working in an agile software environment],

      [_LO3_: Algorithm Design & Evaluation],
      [High],
      [The thesis completion will see a construction of a highly technical algorithm that will be evaluated against recent benchmarks],

      [_LO4_: Fundamental Principles],
      [Medium to High],
      [Understanding the technicalities of SAR imagery will create a detailed understanding of imaging principals, however not completely relevant to the project],

      [_LO5_: Basic Image Processing],
      [High],
      [Utilize filtering and edge detection for SAR speckle reduction and feature matching during the initial point-cloud generation phase.],

      [_LO6_: Advanced Computer Vision],
      [High],
      [Implement 3D Gaussian Splatting and integrate machine learning algorithms for object classification within the reconstructed disaster zones.],

      [_LO7_: Real-world Applications],
      [High],
      [Directly apply the solution to disaster recovery scenarios, focusing on rapid infrastructure assessment via remote sensing.],

      [_LO8_: Algorithm Selection],
      [High],
      [Justify the shift from traditional NeRF to Gaussian Splatting based on the real-time rendering requirements of disaster response teams.],
    )
  ],
  caption: [How each outcome in AMME4710 will be achieved in the project],
) <learning-outcomes>

== COMP5318: Machine Learning and Data Mining
#figure(
  align(center)[
    #table(
      columns: (1fr, 0.5fr, 1.5fr),
      inset: 10pt,
      align: horizon,
      fill: (x, y) => if y == 0 { gray.lighten(80%) },
      stroke: 0.5pt + gray,
      
      // Header Row
      [*Learning Outcome*], [*Ability to Achieve*], [*Plan to Achieve*],

      [_LO1_: Principles & Applicability of ML],
      [High],
      [Justify the selection of specific ML architectures for classifying SAR data and optimizing Gaussian Splatting parameters for disaster recovery scenarios.],

      [_LO2_: Design, Implementation & Evaluation],
      [High],
      [Develop a pipeline to process SAR imagery into 3DGS models, evaluating the model's accuracy against existing benchmarks like PSNR and SSIM.],

      [_LO3_: Software & Libraries],
      [High],
      [Gain extensive practical experience using Python-based ML libraries (PyTorch/TensorFlow) and specialized Gaussian Splatting frameworks.],

      [_LO4_: Presentation & Interpretation],
      [High],
      [Communicate complex technical findings through the final thesis document and oral presentations to both academic and industry (Accenture) stakeholders.],
    )
  ],
  caption: [How each machine learning learning outcome will be achieved in the project],
) <ml-learning-outcomes>

