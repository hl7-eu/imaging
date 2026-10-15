RuleSet: WMSIObservation( obsCode, obsDisplay, code, display, bodyCode, bodyDisplay ) 
* status = #final
* basedOn // order
  * type = #ServiceRequest
  * identifier
    * type
      * coding[+] = $v2-0203#ACSN 
      * coding[+] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
    * system = "http://example.org/myhosptital/accessionsystem"
    * value  = "87654321" // invented - not there in the report
* effectiveDateTime = "2023-06-01"
* code = $loinc#{obsCode} "{obsDisplay}"
* bodySite = $loinc#{bodyCode} "{bodyDisplay}"
* subject = Reference(PatientStructuredReport)
* valueCodeableConcept = $loinc#{code} "{display}"
* derivedFrom = Reference(WMSIImage)

Instance: WMSIImage
InstanceOf: DocumentReference
Title: "DocumentReference: structured report WMSI image"
Description: "Shows the WMSI graphs."
Usage: #example
* status = #current
* content.attachment
  * contentType = #image/png
  * id = "ig-loader-structured-wmsi.drawio.png"

Instance: RestWmsi01
InstanceOf: Observation
Title: "Observation: WMSI basal anterior at rest - hypokinetic"
Description: "WMSI for the basal anterior segment at rest, showing hypokinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA9283-8 , [[Hypokinetic]] , 18121-4 , [[Left ventricular basal anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi02
InstanceOf: Observation
Title: "Observation: WMSI basal anterior septum at rest - normal"
Description: "WMSI for the basal anterior septum at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18122-2 , [[Left ventricular basal anterior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi03
InstanceOf: Observation
Title: "Observation: WMSI basal inferior septum at rest - normal"
Description: "WMSI for the basal inferior septum at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78192-2 , [[Heart ventricle Left basal inferior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi04
InstanceOf: Observation
Title: "Observation: WMSI basal inferior at rest - normal"
Description: "WMSI for the basal inferior segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18123-0 , [[Left ventricular basal inferior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi05
InstanceOf: Observation
Title: "Observation: WMSI basal inferior lateral at rest - hypokinetic"
Description: "WMSI for the basal inferolateral segment at rest, showing hypokinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA9283-8 , [[Hypokinetic]] , 78193-0 , [[Heart ventricle Left basal inferior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi06
InstanceOf: Observation
Title: "Observation: WMSI basal anterior lateral at rest - normal"
Description: "WMSI for the basal anterolateral segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78194-8 , [[Heart.ventricle.left.basal anterior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi07
InstanceOf: Observation
Title: "Observation: WMSI mid anterior at rest - normal"
Description: "WMSI for the mid anterior segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18129-7 , [[Left ventricular mid anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi08
InstanceOf: Observation
Title: "Observation: WMSI mid anterior septum at rest - normal"
Description: "WMSI for the mid anterior septum at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18130-5 , [[Left ventricular mid anterior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi09
InstanceOf: Observation
Title: "Observation: WMSI mid inferior septum at rest - normal"
Description: "WMSI for the mid inferior septum at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78195-5 , [[Heart ventricle Left mid inferior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi10
InstanceOf: Observation
Title: "Observation: WMSI mid inferior at rest - normal"
Description: "WMSI for the mid inferior segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18131-3 , [[Left ventricular mid inferior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi11
InstanceOf: Observation
Title: "Observation: WMSI mid inferior lateral at rest - normal"
Description: "WMSI for the mid inferolateral segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78196-3 , [[Heart ventricle Left mid inferior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi12
InstanceOf: Observation
Title: "Observation: WMSI mid anterior lateral at rest - normal"
Description: "WMSI for the mid anterolateral segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78197-1 , [[Heart ventricle Left mid anterior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi13
InstanceOf: Observation
Title: "Observation: WMSI apical anterior at rest - normal"
Description: "WMSI for the apical anterior segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18119-8 , [[Left ventricular apical anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi14
InstanceOf: Observation
Title: "Observation: WMSI apical septum at rest - normal"
Description: "WMSI for the apical septum at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18120-6 , [[Left ventricular apical septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi15
InstanceOf: Observation
Title: "Observation: WMSI apical inferior at rest - normal"
Description: "WMSI for the apical inferior segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18127-1 , [[Left ventricular inferior apical Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi16
InstanceOf: Observation
Title: "Observation: WMSI apical lateral at rest - normal"
Description: "WMSI for the apical lateral segment at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18128-9 , [[Left ventricular lateral apical Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: RestWmsi17
InstanceOf: Observation
Title: "Observation: WMSI apex at rest - normal"
Description: "WMSI for the apex at rest, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39886-7 , [[NM Heart First pass and Wall motion at rest and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78198-9 , [[Heart ventricle Left apex Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

