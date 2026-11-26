// SPDX-License-Identifier: MIT
package com.motorola.camera.custom;

/**
 * Front continuous-picture focus lock for FocusExposureLockRunnable.
 *
 * Rear cameras and every AF mode other than CONTINUOUS_PICTURE (4) are ignored.
 * {@link #shouldComplete} returns false and {@link #noteResult} does not count,
 * so the caller keeps the stock 3A timeout, including a 0-frame timeout.
 * Front CAF completes on PASSIVE_FOCUSED (2), FOCUSED_LOCKED (4), or once
 * {@link #MAX_FRONT_WAIT_FRAMES} results have been counted. Twelve frames is
 * about 400 ms at 30 fps. Call {@link #beginCapture} and {@link #endCapture}
 * around each still so the count does not carry into the next shot.
 */
public final class FrontAfHelper {
    public static final int AF_MODE_CONTINUOUS_PICTURE = 4;
    public static final int AF_STATE_PASSIVE_FOCUSED = 2;
    public static final int AF_STATE_FOCUSED_LOCKED = 4;
    /** About 400 ms of 30 fps preview. */
    public static final int MAX_FRONT_WAIT_FRAMES = 12;

    private static int captureFrames;

    private FrontAfHelper() {}

    public static boolean applies(boolean isFrontMain, int afMode) {
        return isFrontMain && afMode == AF_MODE_CONTINUOUS_PICTURE;
    }

    /**
     * @param frameCount results counted for this still, starting at 1
     * @return true when the front CAF wait should end
     */
    public static boolean shouldComplete(boolean isFrontMain, int afMode, int afState, int frameCount) {
        if (!applies(isFrontMain, afMode)) return false;
        if (afState == AF_STATE_PASSIVE_FOCUSED || afState == AF_STATE_FOCUSED_LOCKED) return true;
        return frameCount >= MAX_FRONT_WAIT_FRAMES;
    }

    public static boolean shouldCompleteCurrent(boolean isFrontMain, int afMode, int afState) {
        return shouldComplete(isFrontMain, afMode, afState, captureFrames);
    }

    public static void beginCapture() {
        captureFrames = 0;
    }

    public static void endCapture() {
        captureFrames = 0;
    }

    /**
     * Counts one front CAF result. Other cameras leave the counter unchanged and return 0.
     */
    public static int noteResult(boolean isFrontMain, int afMode) {
        if (!applies(isFrontMain, afMode)) return 0;
        if (captureFrames < Integer.MAX_VALUE) captureFrames++;
        return captureFrames;
    }

    public static int frameCount() {
        return captureFrames;
    }

    /**
     * Resolves a bounded AE target FPS range for front still/portrait captures ({@code S5KJNS},
     * no OIS). Prevents the HAL from getting stuck at {@code [30, 60]} / {@code [60, 60]} in dim
     * indoor scenes where 1/60s floor forces extreme ISO gain ({@code ISO > 12000}) or severe
     * post-RAW digital boost.
     *
     * @return {@code {low, high}} chosen from {@code availableRanges}, or {@code null} to keep stock
     */
    public static int[] resolveFrontPhotoAeFpsRange(int[][] availableRanges,
                                                    int currentLow, int currentHigh,
                                                    float luxIdx) {
        if (availableRanges == null || availableRanges.length == 0) return null;
        boolean dimScene = Float.isFinite(luxIdx) && luxIdx >= 240.0f;
        boolean excessiveUpper = currentHigh > 30;
        boolean excessiveLower = dimScene && currentLow > 15;
        if (!excessiveUpper && !excessiveLower) {
            return null;
        }
        int bestLow = -1;
        int bestHigh = -1;
        int bestScore = Integer.MIN_VALUE;
        for (int i = 0; i < availableRanges.length; i++) {
            int[] r = availableRanges[i];
            if (r == null || r.length < 2) continue;
            int lo = r[0];
            int hi = r[1];
            if (lo <= 0 || hi < lo || hi > 30 || hi < 24) continue;
            // Prefer [<=15, 30] in dim light so AE can extend exposure down to ~1/15s-1/20s cleanly,
            // while avoiding ultra-low floors (< 7 fps) that cause preview stutter.
            int score = 0;
            if (hi == 30) score += 100;
            else score += 50;
            if (lo >= 7 && lo <= 15) score += 80 - Math.abs(lo - 10);
            else if (lo < 7) score += 30 + lo;
            else score += 20 - (lo - 15);
            if (score > bestScore) {
                bestScore = score;
                bestLow = lo;
                bestHigh = hi;
            }
        }
        if (bestLow <= 0 || bestHigh <= 0) return null;
        if (bestLow == currentLow && bestHigh == currentHigh) return null;
        return new int[] { bestLow, bestHigh };
    }
}
