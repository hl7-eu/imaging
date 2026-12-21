{{R4}}Instance: seasonal-imaging-report
{{R4}}InstanceOf: Composition
{{R4}}Title: "Composition: Season's Greetings - Connected in Care."
{{R4}}Description: "Fictional seasonal demonstration using the section organization of an imaging report. It is not a clinical or profile-conformance example."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-imaging-report"
{{R4}}* identifier.system = "https://example.org/fhir/seasonal-imaging-report"
{{R4}}* identifier.value = "seasonal-imaging-report-2026"
{{R4}}* status = #final
{{R4}}* type = $loinc#18748-4 "Diagnostic imaging study"
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* date = "2026-12-18"
{{R4}}* author = Reference(SeasonalAuthor)
{{R4}}* title = "Season's Greetings: Connected in Care"
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p><img style=\"display:block; float:none; width:100%; height:140px; object-fit:cover; object-position:center; margin:0 0 1em 0\" src=\"Binary-Native-seasonal-greetings-banner.png\" alt=\"Seasonal report banner: Season's Greetings - Connected in Care. HL7 Europe, IHE Europe, and Euridice logos appear as part of the supplied artwork; no endorsement is implied.\"/></p><p><strong>Synthetic seasonal demonstration — not for clinical use.</strong></p><p>Subject: EU SDO Community Member (fictional).</p><p>Author: Bas van den Heuvel.</p><p>Report date: 18 December 2026.</p><p>This is a non-clinical demonstration, not an HL7 Europe Imaging Report profile-conformance example. The ImagingStudy carries synthetic study, series, and instance identifiers; the illustrations are not DICOM data and no clinical acquisition took place. Logos in the supplied banner do not imply endorsement.</p><p>With warm seasonal wishes for the people and partnerships that keep European imaging interoperability moving forward.</p></div>"
{{R4}}* contained[+] = SeasonalGreetingsBannerBinary
{{R4}}* contained[+] = SeasonalChestImageBinary
{{R4}}* contained[+] = SeasonalConnectivityMapBinary

{{R4}}* section[+].title = "Imaging Study"
{{R4}}* section[=].code = $loinc#18726-0 "Radiology studies (set)"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The synthetic ImagingStudy includes a generated Study Instance UID, one series, and two placeholder instance records. Its series thumbnail extensions reference reduced-resolution Binary previews contained in the ImagingStudy. These identifiers and images describe the example only; the artwork is not DICOM data and no clinical acquisition took place. For a quick preview, the seasonal chest illustration and conceptual connectivity map are shown below; full-size artwork is in Study details.</p><table style=\"width:100%; clear:both\"><tbody><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-chest-image.png\" alt=\"Thumbnail: synthetic chest illustration with a conceptual connectivity overlay; not a diagnostic radiograph.\"/></p><p>Synthetic chest illustration thumbnail.</p></td></tr><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-connectivity-map.png\" alt=\"Thumbnail: conceptual map of Europe at night with network connections; not an authoritative political map.\"/></p><p>Conceptual connectivity map thumbnail.</p></td></tr></tbody></table></div>"
{{R4}}* section[=].entry[+] = Reference(SeasonalImagingStudy)

{{R4}}* section[+].title = "Order"
{{R4}}* section[=].code = $loinc#55115-0 "Requested imaging studies information Document"
{{R4}}// narrative:generated:begin section[order] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Requested procedure: synthetic seasonal imaging interoperability demonstration.</p><p>Accession number: SEASONAL-2026-001.</p><p>Requester: Bas van den Heuvel.</p><p>Fictional reason: proud feeling in the chest.</p><p>Request date: 18 December 2026.</p><p>Project request: keep the interoperability work moving. In 2025, the team opened an R5 ballot, worked on an R4 counterpart, and developed use cases and examples—with plenty of collaboration along the way.</p><p>This fictional order is part of a festive project recap, not a clinical imaging order or request for patient care.</p></div>"
{{R4}}// narrative:generated:end section[order]
{{R4}}* section[=].entry[+] = Reference(SeasonalImagingServiceRequest)

{{R4}}* section[+].title = "History"
{{R4}}* section[=].code = $loinc#11329-0 "History general Narrative - Reported"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Clinical history: none. Project history, 2025: the group agreed to align the Imaging Report work with IHE while keeping European priorities in view. Snapshot 1 was published in September, and the R4/R5 work and XtEHR mapping kept the review list lively through year-end.</p><p>In short: a year of steady progress, thoughtful feedback, and enough open tabs to decorate a small Christmas tree.</p></div>"

