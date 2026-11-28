/**
 * PRISMGRADE STUDIO - 3-WAY COLOR WHEELS CONTROLLER
 * Interactive Lift, Gamma, Gain, and Offset color wheel pickers.
 */

window.ColorWheels = {
    init: function(onStateChange) {
        this.onStateChange = onStateChange;
        this.wheels = ['lift', 'gamma', 'gain', 'offset'];

        this.wheels.forEach(wheel => {
            this.setupWheelCanvas(wheel);
            this.bindWheelEvents(wheel);
        });
    },

    setupWheelCanvas: function(wheel) {
        const canvas = document.getElementById(`wheel-canvas-${wheel}`);
        if (!canvas) return;

        const ctx = canvas.getContext('2d');
        const w = canvas.width;
        const h = canvas.height;
        const cx = w / 2;
        const cy = h / 2;
        const radius = cx - 2;

        const imgData = ctx.createImageData(w, h);
        const data = imgData.data;

        for (let y = 0; y < h; y++) {
            for (let x = 0; x < w; x++) {
                const dx = x - cx;
                const dy = y - cy;
                const dist = Math.sqrt(dx * dx + dy * dy);

                if (dist <= radius) {
                    const angle = Math.atan2(dy, dx);
                    const hue = (angle + Math.PI) / (Math.PI * 2);
                    const sat = dist / radius;
                    const rgb = window.ColorEngine.hslToRgb(hue, sat * 0.85, 0.5);

                    const idx = (y * w + x) * 4;
                    data[idx]     = rgb.r;
                    data[idx + 1] = rgb.g;
                    data[idx + 2] = rgb.b;
                    // Soft anti-aliased edge
                    const alpha = dist > radius - 1.5 ? (radius - dist) / 1.5 : 1;
                    data[idx + 3] = Math.round(alpha * 255);
                }
            }
        }
        ctx.putImageData(imgData, 0, 0);

        // Center crosshair line
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.15)';
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.moveTo(cx - 6, cy); ctx.lineTo(cx + 6, cy);
        ctx.moveTo(cx, cy - 6); ctx.lineTo(cx, cy + 6);
        ctx.stroke();
    },

    bindWheelEvents: function(wheel) {
        const wrap = document.getElementById(`wheel-canvas-${wheel}`).parentElement;
        const puck = document.getElementById(`puck-${wheel}`);
        const lumaSlider = document.getElementById(`luma-${wheel}`);

        let isDragging = false;

        const updatePuckFromMouse = (e) => {
            const rect = wrap.getBoundingClientRect();
            const cx = rect.width / 2;
            const cy = rect.height / 2;
            const mouseX = (e.clientX || (e.touches && e.touches[0].clientX)) - rect.left;
            const mouseY = (e.clientY || (e.touches && e.touches[0].clientY)) - rect.top;

            let dx = mouseX - cx;
            let dy = mouseY - cy;
            const dist = Math.sqrt(dx * dx + dy * dy);
            const maxRadius = cx - 4;

            if (dist > maxRadius) {
                dx = (dx / dist) * maxRadius;
                dy = (dy / dist) * maxRadius;
            }

            // Normalized coordinates (-1 to 1)
            const normX = dx / maxRadius;
            const normY = dy / maxRadius;

            this.setPuckPosition(wheel, normX, normY);

            if (this.onStateChange) {
                this.onStateChange(wheel, { x: normX, y: normY, luma: parseFloat(lumaSlider.value) });
            }
        };

        wrap.addEventListener('mousedown', (e) => {
            isDragging = true;
            updatePuckFromMouse(e);
        });

        window.addEventListener('mousemove', (e) => {
            if (isDragging) updatePuckFromMouse(e);
        });

        window.addEventListener('mouseup', () => {
            if (isDragging) isDragging = false;
        });

        // Touch support
        wrap.addEventListener('touchstart', (e) => {
            isDragging = true;
            updatePuckFromMouse(e);
        });
        window.addEventListener('touchmove', (e) => {
            if (isDragging) updatePuckFromMouse(e);
        });
        window.addEventListener('touchend', () => {
            isDragging = false;
        });

        // Double click to reset puck
        wrap.addEventListener('dblclick', () => {
            this.setPuckPosition(wheel, 0, 0);
            if (this.onStateChange) {
                this.onStateChange(wheel, { x: 0, y: 0, luma: parseFloat(lumaSlider.value) });
            }
        });

        // Luminance slider change
        lumaSlider.addEventListener('input', () => {
            const pos = this.getPuckPosition(wheel);
            if (this.onStateChange) {
                this.onStateChange(wheel, { x: pos.x, y: pos.y, luma: parseFloat(lumaSlider.value) });
            }
        });
    },

    setPuckPosition: function(wheel, normX, normY) {
        const puck = document.getElementById(`puck-${wheel}`);
        const wrap = puck.parentElement;
        const rect = wrap.getBoundingClientRect();
        const maxRadius = (rect.width || 130) / 2 - 4;

        const pixelX = 50 + (normX * (maxRadius / (rect.width || 130))) * 100;
        const pixelY = 50 + (normY * (maxRadius / (rect.height || 130))) * 100;

        puck.style.left = `${pixelX}%`;
        puck.style.top = `${pixelY}%`;
        puck.dataset.x = normX;
        puck.dataset.y = normY;
    },

    getPuckPosition: function(wheel) {
        const puck = document.getElementById(`puck-${wheel}`);
        return {
            x: parseFloat(puck.dataset.x || 0),
            y: parseFloat(puck.dataset.y || 0)
        };
    },

    updateFromState: function(state) {
        this.wheels.forEach(wheel => {
            if (state[wheel]) {
                this.setPuckPosition(wheel, state[wheel].x, state[wheel].y);
                const lumaSlider = document.getElementById(`luma-${wheel}`);
                if (lumaSlider) lumaSlider.value = state[wheel].luma;
            }
        });
    }
};
