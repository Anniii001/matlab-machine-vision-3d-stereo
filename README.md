# Machine Vision Labs: Noise Analysis, Feature Inspection & 3D Stereo Reconstruction

![MATLAB](https://img.shields.io/badge/MATLAB-Image%20%26%20CV%20Toolbox-orange) ![GigE](https://img.shields.io/badge/Camera-GigE%20%7C%20ZED%20Mini%20Stereo-blue) ![Vision](https://img.shields.io/badge/Algorithms-Blob%20%7C%20Hough%20%7C%20Harris-green) ![3D](https://img.shields.io/badge/3D%20Vision-Calibration%20%7C%20SGBM%20%7C%20Point%20Cloud-red)

> Three hands-on Computer Vision laboratories completed at **Hochschule Darmstadt** covering **industrial GigE camera noise modeling & spatial/edge filtering**, **automated coin inspection (blob analysis) & geometric feature extraction (Hough Transform vs. Harris corners)**, and **monocular/stereo camera calibration, rectification, triangulation, and dense 3D reconstruction** using a **Stereolabs ZED Mini** stereo camera in MATLAB.

## Lab Overview

| Lab | Camera / Setup | Core Methods & Deliverables |
| :--- | :--- | :--- |
| **Lab 1** (`lab01_noise_and_filtering/`) | Baumer / Matrix Vision GigE Industrial Camera | Live GigE acquisition, dark/temporal image subtraction, gain & exposure-time noise characterization, linear/nonlinear denoising filters, and Sobel/Prewitt/Laplacian edge detection |
| **Lab 2** (`lab02_blob_hough_harris/`) | Industrial CMOS Workstation (Reflected & Transmitted Light) | Otsu binarization, morphological cleanup, 8-connected blob analysis for Euro coin classification, Hough line parameter-space analysis, and Harris vs. Hough chessboard corner metrology |
| **Lab 3** (`lab03_calibration_3d_stereo/`) | Stereolabs ZED Mini Stereo Camera (2208×1242, 63 mm baseline) | Synchronized 20-pair acquisition, monocular & stereo calibration, undistortion, planar world measurement, epipolar rectification, 3D triangulation, and SGBM disparity / point-cloud reconstruction |

---

## Experimental Results

### Lab 1: GigE Image Acquisition, Sensor Noise Characterization & Edge Filtering
* **Sensor Noise Profiling (`grabGigE2Noise.m`, `Subtract_two_images.m`, `Noise1_4b_1_4c.m`):** Acquired live GigE frames and isolated temporal sensor noise via frame-to-frame image subtraction and histogram analysis. Characterized how noise intensity scales with camera gain and how relative noise level decreases with longer exposure time $T$.
* **Spatial Denoising & Edge Extraction (`Filter.m`, `Filter2.m`, `EdgeFilters.m`):** Benchmarked noise standard deviation reduction across spatial filters (mean, Gaussian, median) and compared first-order gradient operators (**Sobel**, **Prewitt**) against second-order **Laplacian** and MATLAB `edge()` detectors on industrial test images.

![Lab 1 Filter Noise Comparison](media/lab1_noise_filters.png)
![Lab 1 Edge Detection Comparison](media/lab1_edge_detection.png)

---

### Lab 2: Blob Analysis, Hough Transform & Harris Corner Metrology
* **Euro Coin Inspection (`cv_eit_lab2_blob_analysis.m`):** Compared reflected (top-lit) vs. transmitted (backlit) illumination on Euro coins (`1¢`–`20¢`). Transmitted light produced high-contrast silhouettes free of surface-engraving noise, enabling clean detection of **16–18 coins** with **4 distinct area clusters** and **±2.4% area precision** for automated denomination sorting.
* **Hough Transform Parameter Space (`cv_eit_lab2_harris_and_hough.m`):**
  * **Orientation Sweep (`0°, 30°, 45°, 60°, 90°`):** Each line produced a single accumulator peak with angular accuracy within **±0.5°**.
  * **Parallel Translation (`45°` Left / Centre / Right):** Preserved identical $\theta = 45.0^\circ$ while cleanly separating perpendicular distance $\rho$ (`85.3 px`, `142.7 px`, `198.2 px`; $\Delta\rho \approx 56\text{ px}$).
  * **Square Detection:** Produced 4 sharp orthogonal peaks at $\theta \approx 0^\circ/180^\circ$ and $90^\circ$.
* **Chessboard Calibration Pattern (`9×12` grid, `12 mm` squares):** Benchmarked Harris corners against direct 2×2 Hough line intersections over 5 repeated captures—**Harris delivered 4.4× higher subpixel repeatability** and **5.6× faster execution**:

| Detection Method | Features Detected | Repeatability / Precision | Runtime | Key Strength |
| :--- | :---: | :---: | :---: | :--- |
| **Harris Corner Detector (`detectHarrisFeatures`)** | 85 corners | **±0.18 px** | 0.12 s | Subpixel accuracy for camera calibration |
| **Hough Transform (`hough` / `houghlines`)** | 22 grid lines | ±0.80 px | 0.45 s | Noise-tolerant global line extraction |
| **Direct 2×2 Hough Peak Intersections** | 38 corners | ±0.80 px | 0.67 s | Analytical intersection without `houghlines` |

![Lab 2 Transmitted-Light Coin Blob Analysis](media/lab2_coins_blob_analysis.png)
![Lab 2 Chessboard Hough Line Detection](media/lab2_hough_chessboard.png)

---

### Lab 3: Monocular & Stereo Calibration and 3D Reconstruction (ZED Mini)
* **Single-Camera Calibration (`cv_lab3_single_camera_calibration.m`, 20 poses across `0.4–1.2 m`):**
  * **Intrinsics:** $f_x = 1404.48 \pm 0.63\text{ px}$, $f_y = 1404.25 \pm 0.63\text{ px}$, principal point $(1037.78 \pm 0.44,\; 615.78 \pm 0.40)\text{ px}$ (all sub-pixel uncertainties, < 0.05% focal-length error).
  * **Distortion:** Radial $[-0.1531,\; -0.0358,\; 0.0736]$, Tangential $[-0.0005,\; -0.0006]$; overall mean reprojection error **0.10 px**.
  * **Planar World Metrology (`pointsToWorld`):** Measured a 6-square checkerboard span (`72.00 mm` ground truth) as **72.61 mm** (**0.61 mm** absolute error / **0.85%** relative error).
* **Stereo Calibration, Rectification & 3D Reconstruction (`cv_lab3_stereo_measurements.m`):**
  * **Stereo Calibration (`stereoCameraCalibrator`):** Achieved **0.09–0.10 px** mean reprojection error across 20 synchronized stereo pairs.
  * **Stereo Rectification (`rectifyStereoImages`):** Reduced vertical parallax from **2–8 px** down to **< 0.5 px**, transforming angled epipolar lines into horizontal scanlines for 1D block matching.
  * **Triangulation Sensitivity Test (`triangulate`):** Manual point selection on an `80.00 mm` ruler span yielded `130.34 mm` due to a `96.16 mm` depth mismatch from manual left/right correspondence error—quantifying why automated subpixel matching is critical for stereo metrology.
  * **Dense Stereo Matching (SGBM):** Reconstructed dense disparity maps and 3D point clouds (`reconstructScene`) of textured targets while documenting SGBM failure modes on untextured surfaces, specular reflections, and occlusions.

![Lab 3 Stereo Disparity Map](media/lab3_disparity_map.png)
![Lab 3 Reconstructed 3D Point Cloud](media/lab3_point_cloud.png)

---

## Key Learnings

* **Illumination Is Half the Vision Pipeline (Lab 1 & Lab 2):** Switching from reflected light to transmitted (backlit) illumination eliminated metallic coin reflections and surface embossing noise before a single line of code ran, turning noisy blobs into clean, classifiable silhouettes.
* **Match the Feature Detector to the Metrology Requirement (Lab 2):** Hough Transform excels at recovering global lines under broken edges or noise, whereas Harris corners provide the sub-pixel repeatability (±0.18 px) required for camera calibration.
* **Calibration Precision vs. Correspondence Accuracy (Lab 3):** Sub-pixel stereo calibration (`0.09 px`) and rectification (`< 0.5 px` vertical parallax) enable sub-millimeter planar measurements (`0.85%` error), yet even a small manual correspondence error between left and right stereo clicks causes large 3D depth errors during triangulation—underscoring the need for automated feature matching or fiducial markers.

---

## Repository Structure

```text
├── lab01_noise_and_filtering/      # GigE capture, noise subtraction, denoising & edge scripts
├── lab02_blob_hough_harris/        # Coin blob analysis, Hough & Harris scripts + test patterns
├── lab03_calibration_3d_stereo/    # ZED Mini acquisition, calibration .mat files & stereo scripts
├── media/                          # Key noise, blob, Hough, disparity & 3D point-cloud plots
├── .gitignore
├── LICENSE
└── README.md
```

---

## Prerequisites & How to Run
* **Software:** MATLAB **R2024a** or newer with **Image Processing Toolbox**, **Computer Vision Toolbox**, and **Image Acquisition Toolbox** (for live GigE/ZED capture only).
* **Offline Execution:** Run `cv_eit_lab2_blob_analysis.m` and `cv_eit_lab2_harris_and_hough.m` directly on the included test patterns, or load `cam1_single_calib_task4.mat` and `stereo_calib_task5.mat` in Lab 3 to inspect calibration parameters and stereo geometry without hardware attached.

```bash
git clone [https://github.com/](https://github.com/)Anniii001/matlab-machine-vision-3d-stereo.git
```
