import { execFileSync, spawnSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {
  mergeMissingArscPackages,
  readZipEntryBytes,
  replaceZipEntryStored,
} from './arsc_merge.mjs';
import { publishSignedApk } from './build_clone.mjs';
import {
  REPO_ROOT,
  resolveBaseDir,
  resolveConfigsDir,
  resolveJava,
  resolveToolJar,
} from './env_paths.mjs';
import { decryptMcf, encryptMcf } from './mcf_crypto.mjs';

const MCF_VANTAGE_KEY = 'zfUiz7BG';

const BASE = resolveBaseDir();
const JAVA = resolveJava();
const JAVA_BIN = path.dirname(JAVA);
const JAVAC = path.join(JAVA_BIN, process.platform === 'win32' ? 'javac.exe' : 'javac');
const JAR = path.join(JAVA_BIN, process.platform === 'win32' ? 'jar.exe' : 'jar');
const R8_JAR = resolveToolJar(null, 'R8_JAR', 'r8.jar');
const APKTOOL = resolveToolJar(null, 'APKTOOL_JAR', 'apktool3.jar');
const SIGNER = resolveToolJar(null, 'UBER_APK_SIGNER_JAR', 'uber-apk-signer.jar');
const ABOUT_OVERLAY = process.env.SIGNAPORT_ABOUT_OVERLAY || path.join(BASE, 'private_signaport_overlay');
const ABOUT_STUBS = process.env.SIGNAPORT_ABOUT_STUBS || path.join(BASE, 'private_mod_overlay', 'stubs');

const SRC5 = process.env.MOTCAM5_VANTAGE_SRC || path.join(BASE, 'decompiled', 'MotCamera5_vantage_a17');
const SRC5_APK = process.env.MOTCAM5_VANTAGE_APK || path.join(BASE, 'apks', 'MotCamera5_vantage_a17.apk');
const SRC4 = process.env.MOTCAM4_SRC || path.join(BASE, 'decompiled', 'MotCamera4_v3');
const CTWO_CFG = resolveConfigsDir(path.join(BASE, 'configs'));
const MOD_CFG = fs.existsSync(path.join(REPO_ROOT, 'configs_mod'))
  ? path.join(REPO_ROOT, 'configs_mod')
  : path.resolve(REPO_ROOT, '..', 'Edge50ultra-Camera-Port', 'configs_mod');
const HIDDEN_API = path.join(REPO_ROOT, 'patches', 'hiddenapibypass_smali');
const PATCHES_CAM5 = path.join(REPO_ROOT, 'patches', 'smali_patches_cam5.json');

const STAGE = path.join(BASE, 'work_signaport');
const OUT_APK = path.join(BASE, 'dist', 'SignaPort-ctwo.apk');

const PKG_ORIG = 'com.motorola.camera5';
const PKG_PORT = 'com.motorola.camera5.signaport';

function runJava(args) {
  const r = spawnSync(JAVA, args, { stdio: 'inherit', windowsHide: true });
  if (r.error) throw r.error;
  if (r.status !== 0) throw new Error(`java exited ${r.status}`);
}

function patchExact(file, find, replace, label) {
  const raw = fs.readFileSync(file, 'utf8');
  const eol = raw.includes('\r\n') ? '\r\n' : '\n';
  const norm = raw.replace(/\r\n/g, '\n');
  const fNorm = find.replace(/\r\n/g, '\n');
  const count = norm.split(fNorm).length - 1;
  if (count !== 1) throw new Error(`patch ${label}: expected 1 match, got ${count} in ${file}`);
  const out = norm.split(fNorm).join(replace.replace(/\r\n/g, '\n')).replace(/\n/g, eol);
  fs.writeFileSync(file, out);
}

function resolveSmaliFile(root, rel) {
  const direct = path.join(root, rel);
  if (fs.existsSync(direct)) return direct;
  if (rel.startsWith('smali/')) {
    const tail = rel.slice('smali/'.length);
    for (const dir of ['smali_classes2', 'smali_classes3', 'smali']) {
      const cand = path.join(root, dir, tail);
      if (fs.existsSync(cand)) return cand;
    }
  }
  throw new Error(`Missing target file for ${rel} in ${root}`);
}

console.log('1. Staging MotCamera5_vantage_a17...');
fs.rmSync(STAGE, { recursive: true, force: true });
fs.cpSync(SRC5, STAGE, { recursive: true });
fs.cpSync(HIDDEN_API, path.join(STAGE, 'smali_classes2'), { recursive: true });

console.log('2. Patching AndroidManifest.xml, providers, and locale labels for SignaPort...');
let manifest = fs.readFileSync(path.join(STAGE, 'AndroidManifest.xml'), 'utf8');
manifest = manifest
  .replace(`package="${PKG_ORIG}"`, `package="${PKG_PORT}"`)
  .replace(
    '<uses-feature android:name="com.motorola.camera5" android:required="true"/>',
    '<uses-feature android:name="com.motorola.camera5" android:required="false"/>',
  )
  .replace(
    /^[ \t]*<permission\b[^>]*android:name="com\.motorola\.camera\.permission\.CONTROL_CAMERA"[^>]*\/>[ \t]*\r?\n/gm,
    '',
  )
  .replace(
    '<uses-library android:name="com.motorola.motosignature" android:required="true"/>',
    '<uses-library android:name="com.motorola.motosignature" android:required="false"/>',
  )
  .replace(
    '<meta-data android:name="com.android.dynamic.apk.fused.modules" android:value="base,feature_adobe_scan,vendor_vantage"/>',
    '<meta-data android:name="com.android.dynamic.apk.fused.modules" android:value="base,feature_adobe_scan,vendor_ctwo"/>',
  )
  .replaceAll(`${PKG_ORIG}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`, `${PKG_PORT}.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION`)
  .replaceAll(`${PKG_ORIG}.FileProvider`, `${PKG_PORT}.FileProvider`)
  .replaceAll(`${PKG_ORIG}.background.provider.`, `${PKG_PORT}.background.provider.`);
fs.writeFileSync(path.join(STAGE, 'AndroidManifest.xml'), manifest);

const providerSmaliFiles = [
  'smali_classes2/com/motorola/camera/background/provider/memory/SharedMemoryContentProvider.smali',
  'smali_classes2/com/motorola/camera/background/provider/memory/MemoryDataContentProvider.smali',
  'smali_classes2/com/motorola/camera/background/provider/FileDataContract.smali',
  'smali_classes2/com/motorola/camera/background/provider/filedatacontract/FileDataContentProvider.smali',
  'smali_classes2/com/motorola/camera/utility/ColorUtil.smali',
  'smali_classes2/com/motorola/camera/detector/results/tidbit/WifiAp.smali',
  'smali_classes2/com/motorola/camera/detector/results/tidbit/Event.smali',
  'smali_classes2/com/motorola/camera/detector/results/tidbit/Contact.smali',
  'smali_classes2/com/motorola/camera/mcf/FilePlaceholder.smali',
  'smali_classes2/com/motorola/camera/ui/widgets/gl/PostCaptureReview.smali',
  'smali_classes2/com/motorola/camera/ui/widgets/gl/PostCapture$$ExternalSyntheticLambda2.smali',
];
for (const rel of providerSmaliFiles) {
  const fp = path.join(STAGE, rel);
  if (!fs.existsSync(fp)) continue;
  let txt = fs.readFileSync(fp, 'utf8');
  txt = txt
    .replaceAll(`${PKG_ORIG}.FileProvider`, `${PKG_PORT}.FileProvider`)
    .replaceAll(`${PKG_ORIG}.background.provider.`, `${PKG_PORT}.background.provider.`);
  fs.writeFileSync(fp, txt);
}

const resDir = path.join(STAGE, 'res');
for (const ent of fs.readdirSync(resDir, { withFileTypes: true })) {
  if (!ent.isDirectory()) continue;
  if (ent.name !== 'values' && !ent.name.startsWith('values-')) continue;
  const sp = path.join(resDir, ent.name, 'strings.xml');
  if (!fs.existsSync(sp)) continue;
  let s = fs.readFileSync(sp, 'utf8');
  s = s
    .replace(
      /(<string\b[^>]*\bname="act_name_camera"[^>]*>)([\s\S]*?)(<\/string>)/g,
      '$1SignaPort$3',
    )
    .replaceAll(`${PKG_ORIG}.provider.photos.specialtype`, `${PKG_PORT}.provider.photos.specialtype`);
  fs.writeFileSync(sp, s);
}

console.log('3. Applying minimal boot Smali patches for ctwo...');
const cam5Patches = JSON.parse(fs.readFileSync(PATCHES_CAM5, 'utf8')).patches;
const bootPatchIds = new Set([
  'bypass_art_hidden_api',
  'google_lens_via_ar_lens',
  'unlock_developer_menu',
  'startup_skip_kill_apps',
  'startup_skip_checkin_ipc',
  'af_early_ack_field',
  'af_early_ack_preserve_one_shot_on_completed',
  'af_early_ack_on_capture_started',
  'settings_remove_feedback_and_help',
  'setup_meishe_video_require_non_original_lut',
]);
// v0.1 boots without the v2.1.1 custom imaging stack, so the hidden-API bootstrap
// must not call CustomImagingBridge.initializeEffects (NoClassDefFoundError otherwise).
const CUSTOM_IMAGING_INIT =
  '\n\n    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->initializeEffects(Landroid/content/Context;)V';
for (const patch of cam5Patches) {
  if (!bootPatchIds.has(patch.id)) continue;
  let replace = patch.replace;
  if (patch.id === 'bypass_art_hidden_api') {
    const norm = replace.replace(/\r\n/g, '\n');
    if (!norm.includes(CUSTOM_IMAGING_INIT)) throw new Error('bypass_art_hidden_api: CustomImagingBridge init line not found');
    replace = norm.replace(CUSTOM_IMAGING_INIT, '');
  }
  patchExact(resolveSmaliFile(STAGE, patch.file), patch.find, replace, patch.id);
}
patchExact(
  path.join(STAGE, 'smali_classes2/com/motorola/camera/Camera.smali'),
  '    const-string v8, "com.motorola.camera5"\n\n    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;\n\n    move-result-object v13\n\n    invoke-virtual {v13, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z',
  '    const-string v8, "com.motorola.camera3"\n\n    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;\n\n    move-result-object v13\n\n    invoke-virtual {v13, v8}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z',
  'camera5_feature_to_camera3_vantage',
);
console.log('   Applied minimal boot patches cleanly.');

console.log('4. Copying ctwo SM8635 native libs not present in MotCamera5_vantage_a17...');
const src4Lib = path.join(SRC4, 'lib', 'arm64-v8a');
const stageLib = path.join(STAGE, 'lib', 'arm64-v8a');
const copiedLibs = [];
for (const name of fs.readdirSync(src4Lib)) {
  const dst = path.join(stageLib, name);
  if (!fs.existsSync(dst)) {
    fs.copyFileSync(path.join(src4Lib, name), dst);
    copiedLibs.push(name);
  }
}
console.log('   copied', copiedLibs.length, 'ctwo libs');

console.log('5. Building ctwo configs adapted to MotCamera5_vantage_a17 schema...');
const assetsDir = path.join(STAGE, 'assets');
const vAssets = path.join(SRC5, 'assets');

const purpleFringeConfig = 'control_param_pfremove_motovelar_c240329_enc.cfg';
fs.mkdirSync(path.join(assetsDir, 'algo_vendor'), { recursive: true });
fs.copyFileSync(
  path.join(SRC4, 'assets', 'algo_vendor', purpleFringeConfig),
  path.join(assetsDir, 'algo_vendor', purpleFringeConfig),
);

const dev4 = JSON.parse(fs.readFileSync(path.join(CTWO_CFG, 'config_devices_ctwo'), 'utf8'));
const dev5 = JSON.parse(fs.readFileSync(path.join(vAssets, 'config_device_vantage'), 'utf8')).vantage;
// ctwo and vantage share the same 11-entry camera-type order, so per-camera arrays line up.
if (JSON.stringify(dev4.ctwo['camera-type']) !== JSON.stringify(dev5['camera-type'])) {
  throw new Error('config_device camera-type order differs between ctwo and vantage');
}
for (const key of [
  'uhdr-camera-mode-configs', 'face-beauty-ui', 'fall-back-config', 'sensors-delay',
  'fast-frame-scenes', 'aisd-scenes', 'auto-macro-configs', 'scene-factory-configs',
  'action-shot-zoom-segments', 'ai-pct-max-concurrent-jobs-by-scene', 'ai-pct-snapshot-min-interval',
]) {
  if (dev5[key] !== undefined && dev4.ctwo[key] === undefined) dev4.ctwo[key] = structuredClone(dev5[key]);
}
// 10.0.56.80 reads ai-camera-configs.<MODE> as { enabled: [...] } instead of a bare array.
for (const [mode, val] of Object.entries(dev4.ctwo['ai-camera-configs'] || {})) {
  if (Array.isArray(val)) dev4.ctwo['ai-camera-configs'][mode] = { enabled: val };
}
dev4.ctwo['customized-hal-zsl-on-modes'] = ['MODE_PHOTO', 'MODE_MOTION_CAPTURE'];
for (const cam of ['BACK_MAIN', 'BACK_TELE', 'ZOOM_BLENDING', 'FRONT_MAIN']) {
  const idx = dev4.ctwo['camera-type']?.indexOf(cam) ?? -1;
  if (idx >= 0 && Array.isArray(dev4.ctwo['hq-preview'])) {
    dev4.ctwo['hq-preview'][idx] = false;
  }
}
if (Array.isArray(dev4.ctwo['disable-app-zsl-on-scenes'])) {
  dev4.ctwo['disable-app-zsl-on-scenes'] = [
    'RAW_HDR',
    'RAW_SUPER_NIGHT',
    'RAW_SUPER_RESOLUTION',
    'SUPER_RESOLUTION_HDR',
  ];
}
if (dev4.ctwo['in-sensor-crop-logic']?.['in-sensor-crop-back-main-overrides']) {
  dev4.ctwo['in-sensor-crop-logic']['in-sensor-crop-back-main-overrides']['in-sensor-crop-lux-idx-threshold'] = [380, 410];
}
if (dev4.ctwo['in-sensor-crop-logic']?.['in-sensor-crop-back-tele-overrides']) {
  dev4.ctwo['in-sensor-crop-logic']['in-sensor-crop-back-tele-overrides']['in-sensor-crop-lux-idx-threshold'] = [250, 280];
}
if (dev4.ctwo['remosaic-config']) {
  dev4.ctwo['remosaic-config']['to-high-res-rg-threshold'] = [0.05];
}
dev4.ctwo['portrait-lens'] = {
  'camera-type': ['BACK_MAIN', 'BACK_MAIN', 'BACK_MAIN', ''],
  'zoom-value': [1, 1.5, 2, 0],
  'blur-level': [3, 3, 3, 0],
};
if (Array.isArray(dev4.ctwo['camera-type']) && Array.isArray(dev4.ctwo['camera-mapping'])) {
  for (const depthType of ['LOGICAL_DEPTH', 'LOGICAL_DEPTH3X']) {
    const dIdx = dev4.ctwo['camera-type'].indexOf(depthType);
    if (dIdx >= 0 && dev4.ctwo['camera-mapping'][dIdx]) {
      dev4.ctwo['camera-mapping'][dIdx]['sensor-name'] = ['disabled_logical_depth'];
      dev4.ctwo['camera-mapping'][dIdx]['sensor-name-override'] = ['disabled_logical_depth'];
    }
  }
}
fs.writeFileSync(path.join(assetsDir, 'config_device_ctwo'), JSON.stringify(dev4));
fs.copyFileSync(path.join(CTWO_CFG, 'cms_config_ctwo'), path.join(assetsDir, 'cms_config_ctwo'));

// New app_feature schema in 10.0.56.80: { d: "ctwo", fs: [...] }
const feat4 = JSON.parse(fs.readFileSync(path.join(CTWO_CFG, 'app_feature_ctwo'), 'utf8'));
feat4.fs = feat4.fs.filter(
  (x) =>
    x.f !== 'REMOVE_HDR_SETTING_UI'
    && x.f !== 'SET_EXTRA_FREE_REPEATEDLY'
    && x.f !== 'DEPTH_ENABLED',
);
const featNames = new Set(feat4.fs.map((x) => x.f));
for (const extra of [
  { f: 'BG_SERVICE_PROCESSING_SAME_PROCESS' },
  { f: 'PANTONE' },
  { f: 'SINGLE_REAR_BOKEH' },
  { f: 'VIDEO_FILTERS', value: '1920' },
  { f: 'ZOOM_MAIN_2X' },
  { f: 'AI_GROUP_PHOTO' },
  // Safe Signature features (AI_PCT_UX_VERSION excluded: Moto ColorTone companion APK is absent on ctwo)
  { f: 'WATERMARK_AI_COLOR' },
  { f: 'WATERMARK_DEVICE_NAME_CONFIG', array: ['ROW', 'device_vantage_row'] },
  { f: 'PHOTO_PREVIEW_EIS' },
  { f: 'SUPER_ZOOM' },
  { f: 'SUPER_ZOOM_ASSISTANT_WINDOW', value: '0.05' },
  { f: 'SUPER_NIGHT_SAT' },
  { f: 'SUPER_PORTRAIT' },
  { f: 'ARC_LONG_EXPOSURE' },
  { f: 'ARC_LONG_EXPOSURE_STAR_TRAILS' },
  { f: 'SMOOTH_ZOOM_JUMP' },
]) {
  if (!featNames.has(extra.f)) feat4.fs.push(extra);
}
fs.writeFileSync(path.join(assetsDir, 'app_feature_ctwo'), JSON.stringify({ d: 'ctwo', fs: feat4.fs }));

const iqSource = fs.existsSync(path.join(MOD_CFG, 'iq_config_ctwo'))
  ? path.join(MOD_CFG, 'iq_config_ctwo')
  : path.join(CTWO_CFG, 'iq_config_ctwo');
console.log('   iq_config_ctwo source:', iqSource);
const iq4 = JSON.parse(fs.readFileSync(iqSource, 'utf8'));
const iq5 = JSON.parse(fs.readFileSync(path.join(vAssets, 'iq_config_vantage'), 'utf8')).vantage;
delete iq4.ctwo.uhdr_settings;
iq4.ctwo.uhdr_settings_advanced = iq5.uhdr_settings_advanced;
for (const camObj of Object.values(iq4.ctwo.scene_selection_advanced_overrides || {})) {
  if (camObj?.default_mode && !camObj.default_mode.hdr_on && !camObj.default_mode.hdr_default
      && camObj.default_mode.hdr_auto_on) {
    camObj.default_mode.hdr_on = structuredClone(camObj.default_mode.hdr_auto_on);
  }
  const aur = camObj?.auto_ultra_resolution;
  if (aur) {
    const def = aur.hdr_default || aur.hdr_off || aur.hdr_auto_off;
    if (Array.isArray(def)) {
      const cleanDef = def.map((row) => ({ ...row, override_scene: 'HAL_FRAME_STACK' }));
      aur.hdr_default = structuredClone(cleanDef);
      aur.hdr_off ??= structuredClone(cleanDef);
      aur.hdr_auto_off ??= structuredClone(cleanDef);
      aur.hdr_auto_on = structuredClone(cleanDef);
      aur.hdr_on ??= structuredClone(cleanDef);
    }
  }
}
const singleBokehRow = [{ zoom_range: [0, -1], lux_range: [0.0, -1.0], override_scene: 'RAW_HDR' }];
for (const camKey of ['BACK_MAIN', 'FRONT_MAIN']) {
  const camObj = iq4.ctwo.scene_selection_advanced_overrides?.[camKey];
  if (!camObj) continue;
  const sb = camObj.single_bokeh || {};
  for (const hdrKey of ['hdr_off', 'hdr_auto_off', 'hdr_auto_on', 'hdr_on']) {
    if (!Array.isArray(sb[hdrKey]) || sb[hdrKey][0]?.override_scene === 'HAL_FRAME_STACK') {
      sb[hdrKey] = structuredClone(singleBokehRow);
    }
  }
  camObj.single_bokeh = sb;
}
if (Array.isArray(iq4.ctwo.qc_mfnr_settings?.default)) {
  for (const row of iq4.ctwo.qc_mfnr_settings.default) {
    row.number_of_frames = 6;
    row.mfnr_burst_mode_enable = false;
    row.shutter_throttle_time = 0;
  }
}
// Scene names must be Mcf.SceneMode constants of this build; IqConfigManager.slurpScenes
// calls SceneMode.valueOf and an unknown name kills SettingsManager at cold start.
const sceneEnumFile = path.join(SRC5, 'smali_classes2', 'com', 'motorola', 'camera', 'mcf', 'Mcf$SceneMode.smali');
const validScenes = new Set(
  [...fs.readFileSync(sceneEnumFile, 'utf8').matchAll(/^\.field public static final enum (\w+):/gm)].map((m) => m[1]),
);
if (validScenes.size === 0) throw new Error(`no SceneMode constants found in ${sceneEnumFile}`);
const SCENE_RENAMES = {
  MOTION_CAPTURE: 'RAW_MOTION_CAPTURE',
  // AsTFRawNV requires signed HTP CDSP access denied to untrusted_app_34, leaving RAW buffers
  // without chroma (breaking LUTs and Stage-2 JPEG encoding). Route night/dark scenes to HAL_FRAME_STACK.
  RAW_SUPER_NIGHT: 'HAL_FRAME_STACK',
  RAW_SUPER_NIGHT_DEDICATED: 'HAL_FRAME_STACK',
};
const renamedScenes = [];
const fixScenes = (node, p) => {
  if (Array.isArray(node)) { node.forEach((e, i) => fixScenes(e, `${p}[${i}]`)); return; }
  if (!node || typeof node !== 'object') return;
  for (const [k, v] of Object.entries(node)) {
    if (k === 'override_scene' && typeof v === 'string' && (!validScenes.has(v) || SCENE_RENAMES[v])) {
      const to = SCENE_RENAMES[v];
      if (!to || !validScenes.has(to)) throw new Error(`iq_config: unknown scene ${v} at ${p}.${k} with no valid rename`);
      node[k] = to;
      renamedScenes.push(`${p}: ${v}->${to}`);
    } else {
      fixScenes(v, `${p}.${k}`);
    }
  }
};
fixScenes(iq4.ctwo, 'ctwo');
console.log(`   iq scenes renamed (${renamedScenes.length}):`, renamedScenes.join(' | ') || '(none)');
fs.writeFileSync(path.join(assetsDir, 'iq_config_ctwo'), JSON.stringify(iq4));

const mcfSource = fs.existsSync(path.join(MOD_CFG, 'mcf_config_ctwo'))
  ? path.join(MOD_CFG, 'mcf_config_ctwo')
  : path.join(CTWO_CFG, 'mcf_config_ctwo');
console.log('   mcf_config_ctwo source:', mcfSource);
const mcf4 = JSON.parse(decryptMcf(fs.readFileSync(mcfSource)).toString('utf8'));
const stockMcf4 = JSON.parse(decryptMcf(fs.readFileSync(path.join(CTWO_CFG, 'mcf_config_ctwo'))).toString('utf8')).ctwo;
const mcf5 = JSON.parse(decryptMcf(fs.readFileSync(path.join(vAssets, 'mcf_config_vantage')), MCF_VANTAGE_KEY).toString('utf8')).vantage;
const N = mcf4.ctwo.imagers.length;
if (N !== mcf5.imagers.length) throw new Error(`imager count differs: ctwo=${N} vantage=${mcf5.imagers.length}`);
const rep = (val) => Array.from({ length: N }, () => structuredClone(val));
// Add every section and nested key the 10.0.56.80 parser expects, keeping ctwo values
// (SM8635 lib names, tuning) wherever ctwo already defines them.
const mergeMissingDeep = (dst, tpl) => {
  if (!dst || !tpl || typeof dst !== 'object' || typeof tpl !== 'object' || Array.isArray(dst) || Array.isArray(tpl)) return;
  for (const [k, v] of Object.entries(tpl)) {
    if (!(k in dst)) {
      dst[k] = structuredClone(v);
    } else if (Array.isArray(dst[k]) && Array.isArray(v) && v.length && typeof v[0] === 'object' && !Array.isArray(v[0])) {
      for (const elem of dst[k]) if (elem && typeof elem === 'object' && !Array.isArray(elem)) mergeMissingDeep(elem, v[0]);
    } else if (dst[k] && typeof dst[k] === 'object' && !Array.isArray(dst[k]) && v && typeof v === 'object' && !Array.isArray(v)) {
      mergeMissingDeep(dst[k], v);
    }
  }
};
for (const [sec, val] of Object.entries(mcf5)) {
  if (['state-machine-to-algorithms-map', 'imagers', 'camera-type', 'camera-ids'].includes(sec)) continue;
  if (!(sec in mcf4.ctwo)) mcf4.ctwo[sec] = structuredClone(val);
  else mergeMissingDeep(mcf4.ctwo[sec], val);
}
// Shape changes in 10.0.56.80: scalar lib names became per-imager arrays.
const drsd = mcf4.ctwo['arcsoft-tf-drsd'];
if (drsd && typeof drsd['hdrd-lib-name'] === 'string' && Array.isArray(mcf5['arcsoft-tf-drsd']?.['hdrd-lib-name'])) {
  drsd['hdrd-lib-name'] = rep(drsd['hdrd-lib-name']);
}
// SM8635 ArcSoft libs (copied from ctwo Camera4) export the V1 APIs.
if (mcf4.ctwo['arcsoft-turbo-fusion-motion-capture']) {
  mcf4.ctwo['arcsoft-turbo-fusion-motion-capture']['grf-lib-name'] = 'libarcsoft_turbo_raw_grf_8635.so';
}
for (const sec of ['arcsoft-turbo-fusion-raw-nv', 'arcsoft-turbo-fusion-raw-hdr', 'arcsoft-turbo-fusion-motion-capture']) {
  if (mcf4.ctwo[sec]) {
    mcf4.ctwo[sec]['api-version'] = rep(1);
    mcf4.ctwo[sec]['grf-lib-api-version'] = 1;
  }
}
for (const sec of ['arcsoft-turbo-fusion-raw-hdr', 'arcsoft-turbo-fusion-raw-nv']) {
  if (mcf4.ctwo[sec]) {
    mcf4.ctwo[sec]['pdc-lib-name'] = rep('libarcsoft_portrait_distortion_correction.so');
  }
}
if (drsd) {
  drsd['ev-lib-api-version'] = 1;
  // libarcsoft_turbo_hdr_detection_simple_8635.so only exports ARC_HDRD_* (no ARC_HDMD_*),
  // so motion-detection:true causes Mcf_ArcsoftTfDRSDWrapper::doHDMDInit to dereference NULL.
  drsd['motion-detection'] = false;
}
// Use vantage's libNvLutEffect.so + new Signature msluts; ctwo's old libNvBeautyEffect.so crashes MeisheNvPreview in libmcf-jni.so.
if (mcf5['meishe-effects']) {
  mcf4.ctwo['meishe-effects'] = structuredClone(mcf5['meishe-effects']);
}
for (const disabledSec of [
  'arcsoft-moondetect',
  'meishe-beauty-shot-capture',
  'meishe-beauty-shot-preview',
  'arcsoft-tf-raw-sr',
  'tetras-raw-sr',
  'ai-scene-detect',
  'moto-flicker-detect',
  'bst-hdr4',
  'jiigan-raw-super-resolution',
  'jiigan-raw-sn',
  'jg-flicker-detect',
  'jiigan-motion-capture',
  'as-gesture-detect',
  'postview-arcsoft-offline-postproc',
  'postview-AR-distortion-correction',
  'as-banding-detect',
  'arcsoft-miniature-bokeh',
  'arcsoft-turbo-fusion-raw-nv',
]) {
  if (mcf4.ctwo[disabledSec] && typeof mcf4.ctwo[disabledSec] === 'object') {
    mcf4.ctwo[disabledSec].enable = rep(false);
  }
}
if (mcf4.ctwo['arcsoft-turbo-fusion-raw-nv']) {
  mcf4.ctwo['arcsoft-turbo-fusion-raw-nv']['support-auto-mode'] = rep(false);
  mcf4.ctwo['arcsoft-turbo-fusion-raw-nv']['support-dedicated-mode'] = rep(false);
}
if (mcf4.ctwo['state-machine']?.['turbo-fusion-raw-nv']) {
  mcf4.ctwo['state-machine']['turbo-fusion-raw-nv'].enable = rep(false);
}
if (mcf4.ctwo['beauty-shot-fotonation']) {
  mcf4.ctwo['beauty-shot-fotonation'].enable = rep(false);
  mcf4.ctwo['beauty-shot-fotonation']['default-beauty-level'] = 0;
}
if (mcf4.ctwo['state-machine']?.['hal-frame-stack']) {
  mcf4.ctwo['state-machine']['hal-frame-stack']['need-to-lock-ae'] = rep(false);
  mcf4.ctwo['state-machine']['hal-frame-stack']['streaming-cache-enable'] = rep(true);
}
if (Array.isArray(mcf4.ctwo['fullframe-config']?.color?.skipPattern)) {
  const sp = mcf4.ctwo['fullframe-config'].color.skipPattern;
  if (sp.length > 0) sp[0] = 'skip-1';
  if (sp.length > 3) sp[3] = 'skip-1';
}
if (mcf4.ctwo['fast-init']?.['hold-startup-handle-for-algo']) {
  mcf4.ctwo['fast-init']['hold-startup-handle-for-algo'].algorithms = rep([]);
}
if (mcf4.ctwo['state-machine']?.['raw-super-resolution']) {
  mcf4.ctwo['state-machine']['raw-super-resolution'].enable = rep(false);
}
if (mcf4.ctwo['state-machine']?.['hal-super-resolution'] && stockMcf4['state-machine']?.['hal-super-resolution']?.enable) {
  mcf4.ctwo['state-machine']['hal-super-resolution'].enable = structuredClone(stockMcf4['state-machine']['hal-super-resolution'].enable);
}
if (stockMcf4['scene-classifer']?.['super-resolution']) {
  mcf4.ctwo['scene-classifer']['super-resolution'] = structuredClone(stockMcf4['scene-classifer']['super-resolution']);
}
if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-preview']?.enable)) {
  mcf4.ctwo['arcsoft-sfbokeh-preview'].enable[0] = true;
}
if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-preview']?.['low-light-lux'])) {
  mcf4.ctwo['arcsoft-sfbokeh-preview']['low-light-lux'][0] = 0.2;
  mcf4.ctwo['arcsoft-sfbokeh-preview']['low-light-lux'][1] = 0.2;
}
if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-preview']?.['face-detection-optional'])) {
  mcf4.ctwo['arcsoft-sfbokeh-preview']['face-detection-optional'][0] = true;
  mcf4.ctwo['arcsoft-sfbokeh-preview']['face-detection-optional'][1] = true;
}
if (mcf4.ctwo['arcsoft-sfbokeh-capture']) {
  if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-capture'].enable)) mcf4.ctwo['arcsoft-sfbokeh-capture'].enable[0] = true;
  if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-capture']['generate-depthmap'])) mcf4.ctwo['arcsoft-sfbokeh-capture']['generate-depthmap'][0] = true;
  if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-capture']['ptFocus-override'])) mcf4.ctwo['arcsoft-sfbokeh-capture']['ptFocus-override'][0] = true;
  if (Array.isArray(mcf4.ctwo['arcsoft-sfbokeh-capture']['face-detection-optional'])) {
    mcf4.ctwo['arcsoft-sfbokeh-capture']['face-detection-optional'][0] = true;
    mcf4.ctwo['arcsoft-sfbokeh-capture']['face-detection-optional'][1] = true;
  }
}
if (mcf4.ctwo['state-machine']?.['hal-frame-stack'] && !mcf4.ctwo['state-machine']['hal-frame-stack-sf-bokeh']) {
  mcf4.ctwo['state-machine']['hal-frame-stack-sf-bokeh'] = {
    ...structuredClone(mcf4.ctwo['state-machine']['hal-frame-stack']),
    enable: rep(true),
  };
}
// Keep only state machines and algorithms this libmcf build knows (taken from the vantage map),
// stripping OEM/SELinux-blocked algs such as ArcOffPP so fallback capture never aborts.
const vMap = mcf5['state-machine-to-algorithms-map'] || {};
const knownSMs = new Set(Object.keys(vMap));
const knownAlgs = new Set(Object.values(vMap).flat());
const removedSMs = new Set([
  'MCF_AL_SUPER_RESOLUTION_STATE_MACHINE',
  'MCF_BLUR_STATE_MACHINE',
  'MCF_HAL_FRAME_STACK_AILS_STATE_MACHINE',
  'MCF_HDR_ADVANCED_AILS_STATE_MACHINE',
  'MCF_HAL_FRAME_STACK_AIIST_STATE_MACHINE',
  'MCF_HDR_ADVANCED_AIIST_STATE_MACHINE',
  'MCF_AL_SUPER_RESOLUTION_HDR_STATE_MACHINE',
  'MCF_MOTION_CAPTURE_STATE_MACHINE',
]);
const removedAlgs = new Set([
  'MCF_ARCSOFT_OFFLINE_POSTPROC_ALG',
  'MCF_ML_MODEL_CUD',
  'MCF_MORPHO_IMAGE_REFINER_HDR_ALG',
  'MCF_MORPHO_IMAGE_REFINER_HDR_ADVANCED_ALG',
  'MCF_MORPHO_IMAGE_REFINER_LL_ALG',
  'MCF_MORPHO_SUPERRESOLUTION_CAPTURE_ALG',
  'MCF_MORPHO_HDSUPERRESOLUTION_CAPTURE_ALG',
  'MCF_AILS_CAPTURE_ALG',
  'MCF_ARCSOFT_LL_AI_PORTRAIT_CAPTURE_ALG',
  'MCF_AL_SUPERRESOLUTION_CAPTURE_ALG',
  'MCF_AL_SUPER_RESOLUTION_AS_HDR_CAPTURE_ALG',
  'MCF_AL_SUPER_RESOLUTION_BST_HDR_CAPTURE_ALG',
  'MCF_TETRAS_SUPERRESOLUTION_CAPTURE_ALG',
  'MCF_TETRAS_SUPER_RESOLUTION_BST_HDR_CAPTURE_ALG',
  'MCF_TETRAS_SENSEPR_CAPTURE_ALG',
  'MCF_FOTONATION_BEAUTY_CAPTURE_ALG',
  'MCF_MOT_TEST_BLUR_CAPTURE_ALG',
  'MCF_MOT_IMAGE_STABILIZATION_ALG',
]);
const cleanMap = {};
const droppedSMs = [];
const droppedAlgs = new Set();
for (const [sm, algs] of Object.entries(mcf4.ctwo['state-machine-to-algorithms-map'] || {})) {
  if (!knownSMs.has(sm) || removedSMs.has(sm)) { droppedSMs.push(sm); continue; }
  cleanMap[sm] = algs.filter((a) => (knownAlgs.has(a) && !removedAlgs.has(a) ? true : (droppedAlgs.add(a), false)));
}
for (const [sm, algs] of Object.entries(vMap)) {
  if (!removedSMs.has(sm) && !(sm in cleanMap)) {
    cleanMap[sm] = algs.filter((a) => !removedAlgs.has(a));
  }
}
for (const uhdrSm of [
  'MCF_RAW_HDR_STATE_MACHINE',
  'MCF_RAW_SUPER_RESOLUTION_STATE_MACHINE',
  'MCF_AS_TF_RAW_NV_STATE_MACHINE',
  'MCF_HAL_FRAME_STACK_SF_BOKEH_STATE_MACHINE',
]) {
  const list = cleanMap[uhdrSm];
  if (Array.isArray(list) && knownAlgs.has('MCF_UHDR_ALG') && !list.includes('MCF_UHDR_ALG')) {
    const idx = list.indexOf('MCF_MEISHE_NV_EFFECTS_CAPTURE_ALG');
    if (idx >= 0) list.splice(idx, 0, 'MCF_UHDR_ALG');
    else list.push('MCF_UHDR_ALG');
  }
}
cleanMap.MCF_HAL_FRAME_STACK_STATE_MACHINE = [
  'MCF_BST_PURPLE_FRINGE_CAPTURE_ALG',
  'MCF_ARCSOFT_DISTORTION_CORREC_CAPTURE_ALG',
  ...(knownAlgs.has('MCF_UHDR_ALG') ? ['MCF_UHDR_ALG'] : []),
  'MCF_MEISHE_NV_EFFECTS_CAPTURE_ALG',
  'MCF_MOT_COMPOSITION_ALG',
].filter((a) => knownAlgs.has(a));
mcf4.ctwo['state-machine-to-algorithms-map'] = cleanMap;
console.log('   MCF dropped state machines:', droppedSMs.join(', ') || '(none)');
console.log('   MCF dropped algorithms:', [...droppedAlgs].join(', ') || '(none)');
fs.copyFileSync(
  path.join(assetsDir, 'uhdr', 'gainmap_tuning_vantage.json'),
  path.join(assetsDir, 'uhdr', 'gainmap_tuning_ctwo.json'),
);
fs.writeFileSync(
  path.join(assetsDir, 'mcf_config_ctwo'),
  encryptMcf(Buffer.from(JSON.stringify(mcf4), 'utf8'), MCF_VANTAGE_KEY),
);

