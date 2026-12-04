# Machine Vision Labs: Noise Analysis, Feature Inspection & 3D Stereo Reconstruction

![MATLAB](https://img.shields.io/badge/MATLAB-Image%20%26%20CV%20Toolbox-orange) ![GigE](https://img.shields.io/badge/Camera-Baumer%20TXG08%20%7C%20ZED%20Mini-blue) ![Vision](https://img.shields.io/badge/Algorithms-Blob%20%7C%20Hough%20%7C%20Harris-green) ![3D](https://img.shields.io/badge/3D%20Vision-Calibration%20%7C%20SGBM%20%7C%20Point%20Cloud-red)

> Three hands-on Computer Vision laboratories completed at **Hochschule Darmstadt** covering **industrial GigE camera characterization, sensor noise modeling & edge filtering** (Baumer TXG08), **automated Euro coin inspection (blob analysis) & geometric metrology (Hough Transform vs. Harris corners)**, and **monocular/stereo calibration, rectification, triangulation, and dense 3D reconstruction** using a **Stereolabs ZED Mini** stereo camera in MATLAB.

## Lab Overview

| Lab | Camera / Setup | Core Methods & Deliverables |
| :--- | :--- | :--- |
| **Lab 1** (`lab01_noise_and_filtering/`) | Baumer TXG08 GigE Camera (1032×776, 4.65 µm pitch, 12 mm lens) | Optical modeling (FOV, aperture angle, DOF), exposure/gain sweeps, frame-subtraction temporal noise profiling, binomial vs. median denoising, and Sobel/Prewitt/Laplacian/Canny edge detection |
| **Lab 2** (`lab02_blob_hough_harris/`) | Industrial CMOS Workstation (Reflected & Transmitted Light) | Otsu binarization, morphological cleanup, 8-connected blob analysis for Euro coin classification, Hough line parameter-space analysis, and Harris vs. Hough chessboard corner metrology |
| **Lab 3** (`lab03_calibration_3d_stereo/`) | Stereolabs ZED Mini Stereo Camera (2208×1242, 63 mm baseline) | Synchronized 20-pair acquisition, monocular & stereo calibration, undistortion, planar world measurement, epipolar rectification, 3D triangulation, and SGBM disparity / point-cloud reconstruction |

---

## Experimental Results

### Lab 1: GigE Camera Characterization, Noise Profiling & Edge Filtering
* **Optical System Characterization (Baumer TXG08, $f = 12\text{ mm}$, $k = 1.4$, working distance $d = 373\text{ mm}$):**
  * **Sensor Geometry:** `1032 × 776 px` at `4.65 µm` pixel pitch (`4.80 × 3.61 mm` chip, `6.0 mm` diagonal).
  * **Field of View & Spatial Resolution:** `149.2 × 112.2 mm` FOV (`22.64° × 17.14°` aperture angles), yielding **`0.144 mm/px`** object-plane resolution.
  * **Depth of Field:** **`12.18 mm`** (`367.01 mm` near to `379.19 mm` far), demonstrating tight focus sensitivity for close-range inspection.
* **Sensor Noise Characterization (`Subtract_two_images.m`, `Noise1_4b_1_4c.m`):**
  * **White-Field Subtraction:** Isolated temporal noise via sequential frame subtraction, measuring an average noise amplitude of **`n = 15.70` gray levels**.
  * **Exposure Sweep (`Gain = 1`, `420–3120 µs`, 20 steps):** Relative noise $n(t)/B(t)$ dropped monotonically from **`0.0471`** at `420 µs` to **`0.0138`** at `3120 µs`.
  * **Constant-Brightness Gain Sweep (Mean Intensity ≈ 128):** Increasing gain from `1` (`1788 µs`) to `5` (`333 µs`) drove noise monotonically from **`2.51`** to **`6.60`** gray levels; across an automated `1–10` gain sweep, relative noise rose from **`0.0191`** to **`0.0752`**.
* **Denoising Filter Benchmark & Edge Detection (`Filter.m`, `Filter2.m`, `EdgeFilters.m`):**

| Filter / Operator | Difference-Image Noise Std | Notes |
| :--- | :---: | :--- |
| **Original (Unfiltered)** | 15.70 | Baseline temporal noise |
| **3×3 Median Filter** | 15.55 | Preserves edges while removing impulse noise |
| **3×3 Binomial Filter** | 15.15 | Mild Gaussian-like smoothing |
| **5×5 Binomial Filter** | 14.94 | Stronger noise suppression with visible blur |
| **7×7 Binomial Filter** | 14.79 | Strongest smoothing, highest detail loss |

  * On `Lena.tif`, **Sobel** and **Prewitt** extracted directional gradients ($G_x, G_y$), **Laplacian** captured omnidirectional second-derivative transitions, and MATLAB's multi-stage **Canny** (`edge()`) delivered the cleanest, most selective edge map.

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

* **Exposure vs. Gain & Illumination First (Lab 1 & Lab 2):** Increasing exposure time at low gain improved SNR by 3.4× (`0.0471` → `0.0138`), whereas raising gain amplified noise linearly (`2.51` → `6.60` gray levels). Switching from reflected to transmitted lighting eliminated metallic coin reflections before any software filtering was needed.
* **Filter & Detector Trade-Offs (Lab 1 & Lab 2):** Larger binomial kernels suppress more noise (`15.70` → `14.79`) at the expense of blurring edges, while median filtering preserves sharp boundaries. Similarly, Hough Transform recovers global lines under noise, whereas Harris corners deliver the sub-pixel repeatability (`±0.18 px`) required for camera calibration.
* **Calibration Precision vs. Correspondence Accuracy (Lab 3):** Sub-pixel stereo calibration (`0.09 px`) and rectification (`< 0.5 px` vertical parallax) enable sub-millimeter planar measurements (`0.85%` error), yet even a small manual correspondence error between left and right stereo clicks propagates into large 3D depth errors during triangulation—underscoring the need for automated feature matching or fiducial markers.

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
git clone [https://github.com/](https://github.com/)AniketSherigar/matlab-machine-vision-3d-stereo.git
```
