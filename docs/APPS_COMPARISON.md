# Edge 50 Ultra (`ctwo`) Camera Lineup — Port Status, Fixes & Comparison vs. Stock Android 17

This document compares all four camera solutions maintained in this repository against the **stock Motorola Edge 50 Ultra camera (`MotCamera4 v9.1.22.52`, `com.motorola.camera3`) running on locked-bootloader, non-root Android 17 (`SDK 37`)**.

---

## 1. Baseline: Problems & Limits on Stock Edge 50 Ultra (Android 17)

On unmodified `ctwo` firmware (`SM8635` / Snapdragon 8s Gen 3), stock `MotCamera4` (`9.1.22.52`) exhibits four main classes of limitations:

1. **Shutter Latency & Forced Non-ZSL Capture (`iq_config_ctwo` / `mcf_config_ctwo`):**
   - `hdr_off` and `hdr_auto_off` unconditionally override Photo `default_mode` to ArcSoft `RAW_HDR` (`use_zsl: false`).
   - `hal-frame-stack.need-to-lock-ae = true` adds a pre-shutter AE lock cycle across all 8 imagers.
   - `qc_mfnr_settings.default` applies `800 ms` (dark) / `400 ms` (daylight) `shutter_throttle_time`, and `hold-startup-handle-for-algo` preloads large vendor algo handles on startup.
2. **Aggressive ISP / Vendor Post-Processing Artifacts:**
   - Stacked `EDGE_FAST` + `tetras-raw-sr` + `ai-scene-detect` + `beauty-shot-fotonation` (`default-beauty-level > 0`) produce oversharpened daylight wire/foliage halos, waxy indoor skin/textures, and zoom "watercolor" smoothing.
   - No user control over Noise Reduction, Edge sharpening, MFNR, RAW demosaicing, LUT grading, or HDR policy (`REMOVE_HDR_SETTING_UI` is enabled in stock `app_feature_ctwo`).
3. **Locked & Missing Next-Gen Moto Features on `ctwo` Stock:**
   - No Moto Camera 5 (`10.0.x`) / Moto Signature (`10.0.56.80`) UI, **no `libNvLutEffect.so` Signature 3D LUTs** (*Tokyo*, *Bavaria*), **no AI Adaptive Color Watermarks**, no 2x main ISZ quick toggle (`ZOOM_MAIN_2X`), no Single-Camera Optical Portrait (`24/35/50 mm`), no AI Group Shot, and no built-in ISO 21496-1 `Gainmap` Ultra HDR across `HAL_FRAME_STACK`.
   - `DeveloperMenu` (`mDebug`) is forced `false` on production `user` builds.
4. **Hard Non-Root Android 17 (`SDK 37`) Platform Constraints:**
   - Any parallel user-signed camera APK (`untrusted_app_34`) hits:
     - **SELinux denials** on `/dev/adsprpc-smd` (Hexagon CDSP / HTP FastRPC used by `AsTFRawNV`, `Tetras RAW SR`, `ArcOffPP`, `AILS`, `AIIST`) and `ACCESS_CHECKIN`.
     - **Signature-level permission walls** on OEM companion apps that do not exist in `ctwo` stock firmware (notably **`com.motorola.camera.ai.colortone` / `COLOR_TONE_TRAINING_STATE`**) and Meishe V2 `.lic` certificate checks (`MotCamera5 10.0.44.42`).
     - **HAL privapp limits** preventing multicam `LOGICAL_DEPTH` / `LOGICAL_DEPTH3X` binding outside `/product/priv-app` and breaking `resources.arsc` package `0x81` (`feature_adobe_scan`) if stripped by `apktool3`.

---

## 2. Quick Comparison Matrix