if (fs.existsSync(ABOUT_OVERLAY) && fs.existsSync(ABOUT_STUBS)) {
  console.log('5b. Compiling & injecting About SignaPort + Auto-Update overlay...');
  const collectJava = (dir, acc = []) => {
    for (const ent of fs.readdirSync(dir, { withFileTypes: true })) {
      const full = path.join(dir, ent.name);
      if (ent.isDirectory()) collectJava(full, acc);
      else if (ent.name.endsWith('.java')) acc.push(full);
    }
    return acc;
  };
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'signaport-about-'));
  try {
    const cStub = path.join(tmp, 'stubs');
    const cSrc = path.join(tmp, 'src');
    const dexOut = path.join(tmp, 'dex');
    const apkOut = path.join(tmp, 'decoded');
    fs.mkdirSync(cStub, { recursive: true });
    fs.mkdirSync(cSrc, { recursive: true });
    fs.mkdirSync(dexOut, { recursive: true });

    const stubFiles = collectJava(ABOUT_STUBS);
    const srcFiles = collectJava(path.join(ABOUT_OVERLAY, 'src'));
    execFileSync(JAVAC, ['--release', '11', '-d', cStub, ...stubFiles], { stdio: 'inherit', windowsHide: true });
    execFileSync(JAVAC, ['--release', '11', '-cp', cStub, '-d', cSrc, ...srcFiles], { stdio: 'inherit', windowsHide: true });

    const classes = [];
    const walkClass = (d) => {
      for (const e of fs.readdirSync(d, { withFileTypes: true })) {
        const f = path.join(d, e.name);
        if (e.isDirectory()) walkClass(f);
        else if (e.name.endsWith('.class')) classes.push(f);
      }
    };
    walkClass(cSrc);
    execFileSync(JAVA, ['-cp', R8_JAR, 'com.android.tools.r8.D8', '--min-api', '35', '--output', dexOut, ...classes], {
      stdio: 'inherit',
      windowsHide: true,
    });
    const dexZip = path.join(tmp, 'classes.apk');
    execFileSync(JAR, ['--create', '--file', dexZip, '-C', dexOut, 'classes.dex'], { stdio: 'inherit', windowsHide: true });
    execFileSync(JAVA, ['-jar', APKTOOL, 'd', '-f', '--no-res', dexZip, '-o', apkOut], { stdio: 'inherit', windowsHide: true });

    const customDst = path.join(STAGE, 'smali_classes2', 'com', 'motorola', 'camera', 'custom');
    fs.mkdirSync(customDst, { recursive: true });
    fs.cpSync(path.join(apkOut, 'smali', 'com', 'motorola', 'camera', 'custom'), customDst, { recursive: true });

    const rootXmlPath = path.join(STAGE, 'res', 'xml', 'settings_list_root_preferences.xml');
    const rootXml = fs.readFileSync(rootXmlPath, 'utf8');
    const aboutAnchor = '<com.motorola.camera.ui.controls_2020.settings.preferences.generic.BaseBackgroundPreference android:layout="@layout/base_preference_arrow" android:title="@string/main_setting_category_about"';
    const aboutRow = '<com.motorola.camera.ui.controls_2020.settings.preferences.generic.BaseBackgroundPreference android:title="About SignaPort" android:key="com.motorola.camera.signaport_about" android:summary="v0.2.0" />';
    if (!rootXml.includes('com.motorola.camera.signaport_about')) {
      const idx = rootXml.indexOf(aboutAnchor);
      if (idx < 0) throw new Error('About anchor missing in settings_list_root_preferences.xml');
      fs.writeFileSync(rootXmlPath, `${rootXml.slice(0, idx)}${aboutRow}\n        ${rootXml.slice(idx)}`);
    }

    patchExact(
      path.join(STAGE, 'smali_classes2/com/motorola/camera/ui/controls_2020/settings/fragment/GeneralSettingsFragment.smali'),
      '    :cond_6a\n    return-void',
      '    :cond_6a\n    invoke-static {v0}, Lcom/motorola/camera/custom/ModAboutHelper;->initAboutPreference(Landroidx/preference/PreferenceFragmentCompat;)V\n\n    return-void',
      'signaport_about_init_hook',
    );
    console.log('   Injected About SignaPort overlay cleanly.');
  } finally {
    fs.rmSync(tmp, { recursive: true, force: true });
  }
}

