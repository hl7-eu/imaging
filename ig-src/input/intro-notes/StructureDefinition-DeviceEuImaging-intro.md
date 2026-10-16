`DeviceEuImaging` represents diagnostic imaging equipment identified in an EU Imaging Report. It can identify equipment acting as an imaging-study series performer or as the device associated with a radiation-dose observation.

The profile requires `Device.status` and classifies the device as SNOMED CT [`314789007 | Diagnostic imaging equipment |`](https://lookup.snomedbrowser.org/314789007) (`http://snomed.info/sct`). In R4, this classification is represented by the backported `Device.category` extension; in R5, it is represented by the `Device.category` element. `Device.type` is bound extensibly to [DICOM CID 29](https://dicom.nema.org/medical/dicom/current/output/chtml/part16/sect_CID_29.html). The profile's DICOM mapping describes correspondences for device identifiers, software versions, modality/device class, station and model names, UDI, manufacturer, and serial number. These mappings do not make those fields mandatory.

#### Examples

- [CT scanner](Device-CtWorkflowScanner.html): the multi-slice CT scanner that acquired the CT pulmonary angiography (CTPA) study; it is referenced as series performer, procedure device and radiation-dose device.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
