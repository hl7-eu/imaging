This profile represents an imaging study associated with an imaging report. The Study Instance UID identifies the study and, when known, is required to retrieve its imaging manifest and images. The study subject may be a patient or a device, and the profile can record the practitioners, devices, and organizations involved in each series.

The anatomical-region extension can describe the body regions covered by the study; when present, these regions must overlap with the body-site references on the study's series.

#### Examples

- [CTPA study](ImagingStudy-CtWorkflowImagingStudy.html): a CT study with a series that shows all performer roles and instance-level description and frame count.
- [Prior chest CT](ImagingStudy-CtWorkflowPriorImagingStudy.html): an earlier study of the same patient, used as comparison for the current examination.
- [Obstetric ultrasound study](ImagingStudy-ObstetricUsImagingStudy.html): the ultrasound study of a second-trimester anomaly scan.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario and the [obstetric ultrasound](example-obstetric-ultrasound.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
