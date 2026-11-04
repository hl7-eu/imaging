This profile represents a DICOM SOP Instance UID as a FHIR `Identifier`. A SOP Instance UID identifies one SOP Instance; it is distinct from the Study Instance UID, which identifies the enclosing Study.

The profile fixes `system` to `urn:dicom:uid` and requires `value` and `type`. The required type is the DICOM element code `00080018` (SOP Instance UID) from the Missing DICOM Terminology code system; its definition states that it uniquely identifies the SOP Instance. For example, `SrInstanceImagingSelectionEuImaging` uses this profile for the identifier of a DICOM SR instance.

{% include worknote.html text="One or more DICOM identifier codes used by this profile come from the temporary <code>MissingDicomTerminology</code> CodeSystem and must be replaced with the equivalents defined by the DICOM terminology IG once it is published." %}
