#import "template/template.typ": project

#let sections = (
    "introduction",
    "case-studies",
    "project-plan"
)

#show: project.with(
    student_id: "520461831",
    project_name: "Thesis Proposal",
    student_name: "James Hocking",
    document_type: "Thesis Proposal",
    document_name: "Physics Informed Machine Learning Models for Marine Heat Wave Forecasting",
    school: "School of Aerospace, Mechanical and Mechatronic Engineering\n The University of Sydney",
    extra_desc: "Academic Supervisor - Dr Chang Xu | Industry Supervisor - Luke Higgins (Accenture)",
    sections: sections
)