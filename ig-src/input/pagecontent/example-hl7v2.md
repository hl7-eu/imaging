These fictional HL7 v2.5.1 ORU^R01 messages illustrate three ways to represent imaging report content. The FHIR examples are illustrative mappings, not a normative HL7 v2 mapping or an IHE conformance claim. Following [FHIR-56725](https://jira.hl7.org/browse/FHIR-56725), source narrative text is retained in Composition section text and represented by `ObservationNarrativeReport` resources referenced from `DiagnosticReport.result`.

In these examples, `OBR-18`, `OBR-20` and `OBR-21` carry the accession number, report identifier and reporting organization by **local agreement**. `OBR-2` and `OBR-3` are order identifiers; `MSH-10` is a message identifier. The local `L` codes are mapped to `http://example.org/fhir/CodeSystem/imaging-v2`. `ZDS-1` is a locally agreed study UID, not a base HL7 v2 segment. The full messages have not been validated against an IHE or local conformance profile.

The FHIR resources use illustrative `http://example.org/ids/` identifier systems and a `+0100` timezone. By agreement for these synthetic examples, the principal interpreter Alex Reader is also the ordering provider and report author. The report type reuses the order's local procedure code, the Organization name and document Bundle identifier are synthetic additions, and order and study status are unknown. History and procedure details not supplied in the source are marked unavailable. These assumptions are not general rules.

`OBR-7` maps to the report's effective time, `OBR-22` to the issuance time, and final observation and report statuses to FHIR `final`. The source order identifiers and accession are kept separately in the ServiceRequest; the study UID is carried as an ImagingStudy identifier. The Composition and DiagnosticReport share the report identifier.

#### One narrative OBX

[Download original message](hl7v2-narrative.hl7) · [FHIR document Bundle](Bundle-V2Bundle001.html)

<figure class="diagram">
  {% include hl7v2-bundle-001.svg %}
  <figcaption>Report content in document Bundle V2Bundle001. Arrows show references; the DiagnosticReport-to-Composition element differs between R4 and R5.</figcaption>
</figure>

<figure class="diagram">
  {% include hl7v2-bundle-001-context.svg %}
  <figcaption>Clinical context and participants in V2Bundle001. Subject arrows are omitted for clarity: the Composition, DiagnosticReport, ServiceRequest, ImagingStudy and Observation refer to V2Patient001.</figcaption>
</figure>

The complete narrative is retained in `ObservationNarrativeReport` and the Composition report section. No discrete findings are inferred.

```text
MSH|^~\&|SYNTH_RIS|EXAMPLE_RAD|SYNTH_EHR|EXAMPLE|20261204120000+0100||ORU^R01^ORU_R01|MSG-0001|T|2.5.1
PID|1||PAT-0001^^^EXAMPLE^MR||PATIENT^EXAMPLE||19700101|U
PV1|1|O|RAD
ORC|RE|ORD-0001^SYNTH_EHR|FILL-0001^SYNTH_RIS
OBR|1|ORD-0001^SYNTH_EHR|FILL-0001^SYNTH_RIS|CTABD^CT abdomen and pelvis^L|||20261204100000+0100|||||||||RAD001^Reader^Alex||ACC-2026-0001||RPT-2026-0001|EXAMPLE_RAD|20261204113000+0100||RAD|F|||||||RAD001&Reader&Alex&&&&&&EXAMPLE_RAD
ZDS|2.25.327642834956984794642116565946246263152
OBX|1|TX|REPORT^Imaging report narrative^L|1|Findings: No bowel obstruction or free intraperitoneal air. Impression: No acute abdominal abnormality.||||||F
```

#### Separate findings and impression

[Download original message](hl7v2-sectioned.hl7) · [FHIR document Bundle](Bundle-V2Bundle002.html)

<figure class="diagram">
  {% include hl7v2-bundle-002.svg %}
  <figcaption>Report content in document Bundle V2Bundle002. Arrows show references; the DiagnosticReport-to-Composition element differs between R4 and R5.</figcaption>
</figure>

<figure class="diagram">
  {% include hl7v2-bundle-002-context.svg %}
  <figcaption>Clinical context and participants in V2Bundle002. Subject arrows are omitted for clarity: the Composition, DiagnosticReport, ServiceRequest, ImagingStudy and Observations refer to V2Patient002.</figcaption>
</figure>

The local `FIND` and `IMP` segments map to narrative finding and impression content. Both source texts are represented in `ObservationNarrativeReport` resources referenced from `DiagnosticReport.result`; the impression is also retained in `DiagnosticReport.conclusion` and the Composition impression narrative.

```text
MSH|^~\&|SYNTH_RIS|EXAMPLE_RAD|SYNTH_EHR|EXAMPLE|20261204120000+0100||ORU^R01^ORU_R01|MSG-0002|T|2.5.1
PID|1||PAT-0002^^^EXAMPLE^MR||PATIENT^EXAMPLE||19700101|U
PV1|1|O|RAD
ORC|RE|ORD-0002^SYNTH_EHR|FILL-0002^SYNTH_RIS
OBR|1|ORD-0002^SYNTH_EHR|FILL-0002^SYNTH_RIS|XRCHST^Chest radiograph^L|||20261204100000+0100|||||||||RAD001^Reader^Alex||ACC-2026-0002||RPT-2026-0002|EXAMPLE_RAD|20261204113000+0100||RAD|F|||||||RAD001&Reader&Alex&&&&&&EXAMPLE_RAD
ZDS|2.25.177099917122614816519873421984648385289
OBX|1|TX|FIND^Findings^L|1|Cardiomediastinal silhouette is within normal limits. No focal airspace opacity or pleural effusion.||||||F
OBX|2|TX|IMP^Impression^L|1|No acute cardiopulmonary abnormality.||||||F
```

#### Numeric findings

[Download original message](hl7v2-structured.hl7) · [FHIR document Bundle](Bundle-V2Bundle003.html)

<figure class="diagram">
  {% include hl7v2-bundle-003.svg %}
  <figcaption>Report content in document Bundle V2Bundle003. Arrows show references; the DiagnosticReport-to-Composition element differs between R4 and R5.</figcaption>
</figure>

<figure class="diagram">
  {% include hl7v2-bundle-003-context.svg %}
  <figcaption>Clinical context and participants in V2Bundle003. Subject arrows are omitted for clarity: the Composition, DiagnosticReport, ServiceRequest, ImagingStudy and Observations refer to V2Patient003.</figcaption>
</figure>

The local `LVEDD` and `LVEF` observations map to two imaging findings with UCUM units `mm` and `%`. The source impression remains narrative in the Composition and is represented by an `ObservationNarrativeReport` referenced from `DiagnosticReport.result`.

```text
MSH|^~\&|SYNTH_RIS|EXAMPLE_RAD|SYNTH_EHR|EXAMPLE|20261204120000+0100||ORU^R01^ORU_R01|MSG-0003|T|2.5.1
PID|1||PAT-0003^^^EXAMPLE^MR||PATIENT^EXAMPLE||19700101|U
PV1|1|O|RAD
ORC|RE|ORD-0003^SYNTH_EHR|FILL-0003^SYNTH_RIS
OBR|1|ORD-0003^SYNTH_EHR|FILL-0003^SYNTH_RIS|ECHO^Echocardiography^L|||20261204100000+0100|||||||||RAD001^Reader^Alex||ACC-2026-0003||RPT-2026-0003|EXAMPLE_RAD|20261204113000+0100||RAD|F|||||||RAD001&Reader&Alex&&&&&&EXAMPLE_RAD
ZDS|2.25.170468941588820250723474044402316629087
OBX|1|NM|LVEDD^LV end-diastolic diameter^L|1|49|mm|||||F
OBX|2|NM|LVEF^Left ventricular ejection fraction^L|1|61|%|||||F
OBX|3|TX|IMP^Impression^L|1|Left ventricular systolic function is preserved.||||||F
```
