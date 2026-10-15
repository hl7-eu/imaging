CodeSystem: DiagnosticReportSupportingInfoCodeSystem
Id: codesystem-diagnostic-report-support-info
Title: "CodeSystem: Diagnostic Report Support Info Code System"
Description: "Defines codes identifying supporting information about the procedure associated with an imaging report."
* insert SetFmmAndStatusRule( 1, draft )
* ^experimental = false
* ^caseSensitive = true
* ^hierarchyMeaning = #is-a

* #imaging-procedure "Imaging Procedure"
    "The procedure in which the imaging study was performed supportInfo codesCodes to be used in `DiagnosticReport.supportInfo` for imaging reports."

ValueSet: DiagnosticReportSupportingInfoVCodes
Id: valueset-diagnosticreport-report-support-info
Title: "ValueSet: DiagnosticReport supportInfo codes"
Description: "Selects codes identifying supporting information about the procedure associated with an imaging report."
* insert SetFmmAndStatusRule( 1, draft )
* ^experimental = false
* include codes from system DiagnosticReportSupportingInfoCodeSystem