| App / Package | Target User / Role | Base Version | Co-installs Side-by-Side | Key Highlights vs. Stock A17 |
|---|---|---|---|---|
| **Stock Camera** (`com.motorola.camera3`) | System fallback | Moto Cam 4 `9.1.22.52` | System app | Stock `LOGICAL_DEPTH` privapp access & OEM check-in; slow `RAW_HDR` defaults & heavy vendor smoothing |
| **[`MotCamera4-Mod`](../scripts/build_clone.mjs)** (`com.motorola.camera3.mod`) | Fast, faithful stock UI clone | Moto Cam 4 `9.1.22.52` | Yes | ZSL `HAL_FRAME_STACK` (`150/100 ms` MFNR throttle, AE lock off, no `tetras-raw-sr`/beauty/preload), offline `MotCamera3AI` `.bin` models, `DeveloperMenu` unlocked |
| **[`MotCamera5-Port`](../scripts/build_motcam5_port.mjs)** (`com.motorola.camera5`) | Maximum IQ, RAW compute & custom optics (`v2.1.1`) | Moto Cam 5 `10.0.44.42` + 23 Java modules | Yes | Adreno 735 GLES 3.2 RAW compute, Universal Ultra HDR `Gainmap` (`2.0-stop` solar) + `Display P3`, `RGBA16F` Linear Bokeh, 13 Live GPU Looks + 5 Bokeh Lenses, Clean RAW Bayer, 8 Profiles, Compass/Solar HUD, fixed Video AE FPS |
| **[`SignaPort`](../scripts/build_signaport.mjs)** (`com.motorola.camera5.signaport`) | Native Motorola Signature UI, LUTs & watermarks (`v0.2.0`) | Moto Signature `10.0.56.80` | Yes | Native **Signature 3D LUTs** (`libNvLutEffect.so`), **AI Adaptive Color Watermarks**, Star Trails, AI Group Shot, Single-Cam `24/35/50 mm` Portrait, HDR10+ / Horizon Lock / AI Audio, Google Lens (`com.google.ar.lens`) |
| **[GCam BSG 9.7](../gcam/README.md)** (`org.codeaurora.snapcam`) | GCam HDR+ / Night Sight | `MGC_9.7.047` + 3 XMLs | Yes | 4-sensor `ctwo` config (`OV50H`/`OV64B`/`S5KJN1`/`S5KJNS`), 4K Video ANR fix (`camcorder.amethyst=false`) |

---

## 3. Detailed App-by-App Breakdown (Ported vs. Not Ported, Fixes & Additions)

### A. `SignaPort v0.2.0` (`com.motorola.camera5.signaport` · Moto Signature `10.0.56.80`)

