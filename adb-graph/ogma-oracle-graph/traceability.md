# Source Traceability

## Introduction

Internal record of the sources used to build this workshop. Not part of the learner-facing content.

### Objectives

- Record the origin of each text, dataset, script, and image in the workshop.
- Record the classification of each source and the attribution it requires.
- Record approvals for third-party material.

Estimated Time: 5 minutes to review

## Sources

| Source | Classification | Used for | Learner-facing attribution |
| --- | --- | --- | --- |
| `adb-graph/f1-ontology-vector-rag` workshop in this repository | Oracle-owned | Blueprint for folder layout, `index.html` loader, manifest, and lab style | Not required |
| LiveLabs workshop author and validator skills | Oracle-owned | Lab section contract, markdown rules, validation | Not required |
| DOAG 2026 presentation "From Security Events to Attack Paths: Graph-powered Cyber Threat Hunting" (Hans Viehmann, Oracle; Léo Nicolle, Linkurious), slides 3 to 5 | Oracle copyright, co-presented with Linkurious | Use case text in About the Cyber Threat, haystack image | Not required for Oracle-owned parts; confirm with Linkurious for any Linkurious-authored parts |
| `ogma-oracle-livelabs` repository, `scripts/` (Karin Patenge) | Oracle-owned | `CREATE PROPERTY GRAPH` statements in Lab 1, table definitions, data subset rules | Not required |
| LANL dataset diagrams in `LiveLabs workshop/media/Claude` (created with Claude) | Oracle-owned, AI-assisted | Four diagrams in Lab 0: Exploring the Dataset, with headers and footers moved into markdown | Not required |
| [LANL Comprehensive, Multi-Source Cyber-Security Events](https://csr.lanl.gov/data/cyber1/) | External, public domain (LANL waived all copyright) | Dataset, dataset description, and statistics | Cite A. D. Kent, LANL 2015, doi:10.17021/1179829 |
| Microsoft, MITRE ATT&CK, and MITRE CAR documentation on NTLM and pass-the-hash | External, public web pages | Why NTLM Matters in Lab 0: Exploring the Dataset, paraphrased | Linked in Learn More |
| Internal proposal of a colleague (December 2026): baseline of each user (first and last activity, number of computers, direct and indirect) and deviations from it | Oracle-owned, internal | Concept of Lab 3: Profile User Behavior. Communities are left out for now. | Not required |

## Third-Party Material

* **LANL dataset** - LANL waived all copyright and related rights. LANL asks users to cite the dataset.
* **Linkurious** - Léo Nicolle (Linkurious) is listed as contributor. Before adapting Linkurious code, screenshots of the Ogma UI, or Linkurious-authored slides, record the approval here and add `Built with permission from the author(s).` to the learner-facing acknowledgements.

## Embedded Assets

| Asset | Lab | Origin |
| --- | --- | --- |
| `about-cyber-threat/images/network-haystack.png` | About the Cyber Threat | DOAG 2026 presentation, slide 3 |
| `explore-dataset/images/lanl-log-sources.svg` | Lab 0 | Diagram 1 of `media/Claude`, header and footer removed |
| `explore-dataset/images/lanl-five-files.svg` | Lab 0 | Diagram 2 of `media/Claude`, header and footer removed |
| `explore-dataset/images/lanl-regular-data-flow.svg` | Lab 0 | Diagram 3 of `media/Claude`, header removed |
| `explore-dataset/images/lanl-red-team-data-flows.svg` | Lab 0 | Diagram 4 of `media/Claude`, header and footer removed |
| `create-property-graphs/files/create-graphs.sql` | Lab 1 | Based on `ogma-oracle-livelabs/scripts/11-create_graphs.sql`. Since 2026-12-22, `LANL_CYBER_GRAPH` follows a colleague's proposal: without the edge tables `auth_src_authenticated` and `proc_connected`. |
| `profile-user-behavior/files/profile-user-behavior.sql` | Lab 3 | Written for this workshop; same SQL blocks as the lab |
| `profile-user-behavior/images/direct-indirect-computers.svg` | Lab 3 | Created with Claude for this workshop |

The four SVG diagrams carry a C2PA content credential from Anthropic. Removing the headers and footers changed the files after signing.

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
