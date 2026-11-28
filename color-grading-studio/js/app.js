/**
 * PRISMGRADE STUDIO - MAIN APPLICATION ORCHESTRATOR
 * Complete DOM binding, UI events, undo/redo history, split wipe, and workflow loop.
 */

document.addEventListener('DOMContentLoaded', () => {
    window.App = {
        state: window.ColorEngine.defaultState(),
        historyStack: [],
        historyIndex: -1,
        sourceCanvas: null,
        mainCanvas: document.getElementById('main-canvas'),
        compareCanvas: document.getElementById('compare-canvas'),
        viewMode: 'single', // 'single', 'split', 'side'
        splitPos: 0.5,
        isHoldingBefore: false,

        init: function() {
            // Setup source sample image
            this.loadSampleImage('portrait');

            // Initialize Modules
            window.ColorWheels.init(this.onWheelChange.bind(this));
            window.ToneCurves.init(this.onCurveChange.bind(this));
            window.VisualScopes.init();

            // Bind UI Listeners
            this.bindPrimaryControls();
            this.bindHSLControls();
            this.bindViewControls();
            this.bindPresetsUI();
            this.bindHistoryUI();
            this.bindModalsAndExport();
            this.bindDragAndDrop();
            this.bindKeyboardShortcuts();

            // Push Initial History State
            this.pushHistory('Initial Image');
            this.toast('PrismGrade Studio Pro Ready', 'info');
        },

        loadSampleImage: function(sampleType) {
            this.sourceCanvas = window.SampleImageGenerator.generateSample(sampleType);
            const nameEl = document.getElementById('current-image-name');
            const dimEl = document.getElementById('image-dimensions');

            const names = {
                portrait: 'Cinematic Portrait',
                sunset: 'Golden Hour Sunset',
                cyberpunk: 'Neon Cyberpunk',
                nature: 'Misty Forest',
                chart: 'Color Calibration Chart'
            };

            if (nameEl) nameEl.innerHTML = `<i class="fa-solid fa-image"></i> Sample: ${names[sampleType] || sampleType}`;
            if (dimEl) dimEl.textContent = `${this.sourceCanvas.width} x ${this.sourceCanvas.height}`;

            this.render();
        },

        loadCustomImage: function(file) {
            const reader = new FileReader();
            reader.onload = (e) => {
                const img = new Image();
                img.onload = () => {
                    const canvas = document.createElement('canvas');
                    canvas.width = img.width;
                    canvas.height = img.height;
                    const ctx = canvas.getContext('2d');
                    ctx.drawImage(img, 0, 0);

                    this.sourceCanvas = canvas;
                    document.getElementById('current-image-name').innerHTML = `<i class="fa-solid fa-file-image"></i> ${file.name}`;
                    document.getElementById('image-dimensions').textContent = `${img.width} x ${img.height}`;

                    this.render();
                    this.pushHistory(`Imported ${file.name}`);
                    this.toast(`Loaded image: ${file.name}`);
                };
                img.src = e.target.result;
            };
            reader.readAsDataURL(file);
        },

        render: function() {
            if (!this.sourceCanvas || !this.mainCanvas) return;

            // Render Graded Image onto Main Canvas
            if (this.isHoldingBefore) {
                // Temporary view original
                const ctx = this.mainCanvas.getContext('2d');
                this.mainCanvas.width = this.sourceCanvas.width;
                this.mainCanvas.height = this.sourceCanvas.height;
                ctx.drawImage(this.sourceCanvas, 0, 0);
            } else {
                window.ColorEngine.processImage(this.sourceCanvas, this.mainCanvas, this.state);
            }

            // Update Split Wipe / Compare views
            this.updateCompareView();

            // Update Visual Scopes Telemetry
            window.VisualScopes.renderScopes(this.mainCanvas);
        },

        updateCompareView: function() {
            const splitContainer = document.getElementById('split-wipe-container');
            const splitLine = document.getElementById('split-line');

            if (this.viewMode === 'split') {
                splitContainer.classList.remove('hidden');
                this.compareCanvas.classList.add('hidden');

                // Render Split Overlay
                const pct = this.splitPos * 100;
                splitLine.style.left = `${pct}%`;

                // Clip original image on left side
                const ctx = this.mainCanvas.getContext('2d');
                const w = this.mainCanvas.width;
                const h = this.mainCanvas.height;
                const splitPx = w * this.splitPos;

                ctx.save();
                ctx.beginPath();
                ctx.rect(0, 0, splitPx, h);
                ctx.clip();
                ctx.drawImage(this.sourceCanvas, 0, 0);
                ctx.restore();
            } else if (this.viewMode === 'side') {
                splitContainer.classList.add('hidden');
                this.compareCanvas.classList.remove('hidden');

                // Render Original image onto Compare Canvas
                this.compareCanvas.width = this.sourceCanvas.width;
                this.compareCanvas.height = this.sourceCanvas.height;
                const ctxComp = this.compareCanvas.getContext('2d');
                ctxComp.drawImage(this.sourceCanvas, 0, 0);
            } else {
                splitContainer.classList.add('hidden');
                this.compareCanvas.classList.add('hidden');
            }
        },

        // BIND PRIMARY CONTROL SLIDERS
        bindPrimaryControls: function() {
            const sliders = [
                { id: 'slider-temp', prop: 'temp', valId: 'val-temp' },
                { id: 'slider-tint', prop: 'tint', valId: 'val-tint' },
                { id: 'slider-exposure', prop: 'exposure', valId: 'val-exposure', format: v => (v > 0 ? '+' : '') + parseFloat(v).toFixed(2) },
                { id: 'slider-contrast', prop: 'contrast', valId: 'val-contrast' },
                { id: 'slider-highlights', prop: 'highlights', valId: 'val-highlights' },
                { id: 'slider-shadows', prop: 'shadows', valId: 'val-shadows' },
                { id: 'slider-whites', prop: 'whites', valId: 'val-whites' },
                { id: 'slider-blacks', prop: 'blacks', valId: 'val-blacks' },
                { id: 'slider-vibrance', prop: 'vibrance', valId: 'val-vibrance' },
                { id: 'slider-saturation', prop: 'saturation', valId: 'val-saturation' },

                // Split Toning
                { id: 'slider-split-shadow-hue', prop: 'splitShadowHue', valId: 'val-split-shadow-hue', format: v => v + '°' },
                { id: 'slider-split-shadow-sat', prop: 'splitShadowSat', valId: 'val-split-shadow-sat' },
                { id: 'slider-split-high-hue', prop: 'splitHighHue', valId: 'val-split-high-hue', format: v => v + '°' },
                { id: 'slider-split-high-sat', prop: 'splitHighSat', valId: 'val-split-high-sat' },
                { id: 'slider-split-balance', prop: 'splitBalance', valId: 'val-split-balance' },

                // FX
                { id: 'slider-vignette-amount', prop: 'vignetteAmount', valId: 'val-vignette-amount' },
                { id: 'slider-vignette-mid', prop: 'vignetteMidpoint', valId: 'val-vignette-mid' },
                { id: 'slider-vignette-feather', prop: 'vignetteFeather', valId: 'val-vignette-feather' },
                { id: 'slider-grain-amount', prop: 'grainAmount', valId: 'val-grain-amount' },
                { id: 'slider-grain-size', prop: 'grainSize', valId: 'val-grain-size' },
                { id: 'slider-sharpness', prop: 'sharpness', valId: 'val-sharpness' }
            ];

            sliders.forEach(item => {
                const slider = document.getElementById(item.id);
                const valEl = document.getElementById(item.valId);
                if (!slider) return;

                slider.addEventListener('input', () => {
                    const val = parseFloat(slider.value);
                    this.state[item.prop] = val;
                    if (valEl) valEl.textContent = item.format ? item.format(val) : val;
                    this.render();
                });

                slider.addEventListener('change', () => {
                    this.pushHistory(`Changed ${item.prop}`);
                });

                // Double click to reset slider to default
                slider.previousElementSibling?.addEventListener('dblclick', () => {
                    slider.value = slider.defaultValue;
                    const defVal = parseFloat(slider.value);
                    this.state[item.prop] = defVal;
                    if (valEl) valEl.textContent = item.format ? item.format(defVal) : defVal;
                    this.render();
                    this.pushHistory(`Reset ${item.prop}`);
                });
            });

            // Section Reset Buttons
            document.querySelectorAll('.btn-reset-section').forEach(btn => {
                btn.addEventListener('click', () => {
                    const sec = btn.dataset.section;
                    if (sec === 'wb') {
                        this.state.temp = 0; this.state.tint = 0;
                    } else if (sec === 'tone') {
                        this.state.exposure = 0; this.state.contrast = 0;
                        this.state.highlights = 0; this.state.shadows = 0;
                        this.state.whites = 0; this.state.blacks = 0;
                    } else if (sec === 'presence') {
                        this.state.vibrance = 0; this.state.saturation = 0;
                    } else if (sec === 'vignette') {
                        this.state.vignetteAmount = 0; this.state.vignetteMidpoint = 50; this.state.vignetteFeather = 50;
                    } else if (sec === 'grain') {
                        this.state.grainAmount = 0; this.state.grainSize = 1.5;
                    }
                    this.updateUIFromState();
                    this.render();
                    this.pushHistory(`Reset ${sec}`);
                });
            });

            // Global Reset All
            document.getElementById('btn-reset')?.addEventListener('click', () => {
                this.state = window.ColorEngine.defaultState();
                this.updateUIFromState();
                this.render();
                this.pushHistory('Reset All');
                this.toast('All adjustments reset');
            });
        },

        // BIND HSL MIXER
        bindHSLControls: function() {
            const container = document.getElementById('hsl-sliders');
            if (!container) return;

            const colors = [
                { id: 'red', name: 'Red', hex: '#ef4444' },
                { id: 'orange', name: 'Orange', hex: '#f97316' },
                { id: 'yellow', name: 'Yellow', hex: '#eab308' },
                { id: 'green', name: 'Green', hex: '#22c55e' },
                { id: 'aqua', name: 'Aqua', hex: '#06b6d4' },
                { id: 'blue', name: 'Blue', hex: '#3b82f6' },
                { id: 'purple', name: 'Purple', hex: '#a855f7' },
                { id: 'magenta', name: 'Magenta', hex: '#ec4899' }
            ];

            let activeMode = 'hue'; // 'hue', 'sat', 'lum'

            const renderHSLRows = () => {
                container.innerHTML = '';
                colors.forEach(col => {
                    const val = this.state.hsl[col.id][activeMode];
                    const row = document.createElement('div');
                    row.className = 'hsl-row';
                    row.innerHTML = `
                        <div class="hsl-color-dot" style="background-color: ${col.hex};"></div>
                        <span class="hsl-label">${col.name}</span>
                        <input type="range" min="-100" max="100" value="${val}" data-band="${col.id}">
                        <span class="slider-val">${val}</span>
                    `;

                    const input = row.querySelector('input');
                    const valText = row.querySelector('.slider-val');

                    input.addEventListener('input', () => {
                        const v = parseInt(input.value);
                        this.state.hsl[col.id][activeMode] = v;
                        valText.textContent = v;
                        this.render();
                    });

                    input.addEventListener('change', () => {
                        this.pushHistory(`HSL ${col.name} ${activeMode}`);
                    });

                    container.appendChild(row);
                });
            };

            // HSL Subtabs
            const subtabs = document.querySelectorAll('.hsl-subtab');
            subtabs.forEach(tab => {
                tab.addEventListener('click', () => {
                    subtabs.forEach(t => t.classList.remove('active'));
                    tab.classList.add('active');
                    activeMode = tab.dataset.mode;
                    renderHSLRows();
                });
            });

            // Reset HSL
            document.getElementById('btn-reset-hsl')?.addEventListener('click', () => {
                colors.forEach(c => {
                    this.state.hsl[c.id] = { hue: 0, sat: 0, lum: 0 };
                });
                renderHSLRows();
                this.render();
                this.pushHistory('Reset HSL Mixer');
            });

            renderHSLRows();
        },

        onWheelChange: function(wheel, val) {
            this.state[wheel] = val;
            this.render();
        },

        onCurveChange: function(curves) {
            this.state.curves = curves;
            this.render();
        },

        // BIND VIEWPORT & COMPARE CONTROLS
        bindViewControls: function() {
            // View Mode Switches
            const btnSingle = document.getElementById('view-mode-single');
            const btnSplit = document.getElementById('view-mode-split');
            const btnSide = document.getElementById('view-mode-side');

            const setViewMode = (mode) => {
                this.viewMode = mode;
                [btnSingle, btnSplit, btnSide].forEach(b => b?.classList.remove('active'));
                if (mode === 'single') btnSingle?.classList.add('active');
                if (mode === 'split') btnSplit?.classList.add('active');
                if (mode === 'side') btnSide?.classList.add('active');
                this.render();
            };

            btnSingle?.addEventListener('click', () => setViewMode('single'));
            btnSplit?.addEventListener('click', () => setViewMode('split'));
            btnSide?.addEventListener('click', () => setViewMode('side'));

            // Split Line Dragging
            const splitLine = document.getElementById('split-line');
            const canvasViewport = document.getElementById('canvas-viewport');
            let isDraggingWipe = false;

            if (splitLine && canvasViewport) {
                const updateSplitFromMouse = (e) => {
                    const rect = canvasViewport.getBoundingClientRect();
                    const clientX = e.clientX || (e.touches && e.touches[0].clientX);
                    let normX = (clientX - rect.left) / rect.width;
                    this.splitPos = Math.min(0.95, Math.max(0.05, normX));
                    this.render();
                };

                splitLine.addEventListener('mousedown', () => isDraggingWipe = true);
                window.addEventListener('mousemove', (e) => { if (isDraggingWipe) updateSplitFromMouse(e); });
                window.addEventListener('mouseup', () => isDraggingWipe = false);
            }

            // Hold for Before
            const holdBtn = document.getElementById('btn-hold-before');
            if (holdBtn) {
                holdBtn.addEventListener('mousedown', () => { this.isHoldingBefore = true; this.render(); });
                window.addEventListener('mouseup', () => { if (this.isHoldingBefore) { this.isHoldingBefore = false; this.render(); } });
            }

            // Inspector Tabs Switcher
            const inspectorTabs = document.querySelectorAll('.inspector-tab');
            const inspectorPanes = document.querySelectorAll('.inspector-pane');

            inspectorTabs.forEach(tab => {
                tab.addEventListener('click', () => {
                    inspectorTabs.forEach(t => t.classList.remove('active'));
                    inspectorPanes.forEach(p => p.classList.remove('active'));

                    tab.classList.add('active');
                    const targetPane = document.getElementById(tab.dataset.pane);
                    if (targetPane) targetPane.classList.add('active');
                });
            });

            // Sidebar Tabs Switcher (Left)
            const sideTabs = document.querySelectorAll('.sidebar-tabs .tab-btn');
            const sidePanes = document.querySelectorAll('.left-sidebar .tab-pane');

            sideTabs.forEach(tab => {
                tab.addEventListener('click', () => {
                    sideTabs.forEach(t => t.classList.remove('active'));
                    sidePanes.forEach(p => p.classList.remove('active'));

                    tab.classList.add('active');
                    const targetPane = document.getElementById(tab.dataset.tab);
                    if (targetPane) targetPane.classList.add('active');
                });
            });

            // Left Sidebar Collapse
            const leftColBtn = document.getElementById('left-collapse-btn');
            const leftSidebar = document.getElementById('left-sidebar');
            if (leftColBtn && leftSidebar) {
                leftColBtn.addEventListener('click', () => {
                    leftSidebar.classList.toggle('collapsed');
                    leftColBtn.querySelector('i').className = leftSidebar.classList.contains('collapsed') ? 'fa-solid fa-chevron-right' : 'fa-solid fa-chevron-left';
                });
            }
        },

        // BIND PRESETS & USER LOOKS
        bindPresetsUI: function() {
            const populateGrid = (containerId, presetList) => {
                const container = document.getElementById(containerId);
                if (!container) return;

                container.innerHTML = '';
                presetList.forEach(p => {
                    const card = document.createElement('div');
                    card.className = 'preset-card';
                    card.innerHTML = `
                        <div class="preset-preview-box" style="background: ${p.preview};"></div>
                        <span class="preset-name">${p.name}</span>
                    `;

                    card.addEventListener('click', () => {
                        document.querySelectorAll('.preset-card').forEach(c => c.classList.remove('active'));
                        card.classList.add('active');

                        // Merge preset state
                        this.state = Object.assign(window.ColorEngine.defaultState(), JSON.parse(JSON.stringify(p.state)));
                        this.updateUIFromState();
                        this.render();
                        this.pushHistory(`Preset: ${p.name}`);
                        this.toast(`Applied Look: ${p.name}`);
                    });

                    container.appendChild(card);
                });
            };

            populateGrid('preset-grid-cinematic', window.PresetManager.presets.cinematic);
            populateGrid('preset-grid-film', window.PresetManager.presets.film);
            populateGrid('preset-grid-creative', window.PresetManager.presets.creative);

            // User Save Preset
            document.getElementById('btn-save-preset')?.addEventListener('click', () => {
                const name = prompt('Enter a name for your custom look:', 'My Cinema Grade');
                if (name) {
                    window.PresetManager.saveUserPreset(name, this.state);
                    populateGrid('preset-grid-user', window.PresetManager.getUserPresets());
                    this.toast('Custom look saved!');
                }
            });

            populateGrid('preset-grid-user', window.PresetManager.getUserPresets());
        },

        // UNDO / REDO HISTORY STACK
        pushHistory: function(label) {
            // Cut forward history if in middle of stack
            if (this.historyIndex < this.historyStack.length - 1) {
                this.historyStack = this.historyStack.slice(0, this.historyIndex + 1);
            }

            this.historyStack.push({
                label: label,
                state: JSON.parse(JSON.stringify(this.state))
            });
            this.historyIndex = this.historyStack.length - 1;

            this.updateHistoryUI();
        },

        updateHistoryUI: function() {
            const list = document.getElementById('history-list');
            const undoBtn = document.getElementById('btn-undo');
            const redoBtn = document.getElementById('btn-redo');

            if (undoBtn) undoBtn.disabled = this.historyIndex <= 0;
            if (redoBtn) redoBtn.disabled = this.historyIndex >= this.historyStack.length - 1;

            if (!list) return;
            list.innerHTML = '';

            this.historyStack.forEach((item, idx) => {
                const li = document.createElement('li');
                li.className = `history-item ${idx === this.historyIndex ? 'active' : ''}`;
                li.textContent = item.label;

                li.addEventListener('click', () => {
                    this.historyIndex = idx;
                    this.state = JSON.parse(JSON.stringify(this.historyStack[idx].state));
                    this.updateUIFromState();
                    this.render();
                    this.updateHistoryUI();
                });

                list.appendChild(li);
            });
        },

        bindHistoryUI: function() {
            document.getElementById('btn-undo')?.addEventListener('click', () => {
                if (this.historyIndex > 0) {
                    this.historyIndex--;
                    this.state = JSON.parse(JSON.stringify(this.historyStack[this.historyIndex].state));
                    this.updateUIFromState();
                    this.render();
                    this.updateHistoryUI();
                    this.toast('Undo step');
                }
            });

            document.getElementById('btn-redo')?.addEventListener('click', () => {
                if (this.historyIndex < this.historyStack.length - 1) {
                    this.historyIndex++;
                    this.state = JSON.parse(JSON.stringify(this.historyStack[this.historyIndex].state));
                    this.updateUIFromState();
                    this.render();
                    this.updateHistoryUI();
                    this.toast('Redo step');
                }
            });
        },

        // UPDATE ALL SLIDERS & CONTROLS FROM STATE OBJECT
        updateUIFromState: function() {
            // Update Primary Sliders
            const map = [
                { id: 'slider-temp', prop: 'temp', valId: 'val-temp' },
                { id: 'slider-tint', prop: 'tint', valId: 'val-tint' },
                { id: 'slider-exposure', prop: 'exposure', valId: 'val-exposure', format: v => (v > 0 ? '+' : '') + parseFloat(v).toFixed(2) },
                { id: 'slider-contrast', prop: 'contrast', valId: 'val-contrast' },
                { id: 'slider-highlights', prop: 'highlights', valId: 'val-highlights' },
                { id: 'slider-shadows', prop: 'shadows', valId: 'val-shadows' },
                { id: 'slider-whites', prop: 'whites', valId: 'val-whites' },
                { id: 'slider-blacks', prop: 'blacks', valId: 'val-blacks' },
                { id: 'slider-vibrance', prop: 'vibrance', valId: 'val-vibrance' },
                { id: 'slider-saturation', prop: 'saturation', valId: 'val-saturation' },

                { id: 'slider-split-shadow-hue', prop: 'splitShadowHue', valId: 'val-split-shadow-hue', format: v => v + '°' },
                { id: 'slider-split-shadow-sat', prop: 'splitShadowSat', valId: 'val-split-shadow-sat' },
                { id: 'slider-split-high-hue', prop: 'splitHighHue', valId: 'val-split-high-hue', format: v => v + '°' },
                { id: 'slider-split-high-sat', prop: 'splitHighSat', valId: 'val-split-high-sat' },
                { id: 'slider-split-balance', prop: 'splitBalance', valId: 'val-split-balance' },

                { id: 'slider-vignette-amount', prop: 'vignetteAmount', valId: 'val-vignette-amount' },
                { id: 'slider-vignette-mid', prop: 'vignetteMidpoint', valId: 'val-vignette-mid' },
                { id: 'slider-vignette-feather', prop: 'vignetteFeather', valId: 'val-vignette-feather' },
                { id: 'slider-grain-amount', prop: 'grainAmount', valId: 'val-grain-amount' },
                { id: 'slider-grain-size', prop: 'grainSize', valId: 'val-grain-size' },
                { id: 'slider-sharpness', prop: 'sharpness', valId: 'val-sharpness' }
            ];

            map.forEach(item => {
                const slider = document.getElementById(item.id);
                const valEl = document.getElementById(item.valId);
                if (slider && this.state[item.prop] !== undefined) {
                    slider.value = this.state[item.prop];
                    if (valEl) valEl.textContent = item.format ? item.format(this.state[item.prop]) : this.state[item.prop];
                }
            });

            // Update Wheels & Curves
            window.ColorWheels.updateFromState(this.state);
            window.ToneCurves.updateFromState(this.state.curves);
        },

        // EXPORT & MODALS
        bindModalsAndExport: function() {
            const modalSamples = document.getElementById('modal-samples');
            const modalExport = document.getElementById('modal-export');

            // Open Samples Modal
            document.getElementById('btn-sample-select')?.addEventListener('click', () => {
                modalSamples.classList.remove('hidden');
            });
            document.getElementById('modal-samples-close')?.addEventListener('click', () => {
                modalSamples.classList.add('hidden');
            });

            // Sample Selection Cards
            document.querySelectorAll('.sample-card').forEach(card => {
                card.addEventListener('click', () => {
                    document.querySelectorAll('.sample-card').forEach(c => c.classList.remove('active'));
                    card.classList.add('active');
                    this.loadSampleImage(card.dataset.sample);
                    modalSamples.classList.add('hidden');
                    this.pushHistory(`Loaded ${card.dataset.sample} sample`);
                });
            });

            // Open Export Image Modal
            document.getElementById('btn-export-image')?.addEventListener('click', () => {
                modalExport.classList.remove('hidden');
            });
            document.getElementById('modal-export-close')?.addEventListener('click', () => modalExport.classList.add('hidden'));
            document.getElementById('modal-export-cancel')?.addEventListener('click', () => modalExport.classList.add('hidden'));

            // Do Download Image
            document.getElementById('btn-do-export-image')?.addEventListener('click', () => {
                const filename = document.getElementById('export-filename').value || 'PrismGrade_Export';
                const format = document.getElementById('export-format').value;
                const quality = parseInt(document.getElementById('export-quality').value) / 100;

                const link = document.createElement('a');
                link.download = `${filename}.${format === 'jpeg' ? 'jpg' : format}`;
                link.href = this.mainCanvas.toDataURL(`image/${format}`, quality);
                link.click();

                modalExport.classList.add('hidden');
                this.toast('Image exported successfully!');
            });

            // Export 3D LUT (.cube)
            document.getElementById('btn-export-lut')?.addEventListener('click', () => {
                window.LUTExporter.exportLUT(this.state, 17, 'PrismGrade_Look.cube');
                this.toast('Exported 3D LUT (.cube) file!');
            });

            // Custom Image Upload Input
            document.getElementById('image-upload')?.addEventListener('change', (e) => {
                if (e.target.files && e.target.files[0]) {
                    this.loadCustomImage(e.target.files[0]);
                }
            });
        },

        // CANVAS DRAG AND DROP
        bindDragAndDrop: function() {
            const wrapper = document.getElementById('canvas-wrapper');
            if (!wrapper) return;

            wrapper.addEventListener('dragover', (e) => {
                e.preventDefault();
                wrapper.style.borderColor = 'var(--accent-amber)';
            });

            wrapper.addEventListener('dragleave', () => {
                wrapper.style.borderColor = 'transparent';
            });

            wrapper.addEventListener('drop', (e) => {
                e.preventDefault();
                wrapper.style.borderColor = 'transparent';

                if (e.dataTransfer.files && e.dataTransfer.files[0]) {
                    this.loadCustomImage(e.dataTransfer.files[0]);
                }
            });
        },

        // KEYBOARD SHORTCUTS
        bindKeyboardShortcuts: function() {
            window.addEventListener('keydown', (e) => {
                // Ignore if typing in text input
                if (e.target.tagName === 'INPUT' && e.target.type === 'text') return;

                if (e.code === 'Space') {
                    e.preventDefault();
                    this.isHoldingBefore = !this.isHoldingBefore;
                    this.render();
                } else if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'z') {
                    e.preventDefault();
                    if (e.shiftKey) document.getElementById('btn-redo')?.click();
                    else document.getElementById('btn-undo')?.click();
                } else if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'y') {
                    e.preventDefault();
                    document.getElementById('btn-redo')?.click();
                }
            });
        },

        // TOAST NOTIFICATIONS
        toast: function(msg, type = 'info') {
            const container = document.getElementById('toast-container');
            if (!container) return;

            const toast = document.createElement('div');
            toast.className = 'toast';
            toast.innerHTML = `<i class="fa-solid fa-check-circle" style="color: var(--accent-amber);"></i> ${msg}`;

            container.appendChild(toast);
                setTimeout(() => {
                    toast.style.opacity = '0';
                    toast.style.transform = 'translateX(100%)';
                    setTimeout(() => toast.remove(), 300);
                }, 2500);
        }
    };

    window.App.init();
});
