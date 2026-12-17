### Coding the imaging procedure

`Procedure.code` is required and must contain at least one coding; text alone
is not sufficient. Its required binding means that at least one coding must be
in the
[allowed imaging procedure type ValueSet](ValueSet-im-procedure-type-allowed.html):
either the SNOMED CT imaging procedure ValueSet or the LOINC radiology
procedure/orderable ValueSet. A SNOMED CT or LOINC code outside these ValueSets
does not satisfy this requirement by itself.

Additional codings may come from SNOMED CT, LOINC, or another code system,
including country-specific or local systems. They need not be in the allowed
ValueSet, provided at least one coding is. The SNOMED CT and LOINC coding
slices have preferred bindings to their respective component ValueSets; these
do not require every coding in those slices to be a member. The codings should
describe the same procedure; they need not have identical levels of detail.

The SNOMED CT ValueSet includes
[363679005 | Imaging |](https://lookup.snomedbrowser.org/363679005) and
[423827005 | Endoscopy |](https://lookup.snomedbrowser.org/423827005), as well
as their descendants. The LOINC ValueSet selects codes with `CLASS` exactly
`RAD`. These are filter-based definitions:
newly published codes can be included if they match the rules and are available
in the terminology release used by the validator. The definitions do not ensure
that a validator uses the latest release, and an unknown or unpublished code
cannot be confirmed as a member.

Use a more generic coding only when it accurately describes the procedure.
For example, the SNOMED CT Imaging root can satisfy the binding when it is
appropriate, while a more specific coding conveys additional detail. The
[country-specific coding example](Procedure-ProcedureCtChestCountryCodingExample.html)
uses a French CCAM procedure code alongside SNOMED CT and LOINC codes for a
chest CT without contrast. The CCAM code specifies no intravenous contrast;
the example assumes no contrast by any route. The LOINC code is a radiology
order/result term and its relationship to the CCAM procedure code is illustrative,
not an official mapping.

#### Negative example: unpublished code

The following illustrative Procedure is **expected to fail terminology validation**.
The invented LOINC code is not an official LOINC code and must not be used in real
data. The SNOMED CT Imaging coding satisfies the required ValueSet binding, but
does not make the invented LOINC code valid. Whether a validator reports an error
or warning for the unknown code depends on its terminology support and settings.
The IG Publisher tests this intentionally invalid example separately from the
conformant profile examples and checks for the unknown-code error. A positive
control also tests the generic SNOMED CT coding without the invented code.
The SNOMED CT coding satisfies the required binding; the invented
LOINC code is what makes this example invalid.

```json
{
  "resourceType": "Procedure",
  "id": "procedure-unknown-loinc",
  "status": "completed",
  "code": {
    "coding": [
      {
        "system": "http://snomed.info/sct",
        "code": "363679005",
        "display": "Imaging"
      },
      {
        "system": "http://loinc.org",
        "code": "99999999-9",
        "display": "Invented example imaging procedure"
      }
    ]
  },
  "subject": {
    "reference": "Patient/PatientSemiStructuredReport"
  },
  "performedDateTime": "2025-04-29T09:15:00+02:00"
}
```

This illustration uses R4 `performedDateTime`; the R5 test fixture uses
`occurrenceDateTime` instead.