////// STRESS //////////
Instance: StressWmsi01
InstanceOf: Observation
Title: "Observation: WMSI basal anterior under stress - hypokinetic"
Description: "WMSI for the basal anterior segment under stress, showing hypokinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA9283-8 , [[Hypokinetic]] , 18121-4 , [[Left ventricular basal anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi02
InstanceOf: Observation
Title: "Observation: WMSI basal anterior septum under stress - normal"
Description: "WMSI for the basal anterior septum under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18122-2 , [[Left ventricular basal anterior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi03
InstanceOf: Observation
Title: "Observation: WMSI basal inferior septum under stress - normal"
Description: "WMSI for the basal inferior septum under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78192-2 , [[Heart ventricle Left basal inferior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi04
InstanceOf: Observation
Title: "Observation: WMSI basal inferior under stress - normal"
Description: "WMSI for the basal inferior segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18123-0 , [[Left ventricular basal inferior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi05
InstanceOf: Observation
Title: "Observation: WMSI basal inferior lateral under stress - mildly hypokinetic"
Description: "WMSI for the basal inferolateral segment under stress, showing mildly hypokinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA9282-0 , [[Mildly hypokinetic]] , 78193-0 , [[Heart ventricle Left basal inferior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi06
InstanceOf: Observation
Title: "Observation: WMSI basal anterior lateral under stress - normal"
Description: "WMSI for the basal anterolateral segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78194-8 , [[Heart.ventricle.left.basal anterior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi07
InstanceOf: Observation
Title: "Observation: WMSI mid anterior under stress - normal"
Description: "WMSI for the mid anterior segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18129-7 , [[Left ventricular mid anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi08
InstanceOf: Observation
Title: "Observation: WMSI mid anterior septum under stress - normal"
Description: "WMSI for the mid anterior septum under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18130-5 , [[Left ventricular mid anterior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi09
InstanceOf: Observation
Title: "Observation: WMSI mid inferior septum under stress - normal"
Description: "WMSI for the mid inferior septum under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78195-5 , [[Heart ventricle Left mid inferior septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi10
InstanceOf: Observation
Title: "Observation: WMSI mid inferior under stress - normal"
Description: "WMSI for the mid inferior segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18131-3 , [[Left ventricular mid inferior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi11
InstanceOf: Observation
Title: "Observation: WMSI mid inferior lateral under stress - normal"
Description: "WMSI for the mid inferolateral segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78196-3 , [[Heart ventricle Left mid inferior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi12
InstanceOf: Observation
Title: "Observation: WMSI mid anterior lateral under stress - normal"
Description: "WMSI for the mid anterolateral segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78197-1 , [[Heart ventricle Left mid anterior lateral Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi13
InstanceOf: Observation
Title: "Observation: WMSI apical anterior under stress - normal"
Description: "WMSI for the apical anterior segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18119-8 , [[Left ventricular apical anterior Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi14
InstanceOf: Observation
Title: "Observation: WMSI apical septum under stress - normal"
Description: "WMSI for the apical septum under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18120-6 , [[Left ventricular apical septum Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi15
InstanceOf: Observation
Title: "Observation: WMSI apical inferior under stress - normal"
Description: "WMSI for the apical inferior segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18127-1 , [[Left ventricular inferior apical Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi16
InstanceOf: Observation
Title: "Observation: WMSI apical lateral under stress - normal"
Description: "WMSI for the apical lateral segment under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 18128-9 , [[Left ventricular lateral apical Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)

Instance: StressWmsi17
InstanceOf: Observation
Title: "Observation: WMSI apex under stress - normal"
Description: "WMSI for the apex under stress, showing normal or hyperkinetic wall motion."
Usage: #example
* insert WMSIObservation( 39888-3 , [[NM Heart First pass and Wall motion W stress and W radionuclide IV]] , LA24346-1 , [[Normal or hyperkinetic]] , 78198-9 , [[Heart ventricle Left apex Segmental wall motion by US]] )
* performer = Reference(PractitionerStructuredReportAuthor)
