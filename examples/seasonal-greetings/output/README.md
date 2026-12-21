# One Heart. A Connected Europe.

This folder contains a fictional seasonal imaging-report demonstration for December 2026 and the 2027 outlook.

## Important limitation

The FHIR document uses a wholly fictional `Patient` because FHIR R4 `ImagingStudy.subject` requires a Patient. Neither that placeholder nor the `ImagingStudy` describes a real person, clinical examination, or diagnostic acquisition. This artifact deliberately does **not** claim conformance to the HL7 Europe Imaging Report profiles; it is not clinically valid and must not be used for care.

The R4 FHIR document Bundle is generated from the FSH source under `ig-src/input/fsh/report-example-seasonal-greetings/`. Its Composition follows the section organization of an imaging report: Imaging Study, Order, History, Procedure, Comparison, Findings, Impression, Recommendations, Communication, and Study details. Findings and Impression are represented by `ObservationFindingEuImaging` resources referenced from their sections. The Order, History, Procedure, and Comparison narratives gently parody a project year-in-review using documented 2025 milestones and cross-group discussions; they do not describe real clinical events or comparisons. A synthetic `ImagingStudyEuImaging` includes a Study Instance UID, one series, and two instance identifiers; all are fictional placeholders, and the illustrations are not actual DICOM data. The series has an IG-specific thumbnail extension pointing to two reduced-resolution Binary previews contained in the ImagingStudy. A `ProcedureEuImaging` represents the completed fictional image-generation workflow, not a clinical acquisition. Both supplied full-size PNGs are base64-encoded in FHIR `Binary` resources contained in the Composition and referenced from the final Study details section. Imaging Study includes small previews, while Study details presents the full-size artwork with text above and below each image. The FHIR narratives use single-column tables and block paragraphs to prevent text from wrapping beside images. Publisher-generated PNG files are used for narrative rendering; the supplied artwork files themselves remain unchanged. They are not images produced by an imaging device or diagnostic evidence.

The project-history references are HL7 EU Imaging meeting records dated 21 February, 27 May, 19 August, 28 October, and 16 December 2025.

## Assets

The two supplied PNGs are copied without transformation to `ig-src/input/binaries/`, which is also the Publisher's adjunct-binary source:

| Asset | Dimensions | SHA-256 |
|---|---:|---|
| `seasonal-greetings-banner.png` | 1152 × 768 | `6dad845def8d12253b102e48f2bd7fa2019eae249aec65c0e9cea42114301dad` |
| `seasonal-greetings-connectivity-map.png` | 768 × 768 | `c9797e5312f06492c4077a97057d5ffd23a8d171b7b495a18dec0f090f1f1d33` |
| `seasonal-greetings-chest-xray.png` | 945 × 630 | `99e9fde81bbd36b8ee71016c7e6331b2b2526a9284a4679a02daa2f4a8cd431e` |

These dimensions differ from those stated in the original brief; the supplied files were approved for use as-is. The banner is the first item in the Composition narrative and is shown using display-only cropping; its source file remains unchanged. Logos appear as part of the supplied artwork and do not imply endorsement. The replacement connectivity artwork is conceptual, not an authoritative political map or a statement of EU membership. Reduced-resolution 150-pixel-wide PNG previews are derived from both source images for the ImagingStudy series thumbnail extension (150 × 100 for the chest artwork; 150 × 150 for the map).

## Build and regeneration

From the fork root:

1. Run `./_preprocessMultiVersion.sh 4.0.1`.
2. Run `sushi .` from `igs/imaging-r4/`.
3. Use the generated `Bundle-seasonal-imaging-document.json` as the source for `seasonal-imaging-report-bundle.json` in this folder.
4. Run the FHIR R4 core validation command and the narrative checker recorded in `validation-results.txt`.

The Companion HTML is `seasonal-imaging-report.html`. A PDF is included only if the validation record confirms that an available renderer produced it.

## Credit

Visual in this file was generated with Microsoft Copilot.

The greeting is a personal seasonal message and is not an official HL7, IHE Europe or Philips statement.
