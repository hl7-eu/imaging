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
{{R4}}// narrative:generated:begin text (composition-narrative-check v2)
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p><img style=\"display:block; float:none; width:100%; height:auto; margin:0 0 1em 0\" src=\"Binary-Native-seasonal-greetings-banner.png\" alt=\"A glowing heart and network connections over a wintry map of Europe.\"/></p><p><strong>Synthetic seasonal demonstration — not for clinical use.</strong></p><p>Subject: EU SDO Community Member (fictional).</p><p>Author: Bas van den Heuvel.</p><p>Report date: 18 December 2026.</p><p>This is a non-clinical demonstration, not an HL7 Europe Imaging Report profile-conformance example. The ImagingStudy carries synthetic study, series, and instance identifiers; the illustrations are not DICOM data and no clinical acquisition took place.</p><p>With warm seasonal wishes for the people and partnerships that keep European imaging interoperability moving forward.</p></div>"
{{R4}}// narrative:generated:end text
{{R4}}* contained[+] = SeasonalGreetingsBannerBinary
{{R4}}* contained[+] = SeasonalChestImageBinary
{{R4}}* contained[+] = SeasonalConnectivityMapBinary

{{R4}}* section[+].title = "Imaging Study"
{{R4}}* section[=].code = $loinc#18726-0 "Radiology studies (set)"
{{R4}}// narrative:generated:begin section[imagingstudy] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The synthetic <a href=\"ImagingStudy-seasonal-imaging-study.html\">ImagingStudy</a> includes a generated Study Instance UID, one series, and two placeholder instance records. Its series thumbnail extensions reference reduced-resolution Binary previews contained in the ImagingStudy. These identifiers and images describe the example only; the artwork is not DICOM data and no clinical acquisition took place. For a quick preview, the seasonal chest illustration and conceptual connectivity map are shown below; full-size artwork is in Study details.</p><table style=\"width:100%; clear:both\"><tbody><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-chest-image.png\" alt=\"Thumbnail: synthetic chest illustration with a conceptual connectivity overlay; not a diagnostic radiograph.\"/></p><p>Synthetic chest illustration thumbnail.</p></td></tr><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-connectivity-map.png\" alt=\"Thumbnail: conceptual map of Europe at night with network connections; not an authoritative political map.\"/></p><p>Conceptual connectivity map thumbnail.</p></td></tr></tbody></table></div>"
{{R4}}// narrative:generated:end section[imagingstudy]
{{R4}}* section[=].entry[+] = Reference(SeasonalImagingStudy)

{{R4}}* section[+].title = "Order"
{{R4}}* section[=].code = $loinc#55115-0 "Requested imaging studies information Document"
{{R4}}// narrative:generated:begin section[order] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Requested procedure: <a href=\"ServiceRequest-seasonal-imaging-service-request.html\">synthetic seasonal imaging interoperability demonstration</a>.</p><p>Accession number: SEASONAL-2026-001.</p><p>Requester: Bas van den Heuvel.</p><p>Fictional reason: proud feeling in the chest.</p><p>Request date: 18 December 2026.</p><p>Project request: keep the interoperability work moving. In 2025, the team opened an R5 ballot, worked on an R4 counterpart, and developed use cases and examples—with plenty of collaboration along the way.</p><p>This fictional order is part of a festive project recap, not a clinical imaging order or request for patient care.</p></div>"
{{R4}}// narrative:generated:end section[order]
{{R4}}* section[=].entry[+] = Reference(SeasonalImagingServiceRequest)

