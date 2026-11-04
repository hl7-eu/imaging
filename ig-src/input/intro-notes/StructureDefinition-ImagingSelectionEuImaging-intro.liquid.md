{% raw %}{% include variable-definitions.md %}{% endraw %}
{% raw %}{% include profile-references.md %}{% endraw %}

This profile represents a patient-scoped selection of imaging data associated with an imaging study.

In R5, `subject` is constrained to a patient reference. The profile requires a `derivedFrom` study slice with exactly one reference to `ImagingStudyEuImaging`. The cardinality on `derivedFrom` is at least one, so other derived-from references are not excluded.

In R4, this profile is based on the cross-version R5 ImagingSelection representation carried by `Basic`. It constrains `subject` to a patient reference while retaining that cross-version representation.

{% if isR4 %}
## Required Imaging Study Reference

The profile SHALL contain the `derivedFrom[study]` slice exactly once. The slice SHALL reference the `ImagingStudyEuImaging` profile:

* `extension[derivedFrom][study].value[x]` SHALL be a reference to `ImagingStudyEuImaging`.

The `subject` element SHALL reference the applicable EU Patient profile. The study reference identifies the imaging study from which the selection was derived.

{% raw %}{% include imaging-selection-cross-version-worknote.md %}{% endraw %}
{% endif %}

#### Examples

- [Fetal biometry selection]({% if isR5 %}ImagingSelection{% else %}Basic{% endif %}-ObstetricUsBiometrySelection.html): a selection of the two fetal biometry images of an obstetric anomaly scan.

See the [obstetric ultrasound](example-obstetric-ultrasound.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
