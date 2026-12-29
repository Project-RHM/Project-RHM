document.addEventListener('DOMContentLoaded', () => {
    const byId = id => document.getElementById(id);
    const select = byId('rhemaGrammarSelect');
    let catalog = [], library = 'all';
    const categories = {
        arithmetic:'Arithmetic and algebra', factoring:'Arithmetic and algebra',
        library_formula:'Arithmetic and algebra', library_linear:'Arithmetic and algebra',
        library_polynomial:'Arithmetic and algebra', library_quadratic:'Arithmetic and algebra',
        linear_equation:'Arithmetic and algebra', polynomial_expand:'Arithmetic and algebra', polynomial_forms:'Arithmetic and algebra',
        exponential_log:'Arithmetic and algebra', partial_fractions:'Arithmetic and algebra',
        boolean:'Logic and sets', boolean_equiv:'Logic and sets', logic_forms:'Logic and sets', set:'Logic and sets',
        calculus:'Calculus and sequences', sequence:'Calculus and sequences', sequence_parts:'Calculus and sequences',
        limits:'Calculus and sequences', series:'Calculus and sequences', derivative_or_boolean:'Calculus and sequences',
        definite_integral:'Calculus and sequences', derivative_applications:'Calculus and sequences',
        differential_equation:'Calculus and sequences', recurrence:'Calculus and sequences',
        taylor:'Calculus and sequences', partial_derivatives:'Calculus and sequences',
        numerical_methods:'Calculus and sequences',
        double_integral:'Calculus and sequences', implicit_differentiation:'Calculus and sequences',
        vector_calculus:'Calculus and sequences', improper_integral:'Calculus and sequences',
        laplace_transform:'Calculus and sequences', power_series:'Calculus and sequences',
        optimization:'Calculus and sequences', fourier_series:'Calculus and sequences',
        integral_applications:'Calculus and sequences', parametric_polar:'Calculus and sequences',
        integral_coordinates:'Calculus and sequences', integration_techniques:'Calculus and sequences',
        nonhomogeneous_ode:'Calculus and sequences', indeterminate_limits:'Calculus and sequences',
        related_rates:'Calculus and sequences', sequence_limits:'Calculus and sequences',
        complex:'Vectors and linear algebra', vector:'Vectors and linear algebra', vector_expr:'Vectors and linear algebra',
        determinant:'Vectors and linear algebra', eigen:'Vectors and linear algebra', linear_system:'Vectors and linear algebra',
        matrix_expr:'Vectors and linear algebra', matrix_inverse:'Vectors and linear algebra',
        row_reduction:'Vectors and linear algebra', lines_planes:'Vectors and linear algebra',
        complex_polar:'Vectors and linear algebra', orthogonality:'Vectors and linear algebra',
        linear_transformations:'Vectors and linear algebra',
        counting:'Other topics', number_theory:'Other topics', inequality:'Other topics',
        analytic_geometry:'Other topics', statistics:'Other topics',
        base_conversion:'Other topics', trigonometry:'Other topics',
        probability:'Other topics', modular_arithmetic:'Other topics', graph_theory:'Other topics',
        binomial_theorem:'Arithmetic and algebra',
        markov_chain:'Other topics', regression:'Other topics', relations:'Logic and sets',
        linear_programming:'Other topics', graph_algorithms:'Other topics', counting_principles:'Other topics',
        random_variables:'Other topics', automata:'Other topics',
        hypothesis_testing:'Other topics', group_theory:'Arithmetic and algebra', conic_sections:'Other topics',
        normal_distribution:'Other topics', graph_coloring:'Other topics', vector_spaces:'Vectors and linear algebra',
        financial_maths:'Arithmetic and algebra', diophantine:'Other topics', matrix_powers:'Vectors and linear algebra',
        triangles:'Other topics', polynomial_roots:'Arithmetic and algebra', solid_geometry:'Other topics',
        circles:'Other topics', surds:'Arithmetic and algebra', quadratic_forms:'Vectors and linear algebra',
        algorithm_analysis:'Other topics', coding_theory:'Other topics', game_theory:'Other topics',
        hyperbolic:'Calculus and sequences', information_theory:'Other topics', rings_fields:'Arithmetic and algebra',
        polygons:'Other topics', kinematics:'Calculus and sequences', cryptography:'Other topics',
        functions:'Arithmetic and algebra', forces:'Calculus and sequences', work_energy:'Calculus and sequences',
        machine_numbers:'Other topics', partitions:'Other topics', proportion:'Arithmetic and algebra',
        inverse_trig:'Calculus and sequences', discrete_distributions:'Other topics', transformations:'Other topics',
        binary_trees:'Other topics', network_flows:'Other topics', ode_systems:'Calculus and sequences',
        sorting:'Other topics', quadratic_residues:'Other topics', generating_functions:'Calculus and sequences',
        circuits:'Calculus and sequences', oscillations:'Calculus and sequences', dynamic_programming:'Other topics',
        stacks_queues:'Other topics', hashing:'Other topics', lenses:'Calculus and sequences',
        units:'Arithmetic and algebra', waves:'Calculus and sequences', gas_laws:'Calculus and sequences',
        heat:'Calculus and sequences',
        fluids:'Calculus and sequences', logarithmic_scales:'Arithmetic and algebra', radioactivity:'Calculus and sequences',
        refraction:'Calculus and sequences', electromagnetism:'Calculus and sequences', solutions:'Arithmetic and algebra',
        projectiles:'Calculus and sequences', electrostatics:'Calculus and sequences', stoichiometry:'Arithmetic and algebra',
        clock_calendar:'Arithmetic and algebra',
        moments:'Calculus and sequences', trig_identities:'Calculus and sequences', memory_systems:'Other topics',
        circular_motion:'Calculus and sequences', ip_networks:'Other topics', bearings:'Other topics',
        genetics:'Other topics', simple_machines:'Calculus and sequences', scheduling:'Other topics'
    };
    const translated = value => window.RhemaI18n?.t(value) || value;
    function updateSelection() {
        const item = catalog.find(item => item.name === select.value);
        byId('workspaceSelection').textContent = document.body.classList.contains('classic-workspace')
            ? 'Classic generator' : (item?.title || select.value || 'Question workspace');
        for (const option of select.options) {
            const info = catalog.find(item => item.name === option.value);
            if (info && !option.dataset.draft) option.textContent = document.body.classList.contains('rhema-source-mode') ? info.name : info.title;
        }
        byId('grammarCatalog').querySelectorAll('[data-grammar]').forEach(button => {
            button.setAttribute('aria-current', String(button.dataset.grammar === select.value));
        });
    }
    function renderCatalog() {
        const container = byId('grammarCatalog'); container.replaceChildren();
        container.setAttribute('aria-label', library === 'presets' ? 'My presets' : 'Question types');
        const query = byId('grammarSearch').value.trim().toLowerCase();
        const groups = new Map();
        for (const item of catalog) {
            if (library === 'presets' && !item.preset) continue;
            if (library === 'all' && item.preset) continue;
            if (query && !`${item.title} ${translated(item.title)} ${item.name}`.toLowerCase().includes(query)) continue;
            const group = item.preset ? 'My presets' : (item.custom ? 'My question types' : (categories[item.name.slice(0,-4)] || 'Other topics'));
            if (!groups.has(group)) groups.set(group, []);
            groups.get(group).push(item);
        }
        for (const [group, items] of groups) {
            const heading = document.createElement('h3'); heading.className = 'catalog-group'; heading.textContent = group;
            container.append(heading);
            for (const item of items) {
                const button = document.createElement('button'); button.type = 'button';
                button.className = 'catalog-item'; button.textContent = item.title;
                button.dataset.grammar = item.name; button.title = item.name;
                button.addEventListener('click', () => {
                    if(!window.rhemaAuthoring.openExisting(item.name))return;
                    setGenerator('ag');
                    updateSelection();
                    closeMobileSidebar();
                }); container.append(button);
            }
        }
        if (!container.childNodes.length) {
            const empty = document.createElement('p'); empty.className = 'catalog-empty'; empty.textContent = 'No matching question types'; container.append(empty);
        }
        updateSelection();
    }
    function setGenerator(mode) {
        const control = document.querySelector(`input[name="generatorMode"][value="${mode}"]`);
        control.checked = true; control.dispatchEvent(new Event('change', {bubbles:true}));
        document.body.classList.toggle('classic-workspace', mode === 'classic');
        document.querySelector('label[for="studentId"]').textContent = mode === 'classic' ? 'Student ID' : 'Student ID (optional for Rhema)';
        byId('studentId').placeholder = mode === 'classic' ? 'Student ID' : 'Optional student ID';
        byId('studentId').required = mode === 'classic';
        if (mode === 'classic') byId('workspaceSelection').textContent = 'Classic generator';
    }
    function navigation(active) {
        for (const button of document.querySelectorAll('.workspace-nav-item')) button.classList.toggle('active', button.id === active);
        byId('grammarLibrary').hidden = ['generationHistoryBtn','classicWorkspaceBtn','pgImportBtn'].includes(active);
        byId('sidebarHistory').hidden = active !== 'generationHistoryBtn';
    }
    function closeMobileSidebar() {
        if (innerWidth <= 768 && !byId('sidebar').classList.contains('collapsed')) byId('sidebarCollapseBtn').click();
    }
    document.addEventListener('rhema:catalog', event => {catalog = event.detail; renderCatalog();});
    document.addEventListener('rhema:preset-saved', event => {
        const name = event.detail.name;
        if (!catalog.some(item => item.name === name)) catalog.push({name, title:name.slice(0,-4).replaceAll('_',' '), custom:true, preset:true});
        renderCatalog();
    });
    document.addEventListener('rhema:source-saved', () => {
        library = 'all'; navigation('questionLibraryBtn'); renderCatalog();
    });
    byId('grammarSearch').addEventListener('input', renderCatalog);
    byId('questionLibraryBtn').addEventListener('click', () => {if(!window.rhemaAuthoring.openExisting())return;library = 'all'; navigation('questionLibraryBtn'); setGenerator('ag'); renderCatalog();});
    byId('presetLibraryBtn').addEventListener('click', () => {if(!window.rhemaAuthoring.openExisting())return;library = 'presets'; navigation('presetLibraryBtn'); setGenerator('ag'); renderCatalog();});
    byId('generationHistoryBtn').addEventListener('click', () => navigation('generationHistoryBtn'));
    byId('classicWorkspaceBtn').addEventListener('click', () => {if(!window.rhemaAuthoring.openClassic())return;navigation('classicWorkspaceBtn'); setGenerator('classic'); closeMobileSidebar();});
    byId('pgImportBtn').addEventListener('click', () => {
        if (!window.rhemaAuthoring.canOpenPreview()) return;
        showContent('pgImportContent'); navigation('pgImportBtn'); closeMobileSidebar();
    });
    byId('historyList').addEventListener('click', event => {if(event.target.closest('.history-item')) closeMobileSidebar();});
    select.addEventListener('change', () => {updateSelection(); stale();});
    for (const id of ['rhemaCount','studentId','rhemaQuestionSelect']) byId(id).addEventListener('input', stale);
    function stale() {
        if (byId('result').style.display === 'none') return;
        byId('previewQuestionCount').textContent = 'Settings changed';
        byId('previewQuestionCount').classList.add('stale');
    }
    document.addEventListener('workspace:settings', stale);
    function rendererState(ready) {
        for (const status of document.querySelectorAll('#rendererConnection, [data-renderer-connection]')) {
            status.dataset.ready = String(ready);
            status.textContent = ready ? 'WeBWorK connected' : 'WeBWorK offline';
        }
    }
    async function checkRenderer() {
        try {const response = await fetch('/api/webwork/status'); const data = await response.json(); rendererState(Boolean(data.available));}
        catch {rendererState(false);}
    }
    function syncOutput() {
        const loading = byId('loading').style.display !== 'none';
        byId('previewPlaceholder').hidden = loading || byId('result').style.display !== 'none' || byId('error').style.display !== 'none';
        byId('generateQuestionsBtn').disabled = loading;
    }
    for (const id of ['result','loading','error']) new MutationObserver(syncOutput).observe(byId(id), {attributes:true, attributeFilter:['style']});
    document.addEventListener('rhema:language', () => {renderCatalog();});
    new MutationObserver(updateSelection).observe(document.body, {attributes:true, attributeFilter:['class']});
    window.workspaceUI = {
        refreshSelection:updateSelection,
        enterCreation(){showContent('generateContent');navigation('');setGenerator('ag');closeMobileSidebar();},
        enterVisual(){showContent('visualBuilderContent');navigation('');closeMobileSidebar();},
        rendererState,
        generated(data) {
            const isRhema = document.querySelector('input[name="generatorMode"]:checked').value === 'ag';
            const count = data.preview?.length || (isRhema ? Number(byId('rhemaCount').value) : null);
            byId('previewQuestionCount').textContent = count ? `${count} questions` : '';
            byId('previewQuestionCount').classList.remove('stale'); syncOutput();
        }
    };
    if (window.lucide) window.lucide.createIcons();
    byId('sidebarHistory').hidden = true;
    setGenerator('ag'); syncOutput(); checkRenderer();
});
