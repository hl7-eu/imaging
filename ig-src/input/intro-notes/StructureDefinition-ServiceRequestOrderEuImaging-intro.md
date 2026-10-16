`ServiceRequestOrderEuImaging` represents an order for an imaging procedure, rather than the procedure as performed. Its `code` describes the requested procedure and is bound by example to `ProcedureEuImagingType`, which draws on SNOMED CT (`http://snomed.info/sct`) concepts combining the procedure to be performed with the modality to be used. The profile also requires the SNOMED CT category [`363679005 | Imaging |`](https://lookup.snomedbrowser.org/363679005) (`http://snomed.info/sct`), a member of the core ServiceRequest category ValueSet.

The optional `accessionNumber` identifier represents the order/request-level identifier. Its `system` identifies the namespace for the issuing authority; the identifier value alone should not be treated as globally unique. This accession number supports linking an order with related imaging studies and reports. Because accession numbers may not be globally unique, the guide recommends using patient identifiers as additional context when resolving report-to-manifest links.

The profile's DICOM mapping identifies the order with the *Requested Procedure* concept. Related `ImagingStudyEuImaging` and `DiagnosticReportEuImagingMinimalMetadata` resources can carry a reference to the order or its accession-number identifier.

#### Examples

- [CTPA order](ServiceRequest-CtWorkflowOrder.html): an order for a contrast-enhanced chest CT to rule out pulmonary embolism, carrying the accession number and the clinical reason.
- [Obstetric ultrasound order](ServiceRequest-ObstetricUsOrder.html): an order for a second-trimester anomaly scan that carries the pregnancy status as supporting information.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario and the [obstetric ultrasound](example-obstetric-ultrasound.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
