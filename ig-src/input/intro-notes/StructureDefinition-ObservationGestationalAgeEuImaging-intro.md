This profile defines a coded Observation for representing the patient's gestational age in the imaging context.

Gestational age is the age (duration) of a pregnancy, usually measured from the first day of the pregnant person's last menstrual period (LMP) and expressed in completed weeks and/or days. It is a key clinical parameter for dating a pregnancy, assessing fetal growth, and interpreting imaging findings during the antenatal period.

The Observation code is required from the [Gestational Age (LOINC) ValueSet](ValueSet-gestational-age-loinc-eu-imaging.html), which selects codes from LOINC (`http://loinc.org`) by their gestational-age component. Its value SHALL be a `Quantity` with units drawn from the `CommonUCUMCodesForAge` ValueSet, bound extensibly; the value's short description identifies it as the age of the fetus.

For both R4 and R5, the profile also declares a maximum binding to the FHIR `all-time-units` value set. The profile does not specify how the gestational age is determined or its source.

{% include worknote.html text="The maximum unit binding currently rejects gestational age expressed in weeks in both R4 and R5. This binding issue needs to be resolved under <a href='https://jira.hl7.org/browse/FHIR-59663'>FHIR-59663</a> so that clinically appropriate units such as weeks and days are accepted." %}

This profile is aligned with the equivalent European Patient Summary (EPS) profile. See the current build version of the EPS profile: [Observation: Pregnancy - Gestational Age (EPS)](https://build.fhir.org/ig/hl7-eu/eps/branches/master/StructureDefinition-observation-pregnancy-gestationalAge-eu-eps.html).

{% include worknote.html text="Tracked by <a href='https://jira.hl7.org/browse/FHIR-56316'>FHIR-56316</a>: once this ticket is resolved, this profile must be aligned with the EU core profile. If the overlap is complete, it will be removed from this specification and the specification will refer to the EU core definition instead." %}

### Examples

- [Gestational age](Observation-ObstetricUsGestationalAge.html): a gestational age of 20 weeks at the time of an obstetric anomaly scan.

See the [obstetric ultrasound](example-obstetric-ultrasound.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
