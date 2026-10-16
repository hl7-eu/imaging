This profile represents a key image associated with an imaging report. It uses a `DocumentReference` so that the image can be referenced from the report whether the image is stored in a DICOM archive or is non-DICOM content, such as a screenshot.

The required `content` entry carries the image reference. For a DICOM image, `content.attachment.url` should be a WADO-URI. For a non-DICOM image, it should be a direct URL to the image. An optional thumbnail can also be identified in `content`.

The resource is categorized as a key-image document using [LOINC `55113-5 | Key images Document Radiology |`](https://loinc.org/55113-5) (`http://loinc.org`). When the resource represents a DICOM instance, its `identifier` SHALL carry the SOP Instance UID. When it represents a DICOM series, its `identifier` SHALL carry the Series Instance UID.

#### Examples

- [Rendered key image](DocumentReference-CtWorkflowKeyImageDocRef.html): a JPEG rendering of a CTPA key image, identified by its DICOM series and SOP instance UIDs and linked to the order through the accession number.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