{{R4}}* section[+].title = "History"
{{R4}}* section[=].code = $loinc#11329-0 "History general Narrative - Reported"
{{R4}}// narrative:generated:begin section[history] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Clinical history: none. Project history, 2025: at the HL7 Europe Working Group Meeting in Lisbon, the group agreed to align the Imaging Report work with IHE while keeping European priorities in view. Snapshot 1 was published in September; imaging discussions continued at the December Working Group Meeting in Cologne, alongside R4/R5 work and XtEHR mapping.</p><p>In 2026, an R4 snapshot supported testing at the Xt-EHR Projectathon during IHE Europe Connectathon Week in Brussels in March. The 1.0.0 ballot followed in May, and HL7 Europe imaging group meetings continued the discussion of examples, mappings and ballot feedback. November brought EURIDICE imaging sessions at the HL7 Europe Working Group Meeting in Málaga.</p><p>In short: steady progress, thoughtful feedback, and enough open tabs to decorate a small Christmas tree.</p></div>"
{{R4}}// narrative:generated:end section[history]

{{R4}}* section[+].title = "Procedure"
{{R4}}* section[=].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
{{R4}}// narrative:generated:begin section[procedure] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The completed <a href=\"Procedure-seasonal-illustration-procedure.html\">Procedure</a> resource represents the fictional seasonal image-generation workflow, not a clinical acquisition. Project procedure: compare use cases, test examples, refine the R4/R5 mapping, and work through ballot and stakeholder feedback. The year also brought manifest discussions, including KOS-to-FHIR mapping and how to represent key images.</p><p>No person was scanned and no diagnostic acquisition took place. Suggested recovery: cocoa, collaboration, and one more careful review.</p></div>"
{{R4}}// narrative:generated:end section[procedure]
{{R4}}* section[=].entry[+] = Reference(SeasonalIllustrationProcedure)

{{R4}}* section[+].title = "Comparison"
{{R4}}* section[=].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
{{R4}}// narrative:generated:begin section[comparison] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Clinical comparison: none. Project comparison: useful perspectives came from these guides and related specifications. Each example reference links to its guide; none is a prior patient report.</p><ul><li><a href=\"DocumentReference-seasonal-comparison-hl7-europe-lab.html\">HL7 Europe Laboratory Report</a></li><li><a href=\"DocumentReference-seasonal-comparison-hdr.html\">HL7 Europe Hospital Discharge Report</a></li><li><a href=\"DocumentReference-seasonal-comparison-eps.html\">European Patient Summary</a></li><li><a href=\"DocumentReference-seasonal-comparison-medication.html\">Medication Prescription and Dispense</a></li><li><a href=\"DocumentReference-seasonal-comparison-health-data-api.html\">EURIDICE EU Health Data API</a></li><li><a href=\"DocumentReference-seasonal-comparison-imaging-api.html\">EU Health Access API for Imaging Reports</a></li><li><a href=\"DocumentReference-seasonal-comparison-imaging-manifest.html\">EU Imaging Manifest and Access</a></li><li><a href=\"DocumentReference-seasonal-comparison-ihe-idr.html\">IHE Imaging Diagnostic Report</a></li><li><a href=\"DocumentReference-seasonal-comparison-ihe-rad.html\">IHE MADO</a></li><li><a href=\"DocumentReference-seasonal-comparison-eu-core.html\">HL7 Europe Base and Core</a></li><li><a href=\"DocumentReference-seasonal-comparison-extensions.html\">HL7 Europe Extensions</a></li><li><a href=\"DocumentReference-seasonal-comparison-xtehr.html\">Imaging Report Xt-EHR mapping</a></li></ul><p>In short: compare notes, keep the good ideas, and leave the patient charts out of this project review.</p></div>"
{{R4}}// narrative:generated:end section[comparison]
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonHL7EuropeLab)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonEUCore)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonXtEHR)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonIHERAD)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonHDR)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonEPS)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonMedication)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonHealthDataAPI)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonImagingAPI)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonImagingManifest)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonIHEIDR)
{{R4}}* section[=].entry[+] = Reference(SeasonalComparisonExtensions)

{{R4}}* section[+].title = "Findings"
{{R4}}* section[=].code = $loinc#59776-5 "Findings"
{{R4}}// narrative:generated:begin section[findings] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The heart illustration represents a shared commitment to caring for people and building trust across borders. A conceptual network spans European communities, while ongoing collaboration continues to turn healthcare interoperability from an aspiration into practical progress. The synthetic pictures shown in the Imaging Study section are artwork, not diagnostic evidence.</p><p>See the <a href=\"Observation-seasonal-project-findings.html\">findings Observation</a>.</p></div>"
{{R4}}// narrative:generated:end section[findings]
{{R4}}* section[=].entry[+] = Reference(SeasonalProjectFindingsObservation)