{{R4}}* section[+].title = "Procedure"
{{R4}}* section[=].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The completed Procedure resource represents the fictional seasonal image-generation workflow, not a clinical acquisition. Project procedure: compare use cases, test examples, refine the R4/R5 mapping, and work through ballot and stakeholder feedback. The year also brought manifest discussions, including KOS-to-FHIR mapping and how to represent key images.</p><p>No person was scanned and no diagnostic acquisition took place. Suggested recovery: cocoa, collaboration, and one more careful review.</p></div>"
{{R4}}* section[=].entry[+] = Reference(SeasonalIllustrationProcedure)

{{R4}}* section[+].title = "Comparison"
{{R4}}* section[=].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Clinical comparison: none. Project comparison: useful perspectives also came from HL7 Europe Lab and EU Core work, alongside XtEHR mapping and IHE-RAD discussions on imaging manifests and MADO. The aim was to align shared approaches where it made sense and keep Europe's imaging needs in view—no prior patient scans required.</p><p>In short: compare notes, keep the good ideas, and leave the patient charts out of this project review.</p></div>"
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonHL7EuropeLab)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonEUCore)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonXtEHR)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonIHERAD)

{{R4}}* section[+].title = "Findings"
{{R4}}* section[=].code = $loinc#59776-5 "Findings"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">The heart illustration represents a shared commitment to caring for people and building trust across borders. A conceptual network spans European communities, while ongoing collaboration continues to turn healthcare interoperability from an aspiration into practical progress. The synthetic pictures shown in the Imaging Study section are artwork, not diagnostic evidence.</div>"
{{R4}}* section[=].entry[+] = Reference(SeasonalProjectFindingsObservation)

{{R4}}* section[+].title = "Impression"
{{R4}}* section[=].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">Season's Greetings: Connected in Care. A warm and hopeful message to a European community united by collaboration, shared knowledge and a commitment to better-connected healthcare. This is a metaphorical conclusion, not a clinical impression.</div>"
{{R4}}* section[=].entry[+] = Reference(SeasonalProjectImpressionObservation)

{{R4}}* section[+].title = "Recommendations"
{{R4}}* section[=].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">Keep communication open; strengthen cross-border collaboration; reduce unnecessary complexity; continue developing and implementing shared standards; and take time to rest and recharge during the holiday season.</div>"

{{R4}}* section[+].title = "Communication"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">Dear colleagues and friends, thank you for the collaboration, ideas and dedication you have brought throughout 2026. I wish you and your loved ones a peaceful holiday season, moments of rest and good health for the year ahead. May 2027 bring new connections and continued progress toward connected care across Europe. With warm seasonal wishes — Bas van den Heuvel</div>"

{{R4}}* section[+].title = "Study details"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The banner at the beginning of this report is also included as a contained Binary resource. Full-size versions of the study illustrations are shown here; both are contained Binary resources in this Composition and are nonclinical seasonal artwork.</p><table style=\"width:100%; clear:both\"><tbody><tr><td><p><img style=\"display:block; float:none; max-width:100%; margin:0 auto 0.5em\" src=\"Binary-Native-seasonal-chest-image.png\" alt=\"Full-size synthetic chest illustration with a conceptual connectivity overlay; not a diagnostic radiograph.\"/></p><p>Full-size synthetic chest illustration (contained Binary seasonal-chest-image).</p></td></tr><tr><td><p><img style=\"display:block; float:none; max-width:100%; margin:0 auto 0.5em\" src=\"Binary-Native-seasonal-connectivity-map.png\" alt=\"Full-size conceptual map of Europe at night with network connections; not an authoritative political map.\"/></p><p>Full-size conceptual connectivity map (contained Binary seasonal-connectivity-map).</p></td></tr></tbody></table><p>These images are artwork, not diagnostic evidence, DICOM data, or images produced by an imaging device.</p></div>"
{{R4}}* section[=].entry[+].reference = "#seasonal-chest-image"
{{R4}}* section[=].entry[+].reference = "#seasonal-connectivity-map"
{{R4}}* section[=].entry[+].reference = "#seasonal-greetings-banner"
