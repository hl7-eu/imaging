This profile represents adverse events that occur during or due to imaging procedures. It uses `AdverseEvent` to record both allergic and non-allergic reactions.

When an adverse event is due to an allergy, the related allergy is represented separately using `AllergyIntolerance`. This companion resource captures allergy-specific information; the adverse event remains recorded using `AdverseEvent`.

### Links to the procedure and allergy

The profile supports linking a suspected entity to a `ProcedureEuImaging`. In R4, the procedure reference is in `suspectEntity[procedure].instance`; in R5, it is in `suspectEntity[procedure].instanceReference`.

When relevant, the profile also supports linking an `AllergyIntolerance`:

* In R4, the allergy is represented by `subjectMedicalHistory[allergy]`.
* In R5, the allergy is represented by `contributingFactor[allergy].itemReference`.

These paths reflect the different resource elements used in the two FHIR versions.

#### Examples

- [Contrast reaction](AdverseEvent-CtWorkflowContrastReaction.html): a mild urticarial reaction after contrast injection, with the CT procedure as suspect entity.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
