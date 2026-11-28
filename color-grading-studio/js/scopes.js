/**
 * PRISMGRADE STUDIO - LIVE VISUAL DIAGNOSTIC SCOPES
 * Histogram, RGB Parade, Luma Waveform, and Cb/Cr Vectorscope telemetry.
 */

window.VisualScopes = {
    init: function() {
        this.canvases = {
            histogram: document.getElementById('scope-canvas-histogram'),
            parade: document.getElementById('scope-canvas-parade'),
            waveform: document.getElementById('scope-canvas-waveform'),
            vectorscope: document.getElementById('scope-canvas-vectorscope')
        };
        this.isMinimized = false;
        this.bindEvents();
    },

    bindEvents: function() {
        // Scope Dock Minimize Toggle
        const minBtn = document.getElementById('btn-minimize-scopes');
        const scopeDock = document.getElementById('scope-dock');
        if (minBtn && scopeDock) {
            minBtn.addEventListener('click', () => {
                this.isMinimized = !this.isMinimized;
                scopeDock.classList.toggle('minimized', this.isMinimized);
                minBtn.querySelector('i').className = this.isMinimized ? 'fa-solid fa-chevron-up' : 'fa-solid fa-chevron-down';
            });
        }

        // Scope Filter Tabs (All vs Individual Scope)
        const tabBtns = document.querySelectorAll('.scope-tab-btn');
        const cards = document.querySelectorAll('.scope-card');

        tabBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                tabBtns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');

                const targetScope = btn.dataset.scope;
                cards.forEach(card => {
                    if (targetScope === 'all' || card.id === `scope-card-${targetScope}`) {
                        card.style.display = 'flex';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
    },

    renderScopes: function(canvas) {
        if (this.isMinimized || !canvas) return;

        const ctx = canvas.getContext('2d');
        const w = canvas.width;
        const h = canvas.height;
        if (w === 0 || h === 0) return;

        // Downsample pixels for high FPS scope analysis
        const sampleStep = 8;
        const imgData = ctx.getImageData(0, 0, w, h);
        const data = imgData.data;

        this.renderHistogram(data, w, h, sampleStep);
        this.renderParade(data, w, h, sampleStep);
        this.renderWaveform(data, w, h, sampleStep);
        this.renderVectorscope(data, w, h, sampleStep);
    },

    // 1. RGB Histogram Scope
    renderHistogram: function(data, srcW, srcH, step) {
        const canvas = this.canvases.histogram;
        if (!canvas) return;

        const w = canvas.width = canvas.parentElement.clientWidth || 240;
        const h = canvas.height = canvas.parentElement.clientHeight || 160;
        const ctx = canvas.getContext('2d');

        ctx.fillStyle = '#07080a';
        ctx.fillRect(0, 0, w, h);

        const histR = new Uint32Array(256);
        const histG = new Uint32Array(256);
        const histB = new Uint32Array(256);

        const len = data.length;
        for (let i = 0; i < len; i += 4 * step) {
            histR[data[i]]++;
            histG[data[i + 1]]++;
            histB[data[i + 2]]++;
        }

        let maxVal = 1;
        for (let i = 0; i < 256; i++) {
            if (histR[i] > maxVal) maxVal = histR[i];
            if (histG[i] > maxVal) maxVal = histG[i];
            if (histB[i] > maxVal) maxVal = histB[i];
        }

        // Helper to draw histogram path
        const drawPath = (histArray, color) => {
            ctx.fillStyle = color;
            ctx.beginPath();
            ctx.moveTo(0, h);
            for (let i = 0; i < 256; i++) {
                const x = (i / 255) * w;
                const barH = (histArray[i] / maxVal) * (h - 10);
                ctx.lineTo(x, h - barH);
            }
            ctx.lineTo(w, h);
            ctx.closePath();
            ctx.fill();
        };

        ctx.globalCompositeOperation = 'screen';
        drawPath(histR, 'rgba(239, 68, 68, 0.6)');
        drawPath(histG, 'rgba(34, 197, 94, 0.6)');
        drawPath(histB, 'rgba(59, 130, 246, 0.6)');
        ctx.globalCompositeOperation = 'source-over';
    },

    // 2. RGB Parade Scope
    renderParade: function(data, srcW, srcH, step) {
        const canvas = this.canvases.parade;
        if (!canvas) return;

        const w = canvas.width = canvas.parentElement.clientWidth || 240;
        const h = canvas.height = canvas.parentElement.clientHeight || 160;
        const ctx = canvas.getContext('2d');

        ctx.fillStyle = '#07080a';
        ctx.fillRect(0, 0, w, h);

        const thirdW = w / 3;
        const len = data.length;
        ctx.fillStyle = 'rgba(255, 255, 255, 0.3)';

        for (let i = 0; i < len; i += 4 * step) {
            const pixelIdx = i / 4;
            const px = pixelIdx % srcW;
            const r = data[i];
            const g = data[i + 1];
            const b = data[i + 2];

            const normX = px / srcW;

            // R Column
            ctx.fillStyle = 'rgba(239, 68, 68, 0.35)';
            ctx.fillRect(normX * thirdW, h - (r / 255) * h, 1.5, 1.5);

            // G Column
            ctx.fillStyle = 'rgba(34, 197, 94, 0.35)';
            ctx.fillRect(thirdW + normX * thirdW, h - (g / 255) * h, 1.5, 1.5);

            // B Column
            ctx.fillStyle = 'rgba(59, 130, 246, 0.35)';
            ctx.fillRect(thirdW * 2 + normX * thirdW, h - (b / 255) * h, 1.5, 1.5);
        }

        // Dividers
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.15)';
        ctx.beginPath();
        ctx.moveTo(thirdW, 0); ctx.lineTo(thirdW, h);
        ctx.moveTo(thirdW * 2, 0); ctx.lineTo(thirdW * 2, h);
        ctx.stroke();
    },

    // 3. Luma Waveform Scope
    renderWaveform: function(data, srcW, srcH, step) {
        const canvas = this.canvases.waveform;
        if (!canvas) return;

        const w = canvas.width = canvas.parentElement.clientWidth || 240;
        const h = canvas.height = canvas.parentElement.clientHeight || 160;
        const ctx = canvas.getContext('2d');

        ctx.fillStyle = '#07080a';
        ctx.fillRect(0, 0, w, h);

        const len = data.length;
        ctx.fillStyle = 'rgba(245, 158, 11, 0.4)';

        for (let i = 0; i < len; i += 4 * step) {
            const pixelIdx = i / 4;
            const px = pixelIdx % srcW;
            const r = data[i], g = data[i + 1], b = data[i + 2];
            const luma = 0.2126 * r + 0.7152 * g + 0.0722 * b;

            const x = (px / srcW) * w;
            const y = h - (luma / 255) * h;
            ctx.fillRect(x, y, 1.5, 1.5);
        }
    },

    // 4. Vectorscope (Cb/Cr wheel plot)
    renderVectorscope: function(data, srcW, srcH, step) {
        const canvas = this.canvases.vectorscope;
        if (!canvas) return;

        const w = canvas.width = canvas.parentElement.clientWidth || 240;
        const h = canvas.height = canvas.parentElement.clientHeight || 160;
        const ctx = canvas.getContext('2d');

        const cx = w / 2;
        const cy = h / 2;
        const radius = Math.min(cx, cy) - 10;

        ctx.fillStyle = '#07080a';
        ctx.fillRect(0, 0, w, h);

        // Circular Grid Target
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.15)';
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.arc(cx, cy, radius, 0, Math.PI * 2);
        ctx.arc(cx, cy, radius * 0.5, 0, Math.PI * 2);
        ctx.moveTo(cx - radius, cy); ctx.lineTo(cx + radius, cy);
        ctx.moveTo(cx, cy - radius); ctx.lineTo(cx, cy + radius);
        ctx.stroke();

        // Skin Tone Axis Line (I-Line) at ~-123 degrees
        const skinAngle = -123 * (Math.PI / 180);
        ctx.strokeStyle = 'rgba(245, 158, 11, 0.4)';
        ctx.setLineDash([3, 3]);
        ctx.beginPath();
        ctx.moveTo(cx, cy);
        ctx.lineTo(cx + Math.cos(skinAngle) * radius, cy + Math.sin(skinAngle) * radius);
        ctx.stroke();
        ctx.setLineDash([]);

        // Plot Cb/Cr Color Points
        const len = data.length;
        ctx.fillStyle = 'rgba(6, 182, 212, 0.5)';

        for (let i = 0; i < len; i += 4 * step) {
            const r = data[i], g = data[i + 1], b = data[i + 2];
            // YCbCr Conversion
            const Cb = -0.168736 * r - 0.331264 * g + 0.5 * b;
            const Cr = 0.5 * r - 0.418688 * g - 0.081312 * b;

            const px = cx + (Cb / 128) * radius;
            const py = cy - (Cr / 128) * radius;
            ctx.fillRect(px, py, 1.5, 1.5);
        }
    }
};
