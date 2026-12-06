# Edge50ultra-Camera-Port

Clean-room APK patchers, **Moto Camera 5 (`10.0.44.42`)** custom imaging port, **SignaPort (`Moto Signature 10.0.56.80`)** parallel port, **"Fast / Low-AI"** clone builder for **Moto Camera 4 (`9.1.22.52`)**, and tuned **GCam BSG 9.7** XML profiles for the **Motorola Edge 50 Ultra (`ctwo`, Snapdragon 8s Gen 3 / `SM8635`)** — all designed for **locked-bootloader, non-root Android 17 (`SDK 37`)**.

> **Prebuilt APKs (GitHub Releases):**
> - **Main `Edge50Port` channel (`Latest`):** [`MotCamera5-Port-ctwo.apk` (`v2.1.1`) & `MotCamera4-Mod.apk`](https://github.com/nicosilva1986/Edge50ultra-Camera-Port/releases/latest)
> - **Experimental `SignaPort` channel:** [`SignaPort-ctwo.apk` (`signaport-v0.2.0`)](https://github.com/nicosilva1986/Edge50ultra-Camera-Port/releases/tag/signaport-v0.2.0)
>
> **Zero-proprietary-blobs policy:** The Git tree contains **only** original Node.js (ESM) tooling, Smali/XML patches, MIT custom Java imaging modules, third-party Apache-2.0 `AndroidHiddenApiBypass` Smali, GCam XML configs, unit tests, and documentation. You can rebuild every APK from scratch by supplying your own stock `MotCamera4.apk` / `MotCamera3AI.apk` and donor `MotCamera5` APK.

---

## Comparison vs. Stock Edge 50 Ultra (Android 17)

Compared to the stock Edge 50 Ultra camera (`MotCamera4 9.1.22.52`), this repository tackles four root problems on non-root Android 17 — see [`docs/APPS_COMPARISON.md`](docs/APPS_COMPARISON.md) for the full feature-by-feature breakdown:

- **Problems Solved vs. Stock:**
  - **Shutter lag & forced non-ZSL `RAW_HDR`:** Switches `hdr_off` / `hdr_auto_off` to Qualcomm **`HAL_FRAME_STACK`** (`use_zsl: true`, `need-to-lock-ae: false`, MFNR `shutter_throttle_time` reduced `800/400 -> 150/100 ms` or `0`, startup algo preload cleared), and speeds up Touch-AF handoff (`~68 ms` faster via `Early-Ack Touch AF`).
  - **Halos, "watercolor" zoom & AI waxiness:** Eliminates stacked daylight `EDGE_FAST` + `tetras-raw-sr` halos, suppresses `beauty-shot-fotonation` & `ai-scene-detect`, fixes `VideoMode` variable-FPS judder (`EDGE=0`, fixed AE FPS) and front `S5KJNS` dim-light `60 fps` AE lock, and rescues non-root CDSP-blocked RAW scenes to `HAL_FRAME_STACK`.
  - **Gallery review & non-root APK hurdles:** Fixes the Google Photos pending-thumbnail swipe/zoom lock (`awaitCameraDataReadyForGallery` + `exit_on_swipe=false`), embeds `AndroidHiddenApiBypass` v6.2 for Android 17 ART hidden-API access, preserves `0x81` (`feature_adobe_scan`) ARSC resources, and unlocks `DeveloperMenu`.
- **Functionality Ported & Added Beyond Stock:**
  - **From Moto Signature / Cam 5 donors:** Native Signature **3D LUTs** (*Tokyo* / *Bavaria* via `libNvLutEffect.so` in `SignaPort`), **AI Adaptive Color Watermarks**, **Long Exposure** (Traffic/Star Trails), **Single-Camera Optical Bokeh Portrait (`24/35/50 mm`)**, **AI Group Shot**, **2x ISZ toggle**, **Horizon Lock**, **AI Audio**, **HDR10+ video**, and **Autofocus Tracking**.
  - **Custom engineering in `MotCamera5-Port v2.1.1`:** Adreno 735 GLES 3.2 SSBO RAW compute (`Guide`, `Poisson-Gaussian Fusion`, `Anisotropic SR`, `Malvar + ProPhoto-RGB`), universal **ISO 21496-1 Ultra HDR `Gainmap`** (`2.0-stop` solar headroom) + `Display P3`, halo-free 2-pass linear `RGBA16F` Portrait Bokeh + Fast Guided Filter, **13 Live GPU Looks + 5 Optical Bokeh Lenses**, **Clean RAW Bayer (`DNG -> _CLEAN.jpg`)**, **8 live Post-Processing Profiles**, and active **ToF / `tcs3408` CCT / Compass / Solar HUD** telemetry.
- **Hard Non-Root / OEM Boundaries (Could NOT Be Ported):**
  - **Personal Touch (*Toque personal* / `AI_PCT_UX_VERSION`):** Requires Motorola's `signature`-protected companion app `com.motorola.camera.ai.colortone` (`COLOR_TONE_TRAINING_STATE`), absent from `ctwo` stock firmware (removed cleanly in `SignaPort v0.2.0`).
  - **Hexagon CDSP / HTP offline AI pipelines (`AsTFRawNV`, `AILS`, `AIIST`, `ArcOffPP`, `Tetras`, `Jiigan`, `Morpho`):** Blocked without root by SELinux (`/dev/adsprpc-smd`) or absent on `ctwo`.
  - **Dual hardware depth (`LOGICAL_DEPTH` / `LOGICAL_DEPTH3X`):** Unavailable outside `/product/priv-app` without HAL allowlisting; Portrait uses `SINGLE_REAR_BOKEH` (`24/35/50 mm`).
  - **Meishe V2 Signature LUTs & in-app Google Lens inside `MotCamera5-Port 10.0.44.42`:** Fail OEM/Google caller signature checks on user-signed builds (replaced in `MotCamera5-Port` by the 13 custom OpenGL Looks drawer; Google Lens works via `com.google.ar.lens` in `SignaPort v0.2.0`).

---

## What's Inside

1. **SignaPort (`com.motorola.camera5.signaport` `10.0.56.80`, Release `signaport-v0.2.0`)** — [`scripts/build_signaport.mjs`](scripts/build_signaport.mjs)
   - Parallel port of the **Motorola Signature (`vantage`) Moto Camera 5 `10.0.56.80`** app with isolated providers, `vendor_ctwo` fused metadata, `ctwo` SM8635 ArcSoft V1 bindings, `0x81` Adobe Scan ARSC merge, and `HAL_FRAME_STACK` night rescue.
   - Delivers native Signature 3D LUTs (`Tokyo Warm / Editorial / Cool / Natural` & `Bavaria Natural` via `libNvLutEffect.so`), AI Adaptive Color / Basic / Frame watermarks, Long Exposure + Star Trails, Single-Camera `24/35/50 mm` Portrait, AI Group Shot, `0.5x–6x` zoom pills + `2x` ISZ + Smooth Zoom Jump, Preview EIS, FHD 60 fps / 4K, HDR10+, Horizon Lock, AI Audio, Autofocus Tracking, Early-Ack Touch AF, Google Lens (`com.google.ar.lens`), and an isolated `signaport-v*` auto-update checker — with broken *Personal Touch* (`com.motorola.camera.ai.colortone`), CDSP offline algos, and `LOGICAL_DEPTH` cleanly removed.
2. **Moto Camera 5 Port (`com.motorola.camera5` `10.0.44.42`, Mod `v2.1.1`)** — [`scripts/build_motcam5_port.mjs`](scripts/build_motcam5_port.mjs) + [`patches/smali_patches_cam5.json`](patches/smali_patches_cam5.json) + [`patches/custom_imaging_java/`](patches/custom_imaging_java/src/com/motorola/camera/custom/CustomImagingBridge.java)
   - Full computational imaging flagship combining 67 declarative Smali/XML patches and 23 MIT Java 11 modules compiled to `smali_classes2`: fixes `"Use the official app"` (`vendor_ctwo`), fixes the gallery thumbnail `bitmap_view` lock & `exit_on_swipe` trap (`awaitCameraDataReadyForGallery` + `configureGalleryIntent`), rescues Hexagon-HTP RAW scenes (`RAW_HDR`/`RAW_SUPER_NIGHT`/`RAW_SUPER_RESOLUTION`/`MOTION_CAPTURE`) to Qualcomm `HAL_FRAME_STACK` + per-request `is_mfnr_night` + indoor `STATISTICS_SCENE_FLICKER` anti-banding when non-root SELinux denies `/dev/adsprpc-smd`, adds universal ISO 21496-1 Ultra HDR `Gainmap` synthesis (`UltraHdrSynthesizer` + `GainmapJpeg`, up to `2.0-stop` solar headroom) + `Display P3`, replaces the retired viewfinder Google Lens shortcut and broken Meishe V2 LUTs with a **13-Look Live GPU Effects + 5-Lens 2-pass Linear `RGBA16F` Optical Portrait Bokeh drawer** ([`EffectsUiController`](patches/custom_imaging_java/src/com/motorola/camera/custom/EffectsUiController.java) + [`LiveLookPreview`](patches/custom_imaging_java/src/com/motorola/camera/custom/LiveLookPreview.java) + [`PortraitBokeh`](patches/custom_imaging_java/src/com/motorola/camera/custom/PortraitBokeh.java) + Fast Guided Filter + [`SubjectMaskSegmenter`](patches/custom_imaging_java/src/com/motorola/camera/custom/SubjectMaskSegmenter.java) TFLite GPU hook) with 2-scale HDF bloom & `u_EffectsShoulder` parity, **Full Adreno 735 GLES 3.2 Compute RAW Pipeline** ([`GpuRawPipeline`](patches/custom_imaging_java/src/com/motorola/camera/custom/GpuRawPipeline.java) + [`MultiFrameRawEngine`](patches/custom_imaging_java/src/com/motorola/camera/custom/MultiFrameRawEngine.java) + [`GpuComputeContext`](patches/custom_imaging_java/src/com/motorola/camera/custom/GpuComputeContext.java)) with thermal-guarded Profile `0` ZSL RAW10 & `OV64B` 16 MP burst support, **Front `S5KJNS` CAF + dim-light AE FPS cap** ([`FrontAfHelper`](patches/custom_imaging_java/src/com/motorola/camera/custom/FrontAfHelper.java)), **4K60/HFR bitrate, fixed Qualcomm AE FPS, EDGE=OFF / FPS-safe NR & AWB-lock lens-switch stabilization** ([`VideoConfigHelper`](patches/custom_imaging_java/src/com/motorola/camera/custom/VideoConfigHelper.java)), **Calibrated Laser ToF (`mm`) + IR-Compensated `ams tcs3408` Spectral CCT + Compass + Solar Ephemeris HUD & EXIF/telemetry with resume recovery** ([`CompassHudController`](patches/custom_imaging_java/src/com/motorola/camera/custom/CompassHudController.java) + [`TelemetryCollector`](patches/custom_imaging_java/src/com/motorola/camera/custom/TelemetryCollector.java)), clean settings/reset behavior (`!KEEP_LAST_MODE` reset + removal of broken Feedback/Help/Google Lens rows), and 8 live **Post-processing profiles** (`0`, `10`, `1`–`4`, `8`, `9`) under *Settings → Photos*:
     - **`0` Auto (W/O Stock · Clean HAL + LTM, default):** [`ScenePostProcSelector`](patches/custom_imaging_java/src/com/motorola/camera/custom/ScenePostProcSelector.java) + [`AppleStyleToneEngine`](patches/custom_imaging_java/src/com/motorola/camera/custom/AppleStyleToneEngine.java) route `0.5x` UW, `1x`–`2x` (`NR_HIGH_QUALITY + EDGE_OFF` eliminating daylight wire/foliage halos), `3x`–`11.9x` (`NR_HIGH_QUALITY + EDGE_OFF`), `12x–29.9x` (`NR_MINIMAL + EDGE_FAST`), and `30x+` (`NR_FAST + EDGE_OFF`) through `HAL_FRAME_STACK`, with thermal-guarded ZSL RAW10 GPU merge, high-DR LTM gate, backlit tele shadow rescue, clipped-sky shoulder, and edge-span-damped 3×3 acutance (`zsharp=1`).
     - **`10` Auto (W/ Stock · Native SuperRes/ISP):** Preserves stock `ctwo` IQ/MCF routing (`HAL_SUPER_RESOLUTION` at `12x+`, stock JPEG untouched), while rescuing `/dev/adsprpc-smd`-blocked HTP scenes to `HAL_FRAME_STACK + MFNR=1`.
     - **`1..4` Manual ISP / HDR presets:** `Natural ZSL` (`NR=4, Edge=3`), `Minimal ISP` (`NR=3, Edge=0, AIDE=0`), `Detail HDR` (`HAL/RAW MFHDR`, `NR=3, Edge=0`), and `Pure ISP` (`MFNR=0, NR=0, Edge=0, AIDE=0, HDR=0`).
     - **`8` Clean RAW Bayer (DNG -> Clean JPG):** [`CleanBayerRawProcessor`](patches/custom_imaging_java/src/com/motorola/camera/custom/CleanBayerRawProcessor.java) demosaics Pro-mode `RAW10`/`RAW16` buffers (including `OV64B` 16MP `CFA_GBRG`) using 5×5 Malvar–He–Cutler + per-frame `LensShadingMap` corner compensation + ProPhoto-RGB linear highlight roll-off + Ultra HDR `Gainmap` export beside each `.dng`.
     - **`9` Disable Post Processing (MCF Off / Direct HAL):** Bypasses Moto MCF multi-frame reproc and requests single-frame Camera2 `NR=OFF, Edge=OFF, MFNR=0` directly from Qualcomm HAL.
   - *(Note: [`AppleStyleToneEngine`](patches/custom_imaging_java/src/com/motorola/camera/custom/AppleStyleToneEngine.java) also retains internal Oklab profiles `5..7` used programmatically/in unit tests; interactive look styling in Camera UI lives in the Effects drawer's 13 GPU Looks.)*
3. **Moto Camera 4 Clone — "Fast / Low-AI" (`com.motorola.camera3.mod` `9.1.22.52`)** — [`scripts/build_clone.mjs`](scripts/build_clone.mjs) + [`scripts/generate_mod_configs.mjs`](scripts/generate_mod_configs.mjs) (`20` Smali patches in [`patches/smali_patches.json`](patches/smali_patches.json))
   - Routes `hdr_off` / `hdr_auto_off` to Qualcomm **`HAL_FRAME_STACK`** (`use_zsl: true`, `need-to-lock-ae: false`, `shutter_throttle_time` `800/400 -> 150/100 ms`), disables `ai-scene-detect`, `tetras-raw-sr`, `beauty-shot-fotonation` (`level 0`), and 245 MB startup preload, bundles all 9 `MotCamera3AI` `.bin` models offline (`LocalAiModelFallback.smali`), preserves `0x81` Adobe Scan ARSC, unlocks `DeveloperMenu`, and injects `HiddenApiBypass` v6.2.
4. **GCam BSG 9.7 (`org.codeaurora.snapcam`) XML Profiles** — [`gcam/`](gcam/README.md)
   - Three tuned profiles (`Natural`, `ActionFast`, `NightDetail`) for `ctwo`'s 4 sensors (`OV50H`, `OV64B`, `S5KJN1`, `S5KJNS`) with `camcorder.amethyst=false` fixing the 4K Video ANR.

---

## Prerequisites

- **Node.js `>= 24.0.0`** (uses `JSON.rawJSON` and native `node:test`)
- **JDK 21+** (`java`, `javac`, `jar`, `jshell`)
- **External build JARs** placed in `tools/` (or set `APKTOOL_JAR`, `UBER_APK_SIGNER_JAR`, `R8_JAR`):
  - `tools/apktool3.jar` (Apktool `3.0.3+`)
  - `tools/uber-apk-signer.jar` (`1.3.0+`)
  - `tools/r8.jar` (only needed if injecting optional custom Java overlays)

---

## Quick Start

1. **Extract stock files from your Edge 50 Ultra (`adb`):**
   ```bash
   adb pull /product/priv-app/MotCamera4/MotCamera4.apk apks/
   adb pull /product/app/MotCamera3AI/MotCamera3AI.apk apks/
   ```
   Decompile `MotCamera4.apk` into `decompiled/MotCamera4_v3` and copy `assets/*_ctwo` into `configs/`.
2. **Run the unit test suite (runs cleanly with or without extracted blobs):**
   ```bash
   npm test
   ```
3. **Generate "Fast / Low-AI" configs & build `MotCamera4-Mod.apk`:**
   ```bash
   npm run gen:configs
   node scripts/build_clone.mjs \
     --patches patches/smali_patches.json \
     --configs-dir configs_mod \
     --extra-smali patches/hiddenapibypass_smali \
     --extra-smali patches/ai_fallback_smali \
     --bundle-ai-apk apks/MotCamera3AI.apk \
     --merge-arsc-from apks/MotCamera4.apk
   node scripts/verify_apk.mjs --apk dist/MotCamera4-Mod.apk
   ```
4. **Build Moto Camera 5 Port (`MotCamera5-Port-ctwo.apk`):**
   Place a Qualcomm `MotCamera5` (`10.0.44.42`) donor APK in `apks/MotCamera5_roadstr.apk`, decompile it to `decompiled/MotCamera5_roadstr`, then run:
   ```bash
   npm run gen:configs
   npm run build:cam5
   ```
5. **Build SignaPort (`SignaPort-ctwo.apk`):**
   Place the Moto Signature `MotCamera5` (`10.0.56.80`) donor APK in `apks/MotCamera5_vantage_a17.apk`, decompile it to `decompiled/MotCamera5_vantage_a17`, then run:
   ```bash
   npm run gen:configs
   npm run build:signaport
   ```

---

## Documentation

- [**Apps Comparison: Ported vs. Not Ported & Fixes vs. Stock A17**](docs/APPS_COMPARISON.md)
- [Changelog (`SignaPort v0.2.0` & `v1.7.0` – `v2.1.1`)](CHANGELOG.md)
- [Moto Camera 5 optimization investigation](docs/MOTO_CAMERA_5_INVESTIGATION.md) — startup timings, autofocus comparisons and image processing on the v1.0.0 port
- [Deep Quality & Speed Tuning Guide](docs/QUALITY_AND_SPEED_TUNING.md) (including Pantone validation & `HAL_FRAME_STACK` ZSL analysis)
- [Smali & Clone Isolation Audit](docs/SMALI_AUDIT.md)
- [Developer Menu & Tunable Keys](docs/CAMERA_MOD_FEATURES.md)
- [GCam BSG 9.7 Profiles](gcam/README.md)

## License

[MIT](LICENSE) — see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for Apache-2.0 third-party notices.
