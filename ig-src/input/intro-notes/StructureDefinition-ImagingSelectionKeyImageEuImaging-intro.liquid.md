{% raw %}{% include variable-definitions.md %}{% endraw %}
{% raw %}{% include profile-references.md %}{% endraw %}

{% raw %}{% include key-image-representation.md %}{% endraw %}

This profile represents key-image content using the guide's ImagingSelection representation. It adds optional title and description extensions to identify the selected content. In R5, an optional performer can reference an EU PractitionerRole or an imaging device; the R4 version applies the title and description extensions to the cross-version ImagingSelection representation.

{% if isR4 %}
### Required Imaging Study Reference

The profile SHALL contain the `derivedFrom[study]` slice exactly once. The slice SHALL reference the `ImagingStudyEuImaging` profile:

* `extension[derivedFrom][study].value[x]` SHALL be a reference to `ImagingStudyEuImaging`.

### Cross-Version Performer Constraints

In R5, performer information is distinguished using the following named slices; these named slices are not enforced in R4:

* `performer[pracRole]` MAY occur once. When present, its `function` SHALL be fixed to [`PRF` (Performer)](http://hl7.org/fhir/ValueSet/series-performer-function#PRF), and its `actor` SHALL reference [[[EuPractitionerRole]]].
* `performer[device]` MAY occur once. When present, its `function` SHALL be fixed to [`DEV` (Device)](http://hl7.org/fhir/ValueSet/series-performer-function#DEV), and its `actor` SHALL reference [[[DeviceEuImaging]]].

These slices and their function-to-actor correlation are enforced in R5. R4 retains the aggregate cross-version performer constraints until the required publisher and validator support is available.

{% raw %}{% include imaging-selection-cross-version-worknote.md %}{% endraw %}
{% endif %}

### Examples

- [CTPA key image]({% if isR5 %}ImagingSelection{% else %}Basic{% endif %}-CtWorkflowKeyImageSelection.html): a key image showing a filling defect in the right lower lobe pulmonary artery.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
