### Coding the imaging procedure

`Procedure.code` is required. At least one of its codings must be in the
[allowed imaging procedure type ValueSet](ValueSet-im-procedure-type-allowed.html):
either the SNOMED CT imaging procedure ValueSet or the LOINC radiology
procedure/orderable ValueSet. Multiple SNOMED CT and LOINC codings are allowed.
Additional codings, such as country-specific or local codes, may also be included.
The codings should describe the same procedure; they need not have identical
levels of detail.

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
This intentionally invalid example is shown here rather than registered as a
conformant profile example.

```json
{
  "resourceType": "Procedure",
  "id": "example-unpublished-imaging-code",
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
    "reference": "Patient/example"
  }
}
```
