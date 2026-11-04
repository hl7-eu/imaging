{% include variable-definitions.md %}
{% include profile-references.md %}

{% include key-image-representation.md %}

This profile represents key-image content associated with a patient and imaging report. Use it to include or directly link the image; use `ImagingSelectionKeyImageEuImaging` when the key image is identified using DICOM selection data.

When referring to a DICOM image, `DocumentReference.content.attachment.url` should be a WADO-URI. For a non-DICOM image, it should be a direct URL to the image.

When the resource represents a DICOM artifact it SHALL contain the applicable DICOM identifier in the identifier element: the SOP Instance UID for a DICOM instance, the Series Instance UID for a DICOM series, and/or the Study Instance UID for a DICOM study. Such a resource MAY also reference an `ImagingSelectionKeyImageEuImaging` to indicate the DICOM source.

#### Examples

- [Rendered key image](DocumentReference-CtWorkflowKeyImageDocRef.html): a JPEG rendering of a CTPA key image, identified by its DICOM series and SOP instance UIDs and linked to the order through the accession number.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.

{% include worknote.html text="One or more DICOM identifier codes used by this profile come from the temporary <code>MissingDicomTerminology</code> CodeSystem and must be replaced with the equivalents defined by the DICOM terminology IG once it is published." %}
