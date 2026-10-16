This profile represents an imaging selection that refers to one DICOM SR instance.

The instance is identified by a required `sopInstanceUid` identifier, constrained to `SopInstanceUidIdentifierEuImaging`. The profile also requires the study UID, series UID, and instance UID. It does not represent a subset or an image region: `subset`, `imageRegion2D`, and `imageRegion3D` are prohibited.

In R5, this profile specializes `ImagingSelectionEuImaging` and applies these constraints to the native ImagingSelection elements. In R4, it uses the cross-version R5 ImagingSelection representation carried by `Basic`; the corresponding study, series, and instance UID values are required in the backported extension.

#### Examples

- [Radiation dose SR]({% if isR5 %}ImagingSelection{% else %}Basic{% endif %}-CtWorkflowDoseSrSelection.html): a reference to the DICOM X-Ray Radiation Dose SR object produced by the CT scanner.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
