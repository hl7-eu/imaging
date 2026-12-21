{{R4}}Instance: SeasonalImagingStudy
{{R4}}InstanceOf: ImagingStudyEuImaging
{{R4}}Title: "ImagingStudy: synthetic seasonal illustration set"
{{R4}}Description: "Fictional ImagingStudy with synthetic study, series, and instance UIDs; the PNG artwork is not a real DICOM acquisition or DICOM data."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-imaging-study"
{{R4}}* status = #available
{{R4}}* modality = http://dicom.nema.org/resources/ontology/DCM#OT "Other Modality"
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* started = "2026-12-18T00:00:00Z"
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession] = Reference(SeasonalImagingServiceRequest)
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.type = $v2-0203#ACSN
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.system = "https://example.org/fhir/seasonal-imaging-report/accessions"
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.value = "SEASONAL-2026-001"
{{R4}}* description = "Synthetic seasonal illustration set with placeholder DICOM identifiers only; not a clinical study or DICOM data."
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p><strong>Synthetic seasonal illustration set — not clinical imaging or DICOM data.</strong></p><p>Study Instance UID: urn:oid:2.25.243301970689412823385853135135537248812. One Other Modality series contains two synthetic placeholder instances.</p><p>Series thumbnails (reduced-resolution PNG Binary resources contained in this ImagingStudy):</p><table style=\"width:100%; clear:both\"><tbody><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-chest-thumbnail.png\" alt=\"Thumbnail Binary: synthetic chest illustration; not a diagnostic radiograph.\"/></p><p>Synthetic chest illustration thumbnail.</p></td></tr><tr><td><p><img width=\"150\" style=\"display:block; float:none; margin:0 0 0.5em 0\" src=\"Binary-Native-seasonal-connectivity-thumbnail.png\" alt=\"Thumbnail Binary: conceptual connectivity map; not an authoritative political map.\"/></p><p>Conceptual connectivity map thumbnail.</p></td></tr></tbody></table><p>Both thumbnail extensions reference the contained Binary previews. The full-size artwork is carried by the Composition.</p></div>"
{{R4}}* identifier[studyInstanceUid]
{{R4}}  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
{{R4}}  * system = "urn:dicom:uid"
{{R4}}  * value = "urn:oid:2.25.243301970689412823385853135135537248812"
{{R4}}* numberOfSeries = 1
{{R4}}* numberOfInstances = 2
{{R4}}* contained[+] = SeasonalChestThumbnailBinary
{{R4}}* contained[+] = SeasonalConnectivityThumbnailBinary
{{R4}}* series[+]
{{R4}}  * uid = "2.25.33980816374945382633984032759499951339"
{{R4}}  * number = 1
{{R4}}  * modality = http://dicom.nema.org/resources/ontology/DCM#OT "Other Modality"
{{R4}}  * description = "Synthetic seasonal artwork placeholders; not a clinical image series."
{{R4}}  * extension[thumbnail][+].valueReference.reference = "#seasonal-chest-thumbnail"
{{R4}}  * extension[thumbnail][+].valueReference.reference = "#seasonal-connectivity-thumbnail"
{{R4}}  * instance[+]
{{R4}}    * uid = "2.25.178542496859034656675165873790135546792"
{{R4}}    * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.7
{{R4}}    * number = 1
{{R4}}    * title = "Synthetic chest illustration (artwork, not DICOM)"
{{R4}}  * instance[+]
{{R4}}    * uid = "2.25.168562626446798874099134661417337287714"
{{R4}}    * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.7
{{R4}}    * number = 2
{{R4}}    * title = "Conceptual connectivity map (artwork, not DICOM)"
