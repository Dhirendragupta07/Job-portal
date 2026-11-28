/**
 * PRISMGRADE STUDIO - SAMPLE IMAGE GENERATOR ENGINE
 * Generates high quality 1920x1080 procedural photographic canvases so the application works out-of-the-box.
 */

window.SampleImageGenerator = {
    generateSample: function(type, width = 1920, height = 1080) {
        const canvas = document.createElement('canvas');
        canvas.width = width;
        canvas.height = height;
        const ctx = canvas.getContext('2d');

        switch(type) {
            case 'portrait':
                this.renderPortrait(ctx, width, height);
                break;
            case 'sunset':
                this.renderSunset(ctx, width, height);
                break;
            case 'cyberpunk':
                this.renderCyberpunk(ctx, width, height);
                break;
            case 'nature':
                this.renderNature(ctx, width, height);
                break;
            case 'chart':
                this.renderColorChart(ctx, width, height);
                break;
            default:
                this.renderPortrait(ctx, width, height);
        }

        return canvas;
    },

    renderPortrait: function(ctx, w, h) {
        // Deep teal-dark background gradient
        const bgGrad = ctx.createRadialGradient(w * 0.7, h * 0.3, 50, w * 0.5, h * 0.5, w * 0.8);
        bgGrad.addColorStop(0, '#1e293b');
        bgGrad.addColorStop(0.5, '#0f172a');
        bgGrad.addColorStop(1, '#020617');
        ctx.fillStyle = bgGrad;
        ctx.fillRect(0, 0, w, h);

        // Soft rim light backdrop
        const rimGrad = ctx.createRadialGradient(w * 0.35, h * 0.45, 10, w * 0.35, h * 0.45, 400);
        rimGrad.addColorStop(0, 'rgba(56, 189, 248, 0.25)');
        rimGrad.addColorStop(1, 'rgba(0, 0, 0, 0)');
        ctx.fillStyle = rimGrad;
        ctx.fillRect(0, 0, w, h);

        // Model Silhouette & Body
        ctx.save();
        ctx.translate(w * 0.5, h * 0.55);

        // Shoulders / Clothes
        ctx.fillStyle = '#1e1b4b';
        ctx.beginPath();
        ctx.ellipse(0, h * 0.4, w * 0.35, h * 0.25, 0, Math.PI, 0);
        ctx.fill();

        // Neck
        ctx.fillStyle = '#e0a98b';
        ctx.fillRect(-w * 0.05, h * 0.08, w * 0.1, h * 0.18);

        // Face Base Oval
        const skinGrad = ctx.createLinearGradient(-w * 0.15, -h * 0.25, w * 0.15, h * 0.1);
        skinGrad.addColorStop(0, '#f8d5c2');
        skinGrad.addColorStop(0.4, '#e0a98b');
        skinGrad.addColorStop(1, '#b87c5d');
        ctx.fillStyle = skinGrad;

        ctx.beginPath();
        ctx.ellipse(0, -h * 0.05, w * 0.14, h * 0.22, 0, 0, Math.PI * 2);
        ctx.fill();

        // Warm Key Light highlight on face cheek
        const keyLight = ctx.createRadialGradient(-w * 0.04, -h * 0.08, 10, -w * 0.04, -h * 0.08, 180);
        keyLight.addColorStop(0, 'rgba(255, 237, 213, 0.45)');
        keyLight.addColorStop(1, 'rgba(0, 0, 0, 0)');
        ctx.fillStyle = keyLight;
        ctx.fill();

        // Eyes
        ctx.fillStyle = '#334155';
        ctx.beginPath();
        ctx.ellipse(-w * 0.05, -h * 0.08, 16, 8, 0, 0, Math.PI * 2);
        ctx.ellipse(w * 0.05, -h * 0.08, 16, 8, 0, 0, Math.PI * 2);
        ctx.fill();

        // Irises
        ctx.fillStyle = '#0284c7';
        ctx.beginPath();
        ctx.arc(-w * 0.05, -h * 0.08, 6, 0, Math.PI * 2);
        ctx.arc(w * 0.05, -h * 0.08, 6, 0, Math.PI * 2);
        ctx.fill();

        // Lips
        ctx.fillStyle = '#be123c';
        ctx.beginPath();
        ctx.ellipse(0, h * 0.06, 24, 10, 0, 0, Math.PI * 2);
        ctx.fill();

        // Hair
        ctx.fillStyle = '#1c1917';
        ctx.beginPath();
        ctx.arc(0, -h * 0.12, w * 0.16, Math.PI * 0.8, Math.PI * 2.2);
        ctx.fill();

        ctx.restore();
    },

    renderSunset: function(ctx, w, h) {
        // High Dynamic Range Golden Sky Gradient
        const skyGrad = ctx.createLinearGradient(0, 0, 0, h * 0.65);
        skyGrad.addColorStop(0, '#1e1b4b');
        skyGrad.addColorStop(0.3, '#7c2d12');
        skyGrad.addColorStop(0.6, '#ea580c');
        skyGrad.addColorStop(0.85, '#f59e0b');
        skyGrad.addColorStop(1, '#fef08a');
        ctx.fillStyle = skyGrad;
        ctx.fillRect(0, 0, w, h * 0.65);

        // Sun Flare
        const sunX = w * 0.65;
        const sunY = h * 0.55;
        const sunGrad = ctx.createRadialGradient(sunX, sunY, 10, sunX, sunY, 300);
        sunGrad.addColorStop(0, '#ffffff');
        sunGrad.addColorStop(0.1, '#fef08a');
        sunGrad.addColorStop(0.4, 'rgba(245, 158, 11, 0.6)');
        sunGrad.addColorStop(1, 'rgba(239, 68, 68, 0)');
        ctx.fillStyle = sunGrad;
        ctx.fillRect(0, 0, w, h * 0.65);

        // Ocean Water
        const seaGrad = ctx.createLinearGradient(0, h * 0.65, 0, h);
        seaGrad.addColorStop(0, '#78350f');
        seaGrad.addColorStop(0.3, '#451a03');
        seaGrad.addColorStop(1, '#0f172a');
        ctx.fillStyle = seaGrad;
        ctx.fillRect(0, h * 0.65, w, h * 0.35);

        // Sun reflection streak on sea
        const refGrad = ctx.createLinearGradient(sunX - 100, 0, sunX + 100, 0);
        refGrad.addColorStop(0, 'rgba(245, 158, 11, 0)');
        refGrad.addColorStop(0.5, 'rgba(254, 240, 138, 0.7)');
        refGrad.addColorStop(1, 'rgba(245, 158, 11, 0)');
        ctx.fillStyle = refGrad;
        ctx.fillRect(sunX - 150, h * 0.65, 300, h * 0.35);

        // Coastal Silhouette Mountain
        ctx.fillStyle = '#090a0f';
        ctx.beginPath();
        ctx.moveTo(0, h * 0.65);
        ctx.lineTo(w * 0.25, h * 0.4);
        ctx.lineTo(w * 0.45, h * 0.52);
        ctx.lineTo(w * 0.6, h * 0.65);
        ctx.closePath();
        ctx.fill();
    },

    renderCyberpunk: function(ctx, w, h) {
        // Dark Night Background
        ctx.fillStyle = '#030712';
        ctx.fillRect(0, 0, w, h);

        // Neon Glow Orbs
        const cyanGlow = ctx.createRadialGradient(w * 0.25, h * 0.3, 20, w * 0.25, h * 0.3, 400);
        cyanGlow.addColorStop(0, 'rgba(6, 182, 212, 0.8)');
        cyanGlow.addColorStop(1, 'rgba(6, 182, 212, 0)');
        ctx.fillStyle = cyanGlow;
        ctx.fillRect(0, 0, w, h);

        const magentaGlow = ctx.createRadialGradient(w * 0.75, h * 0.4, 20, w * 0.75, h * 0.4, 450);
        magentaGlow.addColorStop(0, 'rgba(236, 72, 153, 0.8)');
        magentaGlow.addColorStop(1, 'rgba(236, 72, 153, 0)');
        ctx.fillStyle = magentaGlow;
        ctx.fillRect(0, 0, w, h);

        // Futuristic Skyscrapers Silhouettes
        ctx.fillStyle = '#0f172a';
        for(let i = 0; i < 12; i++) {
            const bx = (i / 12) * w;
            const bw = w / 12 - 10;
            const bh = h * (0.3 + Math.sin(i * 1.5) * 0.2);
            ctx.fillRect(bx, h - bh, bw, bh);

            // Windows grid
            ctx.fillStyle = (i % 2 === 0) ? 'rgba(6, 182, 212, 0.6)' : 'rgba(236, 72, 153, 0.6)';
            for(let wy = h - bh + 20; wy < h - 50; wy += 25) {
                for(let wx = bx + 10; wx < bx + bw - 10; wx += 15) {
                    if(Math.random() > 0.4) {
                        ctx.fillRect(wx, wy, 8, 12);
                    }
                }
            }
            ctx.fillStyle = '#0f172a';
        }

        // Wet Asphalt Reflection Street
        const streetGrad = ctx.createLinearGradient(0, h * 0.75, 0, h);
        streetGrad.addColorStop(0, 'rgba(3, 7, 18, 0.9)');
        streetGrad.addColorStop(1, '#020617');
        ctx.fillStyle = streetGrad;
        ctx.fillRect(0, h * 0.75, w, h * 0.25);
    },

    renderNature: function(ctx, w, h) {
        // Misty Atmospheric Sky
        const skyGrad = ctx.createLinearGradient(0, 0, 0, h);
        skyGrad.addColorStop(0, '#64748b');
        skyGrad.addColorStop(0.4, '#94a3b8');
        skyGrad.addColorStop(0.7, '#334155');
        skyGrad.addColorStop(1, '#0f172a');
        ctx.fillStyle = skyGrad;
        ctx.fillRect(0, 0, w, h);

        // Mountain Layers (Deep Emerald Fog)
        const layers = [
            { color: '#475569', height: 0.35, offset: 0 },
            { color: '#1e3a8a', height: 0.5, offset: 2 },
            { color: '#064e3b', height: 0.65, offset: 4 },
            { color: '#022c22', height: 0.85, offset: 6 }
        ];

        layers.forEach((layer) => {
            ctx.fillStyle = layer.color;
            ctx.beginPath();
            ctx.moveTo(0, h);
            for(let x = 0; x <= w; x += 40) {
                const y = h * layer.height + Math.sin((x + layer.offset * 100) * 0.005) * 80;
                ctx.lineTo(x, y);
            }
            ctx.lineTo(w, h);
            ctx.closePath();
            ctx.fill();
        });
    },

    renderColorChart: function(ctx, w, h) {
        ctx.fillStyle = '#18181b';
        ctx.fillRect(0, 0, w, h);

        const rows = 4;
        const cols = 6;
        const margin = 80;
        const gridW = w - margin * 2;
        const gridH = h - margin * 2;
        const patchW = gridW / cols - 16;
        const patchH = gridH / rows - 16;

        const colors = [
            '#735244', '#c29682', '#627a9b', '#576c43', '#8580b1', '#67bfae',
            '#d67e2c', '#505ba6', '#c15a63', '#5e3c6c', '#9ec047', '#e7a026',
            '#254b8c', '#40a05a', '#a93a38', '#e2c836', '#a74983', '#1e83a4',
            '#ffffff', '#c2c2c2', '#999999', '#666666', '#3b3b3b', '#000000'
        ];

        let idx = 0;
        for(let r = 0; r < rows; r++) {
            for(let c = 0; c < cols; c++) {
                const x = margin + c * (patchW + 16) + 8;
                const y = margin + r * (patchH + 16) + 8;

                ctx.fillStyle = colors[idx++];
                ctx.fillRect(x, y, patchW, patchH);

                ctx.strokeStyle = 'rgba(255, 255, 255, 0.15)';
                ctx.lineWidth = 2;
                ctx.strokeRect(x, y, patchW, patchH);
            }
        }
    }
};
