Imaging reports commonly contain unstructured narrative content, such as dictated or free text, alongside discrete findings. `ObservationNarrativeReport` represents this source content in an Observation value and provides a referenceable resource for the `DiagnosticReportEuImaging.result` element. Its fixed code is LOINC [18782-3 | Radiology Study observation (narrative) |](https://loinc.org/18782-3) (`http://loinc.org`). The corresponding report narrative is rendered in `CompositionEuImaging.section[].text`, using report-level text when the report has no sections.

In R5, the value can be a `string` or an `Attachment`. In R4, the value is a `string`; an Attachment is conveyed using the cross-version `Observation.value` extension. For string values, XHTML and Markdown rendering extensions are available.

To see how to reference this resource in the model please read [Representing unstructured text (narrative) in the report](imaging-report.html#representing-unstructured-narrative-text-in-the-report)

#### Examples

- [Narrative as text](Observation-CtWorkflowNarrative.html): report text with XHTML and Markdown renderings.
- [Narrative as PDF](Observation-CtWorkflowNarrativeAttachment.html): the narrative conveyed as a PDF attachment; in R4 the attachment uses the cross-version extension on `valueString`.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
