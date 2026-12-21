Profile: ImagingStudyEuImaging
Parent: ImagingStudy
Title: "Imaging Study: Reported Study"
Description: """ 
This profile represents an imaging study instance.
"""
* insert SetFmmAndStatusRule( 1, draft )
* obeys im-imagingstudy-01

// * extension contains $workflow-status-reason-url named status-reason 0..1 

* extension contains AnatomicalRegionExtension named anatomical-region 0..*
* extension[anatomical-region] ^short = "The anatomical regions covered by the study."
* extension[anatomical-region] ^definition = """
The anatomical regions covered by the study, depending on the study there can be zero, one or more regions. 
The regions SHALL overlap with the bodysite references from `ImagingStudy.series.bodySite`.
"""
* extension[anatomical-region] ^requirements = "This field may be present to align with a similar field on the Imaging Manifest."

* identifier
  * insert SliceElement( #profile, system )
* identifier contains studyInstanceUid 0..1
* identifier[studyInstanceUid] only StudyInstanceUidIdentifierEuImaging
* identifier[studyInstanceUid] ^short = "Study Instance UID"
* identifier[studyInstanceUid] ^definition = "The DICOM Study Instance UID. It SHALL be populated whenever it is known, as it is the key used to retrieve the imaging manifest (MADO) and the images."

* subject 1..1
* subject only Reference( $EuPatient or $EuDevice )

// reference to the order that has the Accession Number and including the Accession Number as identifier
* basedOn
  * insert SliceElement( #profile, $this )
* basedOn contains ServiceRequestOrderEuImagingaccession 0..*
* insert BasedOnServiceRequestOrderEuImagingReference( ServiceRequestOrderEuImagingaccession )

// * insert EndpointTypes 

* series
  * extension contains ImagingStudySeriesThumbnail named thumbnail 0..*
  * performer.function from ImagingStudyEuImagingPerformerTypeVS (extensible)
  * performer
    * insert SliceElement( #value, function )
  * performer contains performer 0..1 and device 0..1 and custodian 0..1 and organization 0..1
  * performer[performer]
    * ^short = "The practitioner/device/organization that performed the imaging."
    * ^definition = "The performer of the series. Device or Organization SHALL only be used when a practitioner is not involved in the imaging acquisition or the practitioner is not known."
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#PRF
    * actor only Reference( $EuPractitionerRole or $EuDevice or $EuOrganization )
  * performer[custodian]
    * ^short = "The custodian of the imaging study."
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#CST
    * actor only Reference( $EuOrganization )
  * performer[device]
    * ^short = "The device that did the imaging."
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#DEV
    * actor only Reference( DeviceEuImaging )
  * performer[organization]
    * ^short = "The organization representing the location where the imaging was performed."
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#LOC
    * actor only Reference( $EuOrganization ) 

  // * insert EndpointTypes 

  * instance
    * extension contains 
      ImagingStudyEuImagingInstanceDescription named instance-description 0..1 and
      NumberOfFrames named number-of-frames 0..1

Extension: ImagingStudyEuImagingInstanceDescription
Title: "Extension: Instance Description"
Description: "A description of the instance in an ImagingStudy."
Context: ImagingStudy.series.instance
* insert SetFmmAndStatusRule( 1, draft )
* value[x] only string

Extension: ImagingStudySeriesThumbnail
Id: imagingstudy-series-thumbnail
Title: "Extension: ImagingStudy Series Thumbnail"
Description: "A thumbnail image for an ImagingStudy series, referenced as a contained Binary resource."
Context: ImagingStudy.series
* insert SetFmmAndStatusRule( 1, draft )
* value[x] 1..1
* value[x] only Reference(Binary)

Extension: NumberOfFrames
Title: "Extension: Number of Frames"
Description: "The number of frames in an ImagingStudy instance as required by Xt-EHR logical ImagingStudy logical model."
Context: ImagingStudy.series.instance
* insert SetFmmAndStatusRule( 1, draft )
* value[x] only integer

Invariant: im-imagingstudy-01
Description: "A DICOM instance UID must start with 'urn:oid:'"
Severity: #warning
Expression: "identifier.where(system='urn:dicom:uid').value.startsWith('urn:oid:')"
