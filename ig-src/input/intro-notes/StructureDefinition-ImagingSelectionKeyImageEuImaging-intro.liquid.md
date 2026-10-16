This profile represents key-image content using the guide's ImagingSelection
representation. It adds optional title and description extensions to identify the
selected content. In R5, an optional performer can reference an EU PractitionerRole
or an imaging device; the R4 version applies the title and description extensions
to the cross-version ImagingSelection representation.

#### Examples

- [CTPA key image]({% if isR5 %}ImagingSelection{% else %}Basic{% endif %}-CtWorkflowKeyImageSelection.html): a key image, with title and description, showing a filling defect in the right lower lobe pulmonary artery.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