{{R4}}* section[+].title = "Impression"
{{R4}}* section[=].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
{{R4}}// narrative:generated:begin section[impression] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p><strong>One Heart. A Connected Europe.</strong> A warm and hopeful message to a European community united by collaboration, shared knowledge and a commitment to better-connected healthcare. This is a metaphorical conclusion, not a clinical impression.</p><p>See the <a href=\"Observation-seasonal-project-impression.html\">impression Observation</a>.</p></div>"
{{R4}}// narrative:generated:end section[impression]
{{R4}}* section[=].entry[+] = Reference(SeasonalProjectImpressionObservation)

{{R4}}* section[+].title = "Recommendations"
{{R4}}* section[=].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">Keep communication open; strengthen cross-border collaboration; reduce unnecessary complexity; continue developing and implementing shared standards; and take time to rest and recharge during the holiday season.</div>"

{{R4}}* section[+].title = "Communication"
{{R4}}// narrative:generated:begin section[communication] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Dear colleagues and friends, thank you for the collaboration, ideas and dedication you have brought throughout 2026. I wish you and your loved ones a peaceful holiday season, moments of rest and good health for the year ahead. May 2027 bring new connections and continued progress toward connected care across Europe.</p><p><img style=\"display:block; float:none; width:100%; max-width:600px; height:auto\" src=\"Binary-Native-seasonal-signature.png\" alt=\"With warm seasonal wishes, Bas van den Heuvel.\"/></p></div>"
{{R4}}// narrative:generated:end section[communication]

{{R4}}* section[+].title = "Study details"
{{R4}}// narrative:generated:begin section[study-details] (composition-narrative-check v2)
{{R4}}* section[=].text.status = #additional
{{R4}}* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>The banner at the beginning of this report is also included as a contained Binary resource. Full-size versions of the study illustrations are shown here; both are contained Binary resources in this Composition and are nonclinical seasonal artwork. See the corresponding standalone <a href=\"Binary-seasonal-greetings-banner.html\">banner Binary example</a>.</p><table style=\"width:100%; clear:both\"><tbody><tr><td><p><img style=\"display:block; float:none; max-width:100%; margin:0 auto 0.5em\" src=\"Binary-Native-seasonal-chest-image.png\" alt=\"Full-size synthetic chest illustration with a conceptual connectivity overlay; not a diagnostic radiograph.\"/></p><p>Full-size synthetic chest illustration (contained Binary seasonal-chest-image; <a href=\"Binary-seasonal-chest-image.html\">standalone Binary example</a>).</p></td></tr><tr><td><p><img style=\"display:block; float:none; max-width:100%; margin:0 auto 0.5em\" src=\"Binary-Native-seasonal-connectivity-map.png\" alt=\"Full-size conceptual map of Europe at night with network connections; not an authoritative political map.\"/></p><p>Full-size conceptual connectivity map (contained Binary seasonal-connectivity-map; <a href=\"Binary-seasonal-connectivity-map.html\">standalone Binary example</a>).</p></td></tr></tbody></table><p>These images are artwork, not diagnostic evidence, DICOM data, or images produced by an imaging device.</p><p><img style=\"display:block; float:none; max-width:100%; height:auto; margin:0 auto\" src=\"Binary-Native-seasonal-closing-card.png\" alt=\"Snowy European landmarks connected by golden lights beneath a starry sky.\"/></p></div>"
{{R4}}// narrative:generated:end section[study-details]
{{R4}}* section[=].entry[+].reference = "#seasonal-chest-image"
{{R4}}* section[=].entry[+].reference = "#seasonal-connectivity-map"
{{R4}}* section[=].entry[+].reference = "#seasonal-greetings-banner"
