// Convert image to 8-bit and stack to RGB
run("8-bit");

// Pause the macro and allow the user to define an ROI
roiManager("Show All with labels");
waitForUser("Please define an ROI on the image and press OK to continue.");

// Add the ROI to the ROI manager
roiManager("Add");

// Set measurement options to include all pixels in the ROI
setOption("Limit to Threshold", false);

// Measure area of the ROI only (not whole image)
run("Measure");

// Threshold the whole image
run("Threshold...");

// Pause and allow user input to adjust the threshold
waitForUser("Please adjust the threshold as desired and press OK to continue.");

// Convert threshold to a mask
run("Convert to Mask");

// Select the ROI from the ROI manager
roiManager("Select", 0);

// Set measurement options to include only thresholded pixels in the ROI
setOption("Limit to Threshold", true);

// Measure threshold (masked) area within the ROI only (not whole image)
run("Measure");

// Calculate ROI threshold (mask) area as a percent of the total ROI area
area1 = getResult("Area", 0);  // Total ROI area
area2 = getResult("Area", 1);  // Thresholded ROI area
percentage = 100 * area2 / area1;
print("Thresholded ROI area: " + area2 + " (" + percentage + "%)");