Built with [`scripts/build_signaport.mjs`](../scripts/build_signaport.mjs) and distributed on the [`signaport-v0.2.0`](https://github.com/nicosilva1986/Edge50ultra-Camera-Port/releases/tag/signaport-v0.2.0) release channel (`feat/signaport-vantage-a17`).

- **What Was Ported from Moto Signature (`10.0.56.80`):**
  - Full parallel Moto Signature UI (`10.0.56.80`), `vendor_ctwo` fused module binding, `feature_adobe_scan` (`0x81`) resources, and `ctwo` SM8635 ArcSoft native libraries (`api-version = 1`, `grf-lib-api-version = 1`).
  - **Signature 3D LUTs (`libNvLutEffect.so`):** *Tokyo Warm*, *Tokyo Editorial*, *Tokyo Cool*, *Tokyo Natural*, and *Bavaria Natural* active in Photo and Video (`VIDEO_FILTERS`).
  - **Signature AI Adaptive Color Watermarks:** Adaptive Color bar, Basic, and Frame watermarks (`WATERMARK_AI_COLOR`, `WATERMARK_DEVICE_NAME_CONFIG`).
  - **Modes & Viewfinder:** Long Exposure (*Traffic Trails* & *Star Trails* via `ARC_LONG_EXPOSURE*`), Single-Camera Optical Bokeh Portrait (`SINGLE_REAR_BOKEH`, `24/35/50 mm` focal presets), AI Group Shot (`AI_GROUP_PHOTO`), Pro mode (`0.5x / 1x / 3x / Macro`), Pantone badge, `ZOOM_MAIN_2X`, `SUPER_ZOOM`, `SMOOTH_ZOOM_JUMP`, `PHOTO_PREVIEW_EIS`, FHD 60 fps / 4K, HDR10+, Horizon Lock, AI Audio, and Autofocus Tracking.
  - **Google Lens launcher:** Rewired to launch `com.google.ar.lens` directly when installed.
- **Stock Android 17 Problems Fixed in `SignaPort`:**
  - Replaced `ctwo`'s old `libNvBeautyEffect.so` (which crashed `MeisheNvPreview` inside `libmcf-jni.so`) with `vantage`'s `libNvLutEffect.so` + Signature `.mslut` presets and `setup_meishe_video_require_non_original_lut`.
  - Fixed `libarcsoft_turbo_hdr_detection_simple_8635.so` `doHDMDInit` NULL dereference by pinning `drsd.motion-detection = false` and `ev-lib-api-version = 1`.
  - Rescued SELinux/CDSP-blocked Night scenes (`RAW_SUPER_NIGHT` / `RAW_SUPER_NIGHT_DEDICATED`) by routing them to Qualcomm **`HAL_FRAME_STACK`** instead of failing inside `AsTFRawNV` (preventing chroma-less RAW outputs and broken LUTs).
  - Applied `HiddenApiBypass`, `startup_skip_kill_apps`, `startup_skip_checkin_ipc`, `Early-Ack Touch AF` (`af_early_ack_*`), and clean `Settings` (removed broken Feedback/Help and non-functional Personal Touch).
- **What Could NOT Be Ported (and Why):**
  - **Personal Touch (*Toque personal* / `AI_PCT_UX_VERSION`):** Requires Motorola's `signature`-protected OEM companion app **`com.motorola.camera.ai.colortone`** (`ModelContentProvider` / `COLOR_TONE_TRAINING_STATE`) to request `"Allow all"` gallery access and execute AI style training/inference. That package does not exist on `ctwo` Android 17 firmware, so the broken menu entry was cleanly removed in `v0.2.0`.
  - **Hexagon CDSP / HTP & Signature-only vendor algos (`AsTFRawNV`, `AILS`, `AIIST`, `ArcOffPP`, `Tetras`, `Jiigan`, `Morpho`, `Beauty Shot`):** Blocked by non-root SELinux (`untrusted_app_34` cannot open `/dev/adsprpc-smd`) or absent on `ctwo`; stripped cleanly from `mcf_config_ctwo` so capture pipelines never stall.
  - **Dual-Camera Hardware Depth (`LOGICAL_DEPTH` / `LOGICAL_DEPTH3X` / `DEPTH_ENABLED`):** Disabled (`disabled_logical_depth`) in favor of `SINGLE_REAR_BOKEH`.
  - **Custom `Edge50Port v2.1.1` Engine:** `SignaPort v0.2.0` intentionally stays close to stock Signature `10.0.56.80` ISP + native LUTs and does not yet include `Edge50Port`'s custom `GpuRawPipeline`, `AppleStyleToneEngine`, or Compass/Solar HUD.

---

### B. `MotCamera5-Port v2.1.1` (`com.motorola.camera5` · Moto Camera 5 `10.0.44.42` + Custom Computational Imaging)

Built with [`scripts/build_motcam5_port.mjs`](../scripts/build_motcam5_port.mjs), [`patches/smali_patches_cam5.json`](../patches/smali_patches_cam5.json) (`67` Smali/XML patches), and [`patches/custom_imaging_java/`](../patches/custom_imaging_java/src/com/motorola/camera/custom/CustomImagingBridge.java) (`23` MIT Java 11 modules).

- **What Was Ported vs. Stock `MotCamera4`:**
  - Moto Camera 5 (`10.0.44.42`) UI, `2x` In-Sensor Zoom toggle (`ZOOM_MAIN_2X`), `VIDEO_HDR10` (`< 60 fps`), `SINGLE_REAR_BOKEH` (`24/35/50 mm`), `AI_GROUP_PHOTO`, `PANTONE` badge, `APP_ACCELERATE`, and `ctwo` SM8635 ArcSoft V1 libs + `0x81` Adobe Scan ARSC merge.
- **Stock Android 17 Problems Fixed:**
  - **Daylight Halos & Zoom Watercolor (`ScenePostProcSelector`, `AppleStyleToneEngine`):** Eliminated `EDGE_FAST` double-sharpening on `1x`/`2x` daylight & `0.5x` (`EDGE_OFF`, edge-span-damped `zsharp=1`), fixed `OV64B` `3x–11.9x` / `12x+` watercolor blur, and kept native `HAL_SUPER_RESOLUTION` intact only in Profile `10` while rescuing CDSP-blocked HTP scenes to `HAL_FRAME_STACK`.
  - **Slow Shutter, Gallery Trap & Touch-AF Delay:** `HAL_FRAME_STACK` ZSL default, `qc_mfnr_settings` `shutter_throttle_time = 0` (`6` frames), `Early-Ack Touch AF` (`~68 ms` faster AF handoff), and off-UI-thread `awaitCameraDataReadyForGallery` + `exit_on_swipe = false` fixing Google Photos thumbnail swipe/zoom locks.
  - **Video Judder, Front `S5KJNS` Dim-Light Blur & Post-Pause Telemetry Loss:** Forced Qualcomm fixed `[30, 30]` / `[60, 60]` / `[120, 120]` / `[240, 240]` AE FPS ranges, `EDGE=0`, FPS-safe NR, 3-frame AWB lock across lens switches, `FrontAfHelper` (12-frame CAF budget + `[<=15, 30]` dim AE FPS cap), and automatic `TelemetryCollector.ensureCameraActive(...)` resume recovery.
  - **Non-Root SecurityExceptions:** Bypassed `killApps`, `CheckinEvent` IPC, `CONTROL_CAMERA` declaration, and ART hidden-API blocks (`HiddenApiBypass` v6.2).
- **New Functionality Added Beyond Stock:**
  - **8 Post-Processing Profiles (`0`, `10`, `1..4`, `8`, `9`):** *Auto (W/O Stock · Clean HAL + LTM)*, *Auto (W/ Stock · Native SuperRes/ISP)*, *Natural ZSL*, *Minimal ISP*, *Detail HDR*, *Pure ISP*, *Clean RAW Bayer (`DNG -> _CLEAN.jpg`)*, and *Disable Post Processing (`MCF Off / Direct HAL`)*.
  - **Full Adreno 735 GLES 3.2 SSBO RAW Compute (`GpuRawPipeline` + `GpuComputeContext` + `MultiFrameRawEngine`):** 4 GLSL ES 3.10 compute shaders (`GUIDE_PYRAMID_CS`, Poisson-Gaussian `RAW_FUSE_CS`, Wronski anisotropic `RAW_ANISO_SR_CS`, 5×5 Malvar–He–Cutler + LSC + `ProPhoto-RGB` linear gamut `RAW_DEMOSAIC_PROPHOTO_CS`), `OV64B` 16 MP (`4624x3468`) ZSL queue, and thermal step-down (`>= 58°C` / bypass `>= 64°C`).
  - **Universal ISO 21496-1 Ultra HDR (`Gainmap`) + `Display P3` (`UltraHdrSynthesizer`, `GainmapJpeg`):** Synthesizes 10-bit Gainmaps across `HAL_FRAME_STACK`, Looks, `2x`, and `CleanRAW`, with `2.0-stop` (`4.0x`) headroom scaling in solar/backlit scenes.
  - **2-Pass Linear `RGBA16F` Portrait Bokeh (`OffscreenBokeh`, `BokehKernel`, `PortraitBokeh`, `SubjectMaskSegmenter`):** Eliminates hair/jaw foreground halos, adds Fast Guided Filter refinement, ToF distance scaling, and optional TFLite GPU segmentation hook.
  - **13 Live GPU Looks + 5 Optical Bokeh Lenses (`EffectsUiController`, `LiveLookPreview`):** *Leica* (Authentic/Vibrant/B&W HC), *Zeiss* (Natural/T\* Textured), *Google HDR+*, *Black Pro-Mist 1/4* (2-scale HDF bloom), *CineStill 800T*, *Fujifilm* (Classic Chrome/Nostalgic Neg.), *Kodak Portra 400*, *Ricoh GR Positive*, *2000s Y2K CCD* + Portrait *Biotar Swirl / Planar / Sonnar Creamy / Anamorphic Oval / Triangular B-Speed*.
  - **Active Hardware Telemetry & Compass/Solar HUD (`TelemetryCollector`, `CompassHudController`, `CompassSolarHelper`):** Live `ams tcs3408` IR-compensated CCT/CRGBW, rear laser ToF (`mm`), `camera-0` thermal readback, IMU gyro integration, offline NOAA/Meeus solar ephemeris, EXIF `ImageDescription` / `GPSImgDirection`, and `.telemetry.json` sidecars.
- **What Could NOT Be Ported (`MotCamera5-Port v2.1.1`):**
  - Stock **Meishe V2 Signature LUTs** (`libNvBeautySdkCoreV2.so` fails OEM certificate `.lic` verification on user-signed APKs — replaced with the 13 custom OpenGL 3D `.clut` Looks), in-app **Google Lens** (`replaced` in viewfinder by the Effects drawer because OEM caller verification fails on user-signed builds), **Personal Touch** (`com.motorola.camera.ai.colortone` absent on `ctwo`), CDSP-restricted HTP AI pipelines, and `LOGICAL_DEPTH` multicam depth sensors.

---

### C. `MotCamera4-Mod` (`com.motorola.camera3.mod` · `MotCamera4 9.1.22.52`)

Built with [`scripts/build_clone.mjs`](../scripts/build_clone.mjs) + [`scripts/generate_mod_configs.mjs`](../scripts/generate_mod_configs.mjs) (`20` Smali patches in [`patches/smali_patches.json`](../patches/smali_patches.json)).

- **Problems Solved vs. Stock `MotCamera4`:**
  - Keeps 100% of the familiar stock Camera 4 UI & dual-camera `ctwo` habits while eliminating shutter lag: switches `hdr_off` / `hdr_auto_off` to **`HAL_FRAME_STACK`** (`use_zsl: true`, `need-to-lock-ae: false`), cuts MFNR `shutter_throttle_time` (`800/400 -> 150/100 ms`), clears 245 MB startup preload (`hold-startup-handle-for-algo = []`), and turns off `tetras-raw-sr`, `ai-scene-detect`, and `beauty-shot-fotonation` (`0`).
  - Bundles all 9 `MotCamera3AI` `.bin` models offline (`LocalAiModelFallback.smali`) so non-system installs never fail `com.motorola.camera3.content.ai` permissions, preserves Adobe Scan (`0x81` ARSC merge), exempts Android 17 hidden APIs (`HiddenApiBypass`), and unlocks **`DeveloperMenu`** (`Debug`).
- **Limits vs. Stock:**
  - `com.motorola.camera3.mod` runs without `/product/priv-app` privileges (same non-root Android 17 constraints on CDSP HTP / OEM check-in); keeps stock Camera 4's UI without Moto Camera 5 / Signature features or `MotCamera5-Port`'s custom Java imaging stack.

---

### D. `GCam BSG 9.7` (`org.codeaurora.snapcam` · `gcam/`)

Tuned XML profiles ([`gcam/README.md`](../gcam/README.md)): `Edge50Ultra_ctwo_Natural.xml`, `Edge50Ultra_ctwo_ActionFast.xml`, and `Edge50Ultra_ctwo_NightDetail.xml`.

- **Problems Solved vs. Stock & Unconfigured GCam:**
  - Configures exact `ctwo` Camera2 physical IDs (`1` `s5kjns`, `2` `ov50h`, `3` `s5kjn1`, `5` `ov64b`), CFA patterns, and white/black levels (`1023`/`64`), plus fixes the deterministic **4K Video mode ANR** on `ctwo` via `camcorder.amethyst=false` and `camcorder.amethyst_opt=false`.
- **Known Limits:**
  - Requires `org.codeaurora.snapcam` package name to expose aux lenses via `persist.vendor.camera.privapp.list`; **"Add Me" (`Agrégame`) blue/red tint** cannot be patched in XML because ARCore `SharedCamera` expects `NV12` while `SM8635` delivers `NV21` (`libpairipcore.so`-protected).
