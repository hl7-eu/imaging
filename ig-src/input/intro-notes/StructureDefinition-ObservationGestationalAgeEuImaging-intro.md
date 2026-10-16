This profile defines a coded Observation for representing the patient's gestational age in the imaging context.

The Observation code is fixed to SNOMED CT [`598151000005105 | Gestational age |`](https://lookup.snomedbrowser.org/598151000005105) (`http://snomed.info/sct`). Its value SHALL be a `Quantity` with units drawn from the `CommonUCUMCodesForAge` ValueSet, bound extensibly; the value's short description identifies it as the patient's age.

For both R4 and R5, the profile also declares a maximum binding to the FHIR `all-time-units` value set. The profile does not specify how the gestational age is determined or its source.

#### Examples

- [Gestational age](Observation-ObstetricUsGestationalAge.html): a gestational age of 20 weeks at the time of an obstetric anomaly scan.

See the [obstetric ultrasound](example-obstetric-ultrasound.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
