# One Heart. A Connected Europe.

This folder contains a fictional seasonal imaging-report demonstration for December 2026 and the 2027 outlook.

## Important limitation

The FHIR document uses a wholly fictional `Patient` because FHIR R4 `ImagingStudy.subject` requires a Patient. Neither that placeholder nor the `ImagingStudy` describes a real person, clinical examination, or diagnostic acquisition. This artifact deliberately does **not** claim conformance to the HL7 Europe Imaging Report profiles; it is not clinically valid and must not be used for care.

The R4 FHIR document Bundle is generated from the FSH source under `ig-src/input/fsh/report-example-seasonal-greetings/`. Its Composition follows the section organization of an imaging report: Imaging Study, Order, History, Procedure, Comparison, Findings, Impression, Recommendations, Communication, and Study details. Findings and Impression are represented by `ObservationFindingEuImaging` resources referenced from their sections. The Order, History, Procedure, and Comparison narratives gently parody a project year-in-review using documented 2025 milestones and cross-group discussions; they do not describe real clinical events or comparisons. A synthetic `ImagingStudyEuImaging` includes a Study Instance UID, one series, and two instance identifiers; all are fictional placeholders, and the illustrations are not actual DICOM data. The series has an IG-specific thumbnail extension pointing to two reduced-resolution Binary previews contained in the ImagingStudy. A `ProcedureEuImaging` represents the completed fictional image-generation workflow, not a clinical acquisition. Both supplied full-size PNGs are base64-encoded in FHIR `Binary` resources contained in the Composition and referenced from the final Study details section. Imaging Study includes small previews, while Study details presents the full-size artwork with text above and below each image. The FHIR narratives use single-column tables and block paragraphs to prevent text from wrapping beside images. Publisher-generated PNG files are used for narrative rendering; the supplied artwork files themselves remain unchanged. They are not images produced by an imaging device or diagnostic evidence.

The specific 2025 project-history references are HL7 EU Imaging meeting records dated 21 February, 27 May, 19 August, 28 October, and 16 December 2025. The 2026 milestones are described in the IG's [current status](../../../ig-src/input/pagecontent/current-status.md), the [Xt-EHR Projectathon information](https://connectathon.ihe-europe.net/xt-ehr-projectathon-2026), and the [Málaga Working Group Meeting programme](https://hl7.eu/wgm/2026-malaga/).

## Assets

The supplied PNGs are copied to `ig-src/input/binaries/`, which is also the Publisher's adjunct-binary source. The signature has been cropped vertically to remove empty space, and the closing card has been cropped to remove the blue area below the artwork; the other supplied PNGs are unchanged.

| Asset | Dimensions | SHA-256 |
|---|---:|---|
| `seasonal-greetings-banner.png` | 1152 × 768 | `5684f7a40e1bb7c08cba42ecc991af2c4d95b558e946dc8cb6b08cf52ea959b0` |
| `seasonal-impression-image.png` | 1152 × 768 | `3dae2fdc9b809ef45fb7e421cbb40dfdd50786f47606cccc03ae9f0408b2accb` |
| `seasonal-closing-card.png` | 1152 × 573 | `7bb7d0d051ac16412e78409de0315b8b15908ec8858de497f0649f15b5dfaf9c` |
| `seasonal-signature.png` | 1152 × 290 | `b29b68e1d2e84819e1e6b81b5db9ef8e64923cba2bf64fde74b06b8843619b64` |
| `seasonal-greetings-connectivity-map.png` | 768 × 768 | `c9797e5312f06492c4077a97057d5ffd23a8d171b7b495a18dec0f090f1f1d33` |
| `seasonal-greetings-chest-xray.png` | 945 × 630 | `99e9fde81bbd36b8ee71016c7e6331b2b2526a9284a4679a02daa2f4a8cd431e` |

The images supplied with the original brief have dimensions different from those stated there. The opening banner is the first item in the Composition narrative and is contained in the Composition. The closing artwork and signature are standalone Binary examples referenced by the published narrative, not contained in the document Bundle. The impression artwork is retained as a PNG source asset but is not displayed in the report or defined as a Binary example. The connectivity artwork is conceptual, not an authoritative political map or a statement of EU membership. Reduced-resolution 150-pixel-wide PNG previews are derived from both study images for the ImagingStudy series thumbnail extension (150 × 100 for the chest artwork; 150 × 150 for the map).

## Build and regeneration

From the fork root:

1. Run `./_preprocessMultiVersion.sh 4.0.1`.
2. Run `sushi .` from `igs/imaging-r4/`.
3. Use the generated `Bundle-seasonal-imaging-document.json` as the source for `seasonal-imaging-report-bundle.json` in this folder.
4. Run the FHIR R4 core validation command and the narrative checker recorded in `validation-results.txt`.

The Companion HTML is `seasonal-imaging-report.html`. The copied Bundle JSON and validation record must be regenerated after source changes; they do not yet include the latest narrative and artwork updates. A PDF is included only if the validation record confirms that an available renderer produced it.

## Credit

Visual in this file was generated with Microsoft Copilot.

The greeting is a personal seasonal message and is not an official HL7, IHE Europe or Philips statement.
