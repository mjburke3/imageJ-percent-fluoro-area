# imageJ-percent-fluoro-area

An ImageJ macro that measures the area of a hand-drawn region of interest (ROI) and the percentage of that area occupied by thresholded (stained) pixels. It was used to quantify graft area and myosin-positive (muscle) area in regenerated human muscle grafts.

> **Citation:** Burke MJ, Yue Y, Han J, et al. Manuscript under review.
> **Archived release (DOI):** https://doi.org/10.5281/zenodo.25732501 (v1.0)

## File

| File | Description |
|---|---|
| `Threshold %area of ROI.ijm` | ImageJ macro |

## Requirements

- ImageJ 1.52p (the version in which the macro was developed and run), or Fiji/ImageJ 1.x.

## What it does

1. Converts the open image to 8-bit.
2. Pauses so the user can draw an ROI (in the manuscript, the graft outline drawn with the multi-point tool), then adds it to the ROI Manager.
3. Measures the total ROI area.
4. Opens the Threshold tool and pauses so the user can set the threshold (in the manuscript, on myosin immunofluorescence).
5. Converts the thresholded image to a mask and measures the thresholded area within the ROI only.
6. Prints the thresholded area and its percentage of the ROI area.

## Usage

1. Open a single-channel fluorescence image in ImageJ/Fiji.
2. Run the macro: Plugins → Macros → Run…, then select `Threshold %area of ROI.ijm`.
3. Draw the ROI when prompted and click **OK**.
4. Adjust the threshold when prompted and click **OK**.
5. Results:
   - Results table, row 1: total ROI area.
   - Results table, row 2: thresholded area within the ROI.
   - Log window: thresholded area and percentage.

**Notes:**
- Areas are reported in the image's calibrated units if a scale is set (Analyze → Set Scale), otherwise in pixels.
- The macro reads rows 1 and 2 of the Results table, so clear the Results table and ROI Manager before each image.

## Author

Macro developed by Matthew J. Burke ([ORCID](https://orcid.org/0000-0002-9112-5452); Department of Molecular Microbiology and Immunology, School of Medicine, University of Missouri, Columbia, MO).

## License

MIT License (see `LICENSE`).

## Citation

Burke MJ, Yue Y, Han J, et al. Manuscript under review. This citation will be updated on publication.