console.log('6. Building SignaPort-ctwo.apk with apktool3...');
const outDir = path.dirname(OUT_APK);
fs.mkdirSync(outDir, { recursive: true });
const unsigned = path.join(outDir, 'SignaPort-ctwo.unsigned.apk');
fs.rmSync(unsigned, { force: true });
runJava(['-Xmx4g', '-jar', APKTOOL, 'b', STAGE, '-o', unsigned]);

console.log('7. Merging 0x81 feature_adobe_scan resources.arsc...');
const modArsc = readZipEntryBytes(unsigned, 'resources.arsc');
const stockArsc = readZipEntryBytes(SRC5_APK, 'resources.arsc');
const merged = mergeMissingArscPackages(modArsc, stockArsc);
console.log('   mergedArsc:', merged.addedPackages, 'addedStrings:', merged.addedStrings);
if (merged.addedPackages.length > 0) {
  replaceZipEntryStored(unsigned, 'resources.arsc', merged.arsc);
}

console.log('8. Signing SignaPort-ctwo.apk...');
runJava(['-jar', SIGNER, '--apks', unsigned, '--out', outDir]);
publishSignedApk(outDir, unsigned, OUT_APK);
console.log('DONE:', OUT_APK, fs.statSync(OUT_APK).size, 'bytes');
