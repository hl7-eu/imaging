This example is part of the scenario [CT pulmonary angiography](example-ct-pulmonary-angiography.html).

{% if isR5 %}{% raw %}{% include worknote.html text="R5 workaround: <code>ImagingStudy.procedure</code> carries a <code>reference.display</code> next to the SNOMED CT concept only to avoid an IG Publisher 3.0.0 crash on concept-only CodeableReference values (<a href=\"https://github.com/hapifhir/org.hl7.fhir.core/issues/2748\">hapifhir/org.hl7.fhir.core#2748</a>). Remove the display once the issue is resolved." %}{% endraw %}{% endif %}
