/**
 * PRISMGRADE STUDIO - REAL-TIME CANVAS COLOR GRADING ENGINE
 * Non-destructive pixel processing pipeline with mathematical precision.
 */

window.ColorEngine = {
    // Default Parametric Color State
    defaultState: function() {
        return {
            // White Balance & Primary Light
            temp: 0,        // -100 to 100
            tint: 0,        // -100 to 100
            exposure: 0,    // -3.0 to +3.0
            contrast: 0,    // -100 to 100
            highlights: 0,  // -100 to 100
            shadows: 0,     // -100 to 100
            whites: 0,      // -100 to 100
            blacks: 0,      // -100 to 100
            vibrance: 0,    // -100 to 100
            saturation: 0,  // -100 to 100

            // 3-Way Color Wheels { x: -1 to 1, y: -1 to 1, luma: -100 to 100 }
            lift: { x: 0, y: 0, luma: 0 },
            gamma: { x: 0, y: 0, luma: 0 },
            gain: { x: 0, y: 0, luma: 0 },
            offset: { x: 0, y: 0, luma: 0 },

            // Tone Curves (Array of control points {x, y} between 0 and 1)
            curves: {
                rgb: [{x:0, y:0}, {x:1, y:1}],
                r: [{x:0, y:0}, {x:1, y:1}],
                g: [{x:0, y:0}, {x:1, y:1}],
                b: [{x:0, y:0}, {x:1, y:1}]
            },

            // HSL Mixer: 8 color bands (red, orange, yellow, green, aqua, blue, purple, magenta)
            // Each has { hue: -100..100, sat: -100..100, lum: -100..100 }
            hsl: {
                red:     { hue: 0, sat: 0, lum: 0 },
                orange:  { hue: 0, sat: 0, lum: 0 },
                yellow:  { hue: 0, sat: 0, lum: 0 },
                green:   { hue: 0, sat: 0, lum: 0 },
                aqua:    { hue: 0, sat: 0, lum: 0 },
                blue:    { hue: 0, sat: 0, lum: 0 },
                purple:  { hue: 0, sat: 0, lum: 0 },
                magenta: { hue: 0, sat: 0, lum: 0 }
            },

            // Split Toning
            splitShadowHue: 210,
            splitShadowSat: 0,
            splitHighHue: 40,
            splitHighSat: 0,
            splitBalance: 0,

            // Effects
            vignetteAmount: 0,
            vignetteMidpoint: 50,
            vignetteFeather: 50,
            grainAmount: 0,
            grainSize: 1.5,
            sharpness: 0
        };
    },

    // Process source Canvas / ImageData into target Canvas
    processImage: function(sourceCanvas, targetCanvas, state) {
        const w = sourceCanvas.width;
        const h = sourceCanvas.height;

        targetCanvas.width = w;
        targetCanvas.height = h;

        const ctxSrc = sourceCanvas.getContext('2d');
        const ctxDst = targetCanvas.getContext('2d');

        const srcImgData = ctxSrc.getImageData(0, 0, w, h);
        const dstImgData = ctxDst.createImageData(w, h);

        const srcData = srcImgData.data;
        const dstData = dstImgData.data;
        const len = srcData.length;

        // Precompute Curves LUT (256 entries per channel)
        const lutRGB = this.buildCurveLUT(state.curves.rgb);
        const lutR   = this.buildCurveLUT(state.curves.r);
        const lutG   = this.buildCurveLUT(state.curves.g);
        const lutB   = this.buildCurveLUT(state.curves.b);

        // Exposure Factor
        const expFactor = Math.pow(2, state.exposure);
        // Contrast Factor
        const contrastFactor = (259 * (state.contrast + 255)) / (255 * (259 - state.contrast));
        // Saturation Factor
        const satFactor = (state.saturation + 100) / 100;
        // Vibrance Factor
        const vibFactor = state.vibrance / 100;

        // White Balance Multipliers
        const tempMultR = 1 + (state.temp / 100) * 0.25;
        const tempMultB = 1 - (state.temp / 100) * 0.25;
        const tintMultG = 1 - (state.tint / 100) * 0.2;

        // Color Wheels precalculations (Lift, Gamma, Gain, Offset)
        const liftR = (state.lift.x * 0.3) + (state.lift.luma / 100) * 0.2;
        const liftG = (state.lift.y * -0.3) + (state.lift.luma / 100) * 0.2;
        const liftB = (-state.lift.x * 0.15 - state.lift.y * 0.15) + (state.lift.luma / 100) * 0.2;

        const gammaExpR = Math.pow(2, -state.gamma.x * 0.5 - (state.gamma.luma / 100) * 0.3);
        const gammaExpG = Math.pow(2, state.gamma.y * 0.5 - (state.gamma.luma / 100) * 0.3);
        const gammaExpB = Math.pow(2, (state.gamma.x + state.gamma.y) * 0.3 - (state.gamma.luma / 100) * 0.3);

        const gainMultR = 1 + state.gain.x * 0.5 + (state.gain.luma / 100) * 0.5;
        const gainMultG = 1 - state.gain.y * 0.5 + (state.gain.luma / 100) * 0.5;
        const gainMultB = 1 - (state.gain.x + state.gain.y) * 0.3 + (state.gain.luma / 100) * 0.5;

        const offsetR = state.offset.x * 25 + (state.offset.luma / 100) * 20;
        const offsetG = -state.offset.y * 25 + (state.offset.luma / 100) * 20;
        const offsetB = (state.offset.x + state.offset.y) * 15 + (state.offset.luma / 100) * 20;

        // Split Toning Precomputation
        const splitShadowRGB = this.hslToRgb(state.splitShadowHue / 360, state.splitShadowSat / 100, 0.5);
        const splitHighRGB   = this.hslToRgb(state.splitHighHue / 360, state.splitHighSat / 100, 0.5);

        // Vignette Precalc
        const hasVignette = state.vignetteAmount !== 0;
        const vigCenterX = w / 2;
        const vigCenterY = h / 2;
        const maxDist = Math.sqrt(vigCenterX * vigCenterX + vigCenterY * vigCenterY);
        const vigMid = (state.vignetteMidpoint / 100) * maxDist;
        const vigFeather = (state.vignetteFeather / 100) * maxDist + 1;

        // Grain Precalc
        const hasGrain = state.grainAmount > 0;
        const grainIntensity = state.grainAmount * 0.4;

        // Pixel Loop
        for (let i = 0; i < len; i += 4) {
            let r = srcData[i];
            let g = srcData[i + 1];
            let b = srcData[i + 2];
            const a = srcData[i + 3];

            // 1. White Balance
            r *= tempMultR;
            g *= tintMultG;
            b *= tempMultB;

            // 2. Primary Exposure & Contrast
            r *= expFactor;
            g *= expFactor;
            b *= expFactor;

            r = contrastFactor * (r - 128) + 128;
            g = contrastFactor * (g - 128) + 128;
            b = contrastFactor * (b - 128) + 128;

            // 3. Highlights & Shadows Adjustments
            let luma = 0.2126 * r + 0.7152 * g + 0.0722 * b;
            const normLuma = Math.min(255, Math.max(0, luma)) / 255;

            // Highlights mask (targets bright areas)
            if (state.highlights !== 0) {
                const highMask = Math.pow(normLuma, 2);
                const highAdj = (state.highlights / 100) * highMask * 40;
                r += highAdj; g += highAdj; b += highAdj;
            }

            // Shadows mask (targets dark areas)
            if (state.shadows !== 0) {
                const shadowMask = Math.pow(1 - normLuma, 2);
                const shadowAdj = (state.shadows / 100) * shadowMask * 40;
                r += shadowAdj; g += shadowAdj; b += shadowAdj;
            }

            // Whites & Blacks
            if (state.whites !== 0) {
                const whiteMask = Math.pow(normLuma, 4);
                r += (state.whites / 100) * whiteMask * 50;
                g += (state.whites / 100) * whiteMask * 50;
                b += (state.whites / 100) * whiteMask * 50;
            }
            if (state.blacks !== 0) {
                const blackMask = Math.pow(1 - normLuma, 4);
                r += (state.blacks / 100) * blackMask * 50;
                g += (state.blacks / 100) * blackMask * 50;
                b += (state.blacks / 100) * blackMask * 50;
            }

            // 4. 3-Way Color Wheels (Lift, Gamma, Gain, Offset)
            // Normalize to [0, 1]
            let nr = Math.min(1, Math.max(0, r / 255));
            let ng = Math.min(1, Math.max(0, g / 255));
            let nb = Math.min(1, Math.max(0, b / 255));

            // Gain (Scaling)
            nr *= gainMultR; ng *= gainMultG; nb *= gainMultB;

            // Lift (Black point shift)
            nr += (1 - nr) * liftR;
            ng += (1 - ng) * liftG;
            nb += (1 - nb) * liftB;

            // Gamma (Power exponent)
            nr = Math.pow(Math.max(0, nr), gammaExpR);
            ng = Math.pow(Math.max(0, ng), gammaExpG);
            nb = Math.pow(Math.max(0, nb), gammaExpB);

            // Offset
            r = nr * 255 + offsetR;
            g = ng * 255 + offsetG;
            b = nb * 255 + offsetB;

            // 5. RGB Tone Curves Lookup
            r = Math.min(255, Math.max(0, r));
            g = Math.min(255, Math.max(0, g));
            b = Math.min(255, Math.max(0, b));

            r = lutR[lutRGB[Math.round(r)]];
            g = lutG[lutRGB[Math.round(g)]];
            b = lutB[lutRGB[Math.round(b)]];

            // 6. HSL Color Mixer (Per-channel Hue/Sat/Lum shifts)
            if (this.hasHSLAdjustments(state.hsl)) {
                let hslPixel = this.rgbToHsl(r, g, b);
                this.applyHSLShift(hslPixel, state.hsl);
                const rgbPixel = this.hslToRgb(hslPixel.h, hslPixel.s, hslPixel.l);
                r = rgbPixel.r; g = rgbPixel.g; b = rgbPixel.b;
            }

            // 7. Split Toning
            if (state.splitShadowSat > 0 || state.splitHighSat > 0) {
                const normL = Math.min(1, Math.max(0, (0.2126 * r + 0.7152 * g + 0.0722 * b) / 255));
                const bal = state.splitBalance / 100;
                const threshold = 0.5 + bal * 0.25;

                if (normL < threshold && state.splitShadowSat > 0) {
                    const shadowWeight = (1 - normL / threshold) * (state.splitShadowSat / 100);
                    r = r * (1 - shadowWeight) + splitShadowRGB.r * shadowWeight * 2;
                    g = g * (1 - shadowWeight) + splitShadowRGB.g * shadowWeight * 2;
                    b = b * (1 - shadowWeight) + splitShadowRGB.b * shadowWeight * 2;
                } else if (normL >= threshold && state.splitHighSat > 0) {
                    const highWeight = ((normL - threshold) / (1 - threshold)) * (state.splitHighSat / 100);
                    r = r * (1 - highWeight) + splitHighRGB.r * highWeight * 2;
                    g = g * (1 - highWeight) + splitHighRGB.g * highWeight * 2;
                    b = b * (1 - highWeight) + splitHighRGB.b * highWeight * 2;
                }
            }

            // 8. Global Saturation & Vibrance
            luma = 0.2126 * r + 0.7152 * g + 0.0722 * b;

            // Vibrance protects highly saturated pixels while boosting desaturated ones
            if (vibFactor !== 0) {
                const maxChan = Math.max(r, g, b);
                const amt = (1 - (maxChan - luma) / 255) * vibFactor;
                r += (r - luma) * amt;
                g += (g - luma) * amt;
                b += (b - luma) * amt;
            }

            // Saturation
            if (satFactor !== 1) {
                r = luma + (r - luma) * satFactor;
                g = luma + (g - luma) * satFactor;
                b = luma + (b - luma) * satFactor;
            }

            // 9. Vignette Falloff
            if (hasVignette) {
                const px = (i / 4) % w;
                const py = Math.floor((i / 4) / w);
                const dx = px - vigCenterX;
                const dy = py - vigCenterY;
                const dist = Math.sqrt(dx * dx + dy * dy);

                if (dist > vigMid) {
                    const vigFactor = Math.min(1, (dist - vigMid) / vigFeather);
                    const amount = (state.vignetteAmount / 100) * vigFactor;
                    const mult = 1 - amount;
                    r *= mult; g *= mult; b *= mult;
                }
            }

            // 10. Film Grain Noise
            if (hasGrain) {
                const noise = (Math.random() - 0.5) * grainIntensity;
                r += noise; g += noise; b += noise;
            }

            dstData[i]     = Math.min(255, Math.max(0, r));
            dstData[i + 1] = Math.min(255, Math.max(0, g));
            dstData[i + 2] = Math.min(255, Math.max(0, b));
            dstData[i + 3] = a;
        }

        ctxDst.putImageData(dstImgData, 0, 0);
    },

    // Cubic Spline Curve LUT Generator (Maps 0-255 -> 0-255)
    buildCurveLUT: function(points) {
        const lut = new Uint8Array(256);
        if (!points || points.length < 2) {
            for(let i = 0; i < 256; i++) lut[i] = i;
            return lut;
        }

        // Sort points by X
        const sorted = points.slice().sort((p1, p2) => p1.x - p2.x);

        for (let i = 0; i < 256; i++) {
            const x = i / 255;
            let val = x;

            if (x <= sorted[0].x) {
                val = sorted[0].y;
            } else if (x >= sorted[sorted.length - 1].x) {
                val = sorted[sorted.length - 1].y;
            } else {
                // Find segment
                for (let j = 0; j < sorted.length - 1; j++) {
                    if (x >= sorted[j].x && x <= sorted[j + 1].x) {
                        const t = (x - sorted[j].x) / (sorted[j + 1].x - sorted[j].x);
                        // Smooth Hermite interpolation
                        const smoothT = t * t * (3 - 2 * t);
                        val = sorted[j].y + smoothT * (sorted[j + 1].y - sorted[j].y);
                        break;
                    }
                }
            }

            lut[i] = Math.min(255, Math.max(0, Math.round(val * 255)));
        }

        return lut;
    },

    // Check if any HSL slice has non-zero adjustment
    hasHSLAdjustments: function(hsl) {
        for (let band in hsl) {
            if (hsl[band].hue !== 0 || hsl[band].sat !== 0 || hsl[band].lum !== 0) {
                return true;
            }
        }
        return false;
    },

    // HSL Slice Shifts
    applyHSLShift: function(hslPixel, hslState) {
        // Hue mapping in degrees 0..360
        const hDeg = hslPixel.h * 360;
        let band = 'red';

        if (hDeg >= 345 || hDeg < 15) band = 'red';
        else if (hDeg >= 15 && hDeg < 45) band = 'orange';
        else if (hDeg >= 45 && hDeg < 75) band = 'yellow';
        else if (hDeg >= 75 && hDeg < 165) band = 'green';
        else if (hDeg >= 165 && hDeg < 205) band = 'aqua';
        else if (hDeg >= 205 && hDeg < 265) band = 'blue';
        else if (hDeg >= 265 && hDeg < 315) band = 'purple';
        else band = 'magenta';

        const slice = hslState[band];
        if (slice) {
            hslPixel.h = (hslPixel.h + (slice.hue / 360) + 1) % 1;
            hslPixel.s = Math.min(1, Math.max(0, hslPixel.s * (1 + slice.sat / 100)));
            hslPixel.l = Math.min(1, Math.max(0, hslPixel.l * (1 + slice.lum / 100)));
        }
    },

    // Color Space Conversions
    rgbToHsl: function(r, g, b) {
        r /= 255; g /= 255; b /= 255;
        const max = Math.max(r, g, b), min = Math.min(r, g, b);
        let h, s, l = (max + min) / 2;

        if (max === min) {
            h = s = 0;
        } else {
            const d = max - min;
            s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
            switch (max) {
                case r: h = (g - b) / d + (g < b ? 6 : 0); break;
                case g: h = (b - r) / d + 2; break;
                case b: h = (r - g) / d + 4; break;
            }
            h /= 6;
        }
        return { h, s, l };
    },

    hslToRgb: function(h, s, l) {
        let r, g, b;
        if (s === 0) {
            r = g = b = l;
        } else {
            const hue2rgb = (p, q, t) => {
                if (t < 0) t += 1;
                if (t > 1) t -= 1;
                if (t < 1/6) return p + (q - p) * 6 * t;
                if (t < 1/2) return q;
                if (t < 2/3) return p + (q - p) * (2/3 - t) * 6;
                return p;
            };
            const q = l < 0.5 ? l * (1 + s) : l + s - l * s;
            const p = 2 * l - q;
            r = hue2rgb(p, q, h + 1/3);
            g = hue2rgb(p, q, h);
            b = hue2rgb(p, q, h - 1/3);
        }
        return { r: r * 255, g: g * 255, b: b * 255 };
    }
};
