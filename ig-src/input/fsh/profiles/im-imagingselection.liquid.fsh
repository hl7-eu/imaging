{% if isR5 %}
Profile: ImagingSelectionEuImaging
Parent: ImagingSelection
Title: "ImagingSelection: General"
Description: "Patient-scoped selection of imaging data from a study."
* insert SetFmmAndStatusRule( 1, draft )
* subject only Reference( $EuPatient )

* derivedFrom 1..*
  * insert SliceElement( #profile, $this )
* derivedFrom contains study 1..1
* derivedFrom[study] only Reference( ImagingStudyEuImaging )

Profile: SrInstanceImagingSelectionEuImaging
Parent: ImagingSelectionEuImaging
Title: "ImagingSelection: DICOM SR Instance"
Description: "DICOM SR instance identified by its SOP Instance UID."
* insert SetFmmAndStatusRule( 1, draft )
* identifier 1..*
  * insert SliceElement( #value, type )
* identifier contains sopInstanceUid 1..1
* identifier[sopInstanceUid] only SopInstanceUidIdentifierEuImaging

* studyUid 1..1
* seriesUid 1..1
* instance 1..1
  * uid 1..1
  * subset 0..0
  * imageRegion2D 0..0
  * imageRegion3D 0..0

{% endif %}

{% if isR4 %}
// https://hl7.org/fhir/uv/xver-r5.r4/0.1.0/StructureDefinition-profile-ImagingSelection.html
Profile: ImagingSelectionEuImaging
Parent: $CrossVersion-R5-ImagingSelection-for-R4
Title: "Basic-ImagingSelection: General"
Description: "Patient-scoped cross-version representation of imaging selection data from a study."
* insert SetFmmAndStatusRule( 1, draft )
* subject only Reference( $EuPatient )

* extension 2..*
* modifierExtension 1..*
* extension[derivedFrom]
  * insert SliceElement( #profile, value.resolve(\) )
* extension[derivedFrom] contains study 1..1
* extension[derivedFrom][study].value[x] 1..1
* extension[derivedFrom][study].value[x] only Reference( ImagingStudyEuImaging )

Profile: SrInstanceImagingSelectionEuImaging
Parent: ImagingSelectionEuImaging
Title: "Basic-ImagingSelection: DICOM SR Instance"
Description: "DICOM SR instance identified by its SOP Instance UID."
* insert SetFmmAndStatusRule( 1, draft )
* modifierExtension 1..*

* identifier 1..*
  * insert SliceElement( #value, type )
* identifier contains sopInstanceUid 1..1
* identifier[sopInstanceUid] only SopInstanceUidIdentifierEuImaging

* extension[studyUid].value[x] 1..1
* extension[seriesUid].value[x] 1..1
* extension[instance] 1..1
* extension[instance].extension[uid].value[x] 1..1
* extension[instance].extension[subset] 0..0
* extension[instance].extension[imageRegion2D] 0..0
* extension[instance].extension[imageRegion3D] 0..0

{% endif %}
