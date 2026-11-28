/**
 * PRISMGRADE STUDIO - CINEMATIC PRESETS & LOOK MANAGER
 * Pre-configured cinematic looks and custom user preset management.
 */

window.PresetManager = {
    presets: {
        cinematic: [
            {
                id: 'teal-orange',
                name: 'Teal & Orange',
                preview: 'linear-gradient(135deg, #06b6d4, #f59e0b)',
                state: {
                    temp: 8, tint: -5, exposure: 0.1, contrast: 20,
                    highlights: -15, shadows: 15, whites: 10, blacks: -10,
                    vibrance: 15, saturation: 5,
                    splitShadowHue: 210, splitShadowSat: 45,
                    splitHighHue: 38, splitHighSat: 40, splitBalance: -10,
                    hsl: {
                        orange: { hue: 5, sat: 20, lum: 10 },
                        aqua:   { hue: 10, sat: 30, lum: -5 },
                        blue:   { hue: 0, sat: 35, lum: -10 }
                    }
                }
            },
            {
                id: 'cyberpunk-neon',
                name: 'Cyberpunk Neon',
                preview: 'linear-gradient(135deg, #3b82f6, #ec4899)',
                state: {
                    temp: -25, tint: 30, exposure: 0.2, contrast: 35,
                    highlights: 10, shadows: -20, whites: 20, blacks: -25,
                    vibrance: 35, saturation: 20,
                    splitShadowHue: 240, splitShadowSat: 50,
                    splitHighHue: 320, splitHighSat: 45, splitBalance: 0,
                    hsl: {
                        blue:    { hue: 15, sat: 45, lum: 10 },
                        magenta: { hue: -10, sat: 50, lum: 15 },
                        aqua:    { hue: -15, sat: 40, lum: 5 }
                    }
                }
            },
            {
                id: 'golden-hour',
                name: 'Golden Hour',
                preview: 'linear-gradient(135deg, #f59e0b, #ef4444)',
                state: {
                    temp: 35, tint: 8, exposure: 0.05, contrast: 15,
                    highlights: -20, shadows: 25, whites: 15, blacks: 5,
                    vibrance: 25, saturation: 10,
                    splitShadowHue: 30, splitShadowSat: 25,
                    splitHighHue: 45, splitHighSat: 50, splitBalance: 15,
                    vignetteAmount: 20, vignetteMidpoint: 40
                }
            }
        ],
        film: [
            {
                id: 'kodak-portra-400',
                name: 'Kodak Portra 400',
                preview: 'linear-gradient(135deg, #fef08a, #f87171)',
                state: {
                    temp: 14, tint: 6, exposure: 0.1, contrast: -8,
                    highlights: -12, shadows: 18, whites: -5, blacks: 15,
                    vibrance: 12, saturation: -5,
                    grainAmount: 18, grainSize: 1.5,
                    hsl: {
                        orange: { hue: -4, sat: 15, lum: 12 },
                        red:    { hue: 2, sat: 10, lum: 5 }
                    }
                }
            },
            {
                id: 'noir-bw',
                name: 'Noir High Contrast',
                preview: 'linear-gradient(135deg, #000000, #ffffff)',
                state: {
                    temp: 0, tint: 0, exposure: 0.15, contrast: 45,
                    highlights: 25, shadows: -30, whites: 30, blacks: -35,
                    saturation: -100, vibrance: -100,
                    grainAmount: 35, grainSize: 2.0,
                    curves: {
                        rgb: [{x:0, y:0.05}, {x:0.25, y:0.15}, {x:0.75, y:0.85}, {x:1, y:0.98}]
                    }
                }
            }
        ],
        creative: [
            {
                id: 'nordic-cold',
                name: 'Nordic Cold',
                preview: 'linear-gradient(135deg, #94a3b8, #0284c7)',
                state: {
                    temp: -35, tint: -10, exposure: 0, contrast: 18,
                    highlights: -15, shadows: 10, whites: 10, blacks: -10,
                    vibrance: -15, saturation: -20,
                    splitShadowHue: 200, splitShadowSat: 35,
                    splitHighHue: 180, splitHighSat: 15, splitBalance: -15
                }
            },
            {
                id: 'emerald-vintage',
                name: 'Emerald Forest',
                preview: 'linear-gradient(135deg, #064e3b, #10b981)',
                state: {
                    temp: -12, tint: -20, exposure: 0.05, contrast: 12,
                    highlights: -10, shadows: 22, whites: -10, blacks: 18,
                    vibrance: 10, saturation: -10,
                    splitShadowHue: 160, splitShadowSat: 30,
                    splitHighHue: 50, splitHighSat: 20, splitBalance: 0
                }
            }
        ]
    },

    getUserPresets: function() {
        try {
            return JSON.parse(localStorage.getItem('prismgrade_user_presets')) || [];
        } catch(e) {
            return [];
        }
    },

    saveUserPreset: function(name, state) {
        const userPresets = this.getUserPresets();
        const newPreset = {
            id: 'user-' + Date.now(),
            name: name || 'Custom Look ' + (userPresets.length + 1),
            preview: 'linear-gradient(135deg, #6366f1, #06b6d4)',
            state: JSON.parse(JSON.stringify(state))
        };
        userPresets.push(newPreset);
        localStorage.setItem('prismgrade_user_presets', JSON.stringify(userPresets));
        return newPreset;
    }
};
