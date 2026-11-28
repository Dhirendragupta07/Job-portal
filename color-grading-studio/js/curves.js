/**
 * PRISMGRADE STUDIO - INTERACTIVE TONE CURVES CONTROLLER
 * Spline editor for Master RGB, Red, Green, and Blue channels.
 */

window.ToneCurves = {
    init: function(onCurveChange) {
        this.onCurveChange = onCurveChange;
        this.currentChannel = 'rgb';

        this.points = {
            rgb: [{x:0, y:0}, {x:1, y:1}],
            r:   [{x:0, y:0}, {x:1, y:1}],
            g:   [{x:0, y:0}, {x:1, y:1}],
            b:   [{x:0, y:0}, {x:1, y:1}]
        };

        this.canvas = document.getElementById('curve-canvas');
        if (!this.canvas) return;
        this.ctx = this.canvas.getContext('2d');

        this.bindEvents();
        this.render();
    },

    bindEvents: function() {
        // Channel Buttons
        const btns = document.querySelectorAll('.btn-channel');
        btns.forEach(btn => {
            btn.addEventListener('click', (e) => {
                btns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                this.currentChannel = btn.dataset.channel;
                this.render();
            });
        });

        // Reset Current Curve Button
        const resetBtn = document.getElementById('btn-reset-curve');
        if (resetBtn) {
            resetBtn.addEventListener('click', () => {
                this.points[this.currentChannel] = [{x:0, y:0}, {x:1, y:1}];
                this.render();
                if (this.onCurveChange) this.onCurveChange(this.points);
            });
        }

        // Canvas Interactions (Add, Drag, Delete Points)
        let draggedIndex = -1;

        const getCanvasCoords = (e) => {
            const rect = this.canvas.getBoundingClientRect();
            const clientX = e.clientX || (e.touches && e.touches[0].clientX);
            const clientY = e.clientY || (e.touches && e.touches[0].clientY);

            const x = Math.min(1, Math.max(0, (clientX - rect.left) / rect.width));
            const y = Math.min(1, Math.max(0, 1 - (clientY - rect.top) / rect.height));
            return { x, y };
        };

        this.canvas.addEventListener('mousedown', (e) => {
            const pos = getCanvasCoords(e);
            const currentPoints = this.points[this.currentChannel];

            // Check if clicked an existing point
            draggedIndex = currentPoints.findIndex(p => {
                const dx = p.x - pos.x;
                const dy = p.y - pos.y;
                return Math.sqrt(dx * dx + dy * dy) < 0.08;
            });

            // If clicked empty space on curve, add point
            if (draggedIndex === -1) {
                currentPoints.push({ x: pos.x, y: pos.y });
                currentPoints.sort((a, b) => a.x - b.x);
                draggedIndex = currentPoints.findIndex(p => Math.abs(p.x - pos.x) < 0.01);
                this.render();
                if (this.onCurveChange) this.onCurveChange(this.points);
            }
        });

        window.addEventListener('mousemove', (e) => {
            if (draggedIndex !== -1) {
                const pos = getCanvasCoords(e);
                const currentPoints = this.points[this.currentChannel];

                // First point fixed at x=0, last at x=1
                if (draggedIndex === 0) {
                    currentPoints[0].y = pos.y;
                } else if (draggedIndex === currentPoints.length - 1) {
                    currentPoints[currentPoints.length - 1].y = pos.y;
                } else {
                    currentPoints[draggedIndex].x = pos.x;
                    currentPoints[draggedIndex].y = pos.y;
                }

                currentPoints.sort((a, b) => a.x - b.x);
                draggedIndex = currentPoints.findIndex(p => Math.abs(p.x - pos.x) < 0.02 && Math.abs(p.y - pos.y) < 0.02);

                this.render();
                if (this.onCurveChange) this.onCurveChange(this.points);
            }
        });

        window.addEventListener('mouseup', () => {
            draggedIndex = -1;
        });

        // Double click to remove point
        this.canvas.addEventListener('dblclick', (e) => {
            const pos = getCanvasCoords(e);
            const currentPoints = this.points[this.currentChannel];

            if (currentPoints.length <= 2) return;

            const removeIdx = currentPoints.findIndex((p, idx) => {
                if (idx === 0 || idx === currentPoints.length - 1) return false;
                const dx = p.x - pos.x;
                const dy = p.y - pos.y;
                return Math.sqrt(dx * dx + dy * dy) < 0.08;
            });

            if (removeIdx !== -1) {
                currentPoints.splice(removeIdx, 1);
                this.render();
                if (this.onCurveChange) this.onCurveChange(this.points);
            }
        });
    },

    render: function() {
        if (!this.canvas) return;
        const w = this.canvas.width;
        const h = this.canvas.height;
        const ctx = this.ctx;

        ctx.clearRect(0, 0, w, h);

        // Background Grid
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.06)';
        ctx.lineWidth = 1;
        for (let i = 1; i < 4; i++) {
            const pos = (i / 4) * w;
            ctx.beginPath();
            ctx.moveTo(pos, 0); ctx.lineTo(pos, h);
            ctx.moveTo(0, pos); ctx.lineTo(w, pos);
            ctx.stroke();
        }

        // Diagonal Linear Reference Line
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.15)';
        ctx.setLineDash([4, 4]);
        ctx.beginPath();
        ctx.moveTo(0, h);
        ctx.lineTo(w, 0);
        ctx.stroke();
        ctx.setLineDash([]);

        // Determine Spline Stroke Color based on active channel
        let color = '#ffffff';
        if (this.currentChannel === 'r') color = '#ef4444';
        else if (this.currentChannel === 'g') color = '#22c55e';
        else if (this.currentChannel === 'b') color = '#3b82f6';

        // Draw Spline Curve
        const points = this.points[this.currentChannel];
        const lut = window.ColorEngine.buildCurveLUT(points);

        ctx.strokeStyle = color;
        ctx.lineWidth = 2.5;
        ctx.beginPath();

        for (let x = 0; x < w; x++) {
            const normX = Math.round((x / w) * 255);
            const normY = lut[normX] / 255;
            const canvasY = h - normY * h;

            if (x === 0) ctx.moveTo(x, canvasY);
            else ctx.lineTo(x, canvasY);
        }
        ctx.stroke();

        // Draw Control Points
        points.forEach((p) => {
            const px = p.x * w;
            const py = h - p.y * h;

            ctx.fillStyle = color;
            ctx.beginPath();
            ctx.arc(px, py, 6, 0, Math.PI * 2);
            ctx.fill();

            ctx.strokeStyle = '#0d0f14';
            ctx.lineWidth = 2;
            ctx.stroke();
        });
    },

    updateFromState: function(curvesState) {
        if (curvesState) {
            this.points = JSON.parse(JSON.stringify(curvesState));
            this.render();
        }
    }
};
