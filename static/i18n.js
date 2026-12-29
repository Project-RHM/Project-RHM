/* Interface-only translations: grammar source, generated math and answers stay intact. */
(() => {
    const zh = {
        'Visual builder':'可视化题型构建', 'Visual definition':'可视化定义', 'Authoring method':'创建方式',
        'Question type name':'题型名称', 'File name':'文件名', 'Starting point':'创建起点', 'Empty definition':'空白定义',
        '1. Random parameters':'1. 随机参数', '2. Mathematical steps':'2. 数学计算步骤', '3. Question text':'3. 题干',
        '4. Answer and constraints':'4. 答案与约束', 'Add parameter':'添加参数', 'Add step':'添加步骤',
        'Name':'名称', 'Type':'类型', 'Integer':'整数', 'Nonzero integer':'非零整数', 'Nonzero':'非零整数', 'Boolean':'布尔值',
        'Question wording':'题目文字', 'Insert value':'插入变量或表达式', 'Value to insert':'待插入的内容',
        'Use result from':'标准答案来源', 'Add constraint':'添加约束', 'Must be true':'必须为真', 'Must be false':'必须为假',
        'Save question type':'保存题型', 'Open in Configure':'打开配置出题', 'Open in Source':'打开源码',
        'Check':'检查', 'Check passed':'检查通过', 'Changes not checked':'更改尚未检查', 'New visual definition':'新的可视化定义',
        'Saved visual definition':'已保存的可视化定义', 'Saved definition':'已保存的定义', 'Question type saved':'题型已保存', 'Check definition':'请检查定义',
        'Generating questions...':'正在生成题目...', 'Checking and saving...':'正在检查并保存...',
        'Checking definition...':'正在检查定义...', 'Loading definition...':'正在加载定义...', 'Loading library...':'正在加载数学库...',
        'No random parameters':'尚未添加随机参数', 'No mathematical steps':'尚未添加计算步骤',
        'Select answer':'选择标准答案', 'Select value':'选择变量或表达式', 'Incomplete definition':'定义尚未完整',
        'No generation tree available':'尚无生成树', 'Settings changed. Generate again.':'设置已改变，请重新生成。',
        'Generated PGML':'生成的 PGML', 'Copy Rhema':'复制 Rhema',
        'Numbers and sequences':'数值与数列', 'Conditions':'条件', 'Formulas and calculus':'公式与微积分',
        'Polynomials':'多项式', 'Equations':'方程', 'Matrices':'矩阵', 'Vectors':'向量', 'Sets':'集合',
        'Counting and number theory':'计数与数论', 'Add numbers':'数值相加', 'Subtract numbers':'数值相减',
        'Multiply numbers':'数值相乘', 'Divide numbers':'数值相除', 'Quadratic polynomial':'二次多项式',
        'Differentiate polynomial':'多项式求导', 'Evaluate polynomial at a point':'多项式在指定点求值',
        'Power of polynomial':'多项式乘方', 'Degree of polynomial':'多项式次数', 'Select condition':'选择条件',
        'Shared worksheet':'公共练习卷', 'Legacy worksheet':'旧记录（学号未保存）',
        'Student ID:':'学生编号：', 'Loading record...':'正在载入记录...',
        'Download config template':'下载配置模板', 'Import and validate JSON':'导入并验证 JSON',
        'Model':'模型', 'DeepSeek settings':'DeepSeek 设置', 'AI completion':'AI 代码补全',
        'AI off':'AI 已关闭', 'AI ready':'AI 已就绪', 'Requesting suggestion...':'正在请求建议...',
        'Suggestion available':'有可用建议', 'Import and validate a key first.':'请先导入并验证密钥。',
        'Configuration verified and imported.':'配置已验证并导入。',
        'Configuration imported, but the account has insufficient balance.':'配置已导入，但账户余额不足。',
        'Replace the API key placeholder in your configuration file.':'请替换配置文件中的密钥占位内容。',
        'Choose a valid UTF-8 JSON configuration file.':'请选择有效的 UTF-8 JSON 配置文件。',
        'Choose a JSON configuration file of at most 8 KB.':'请选择不超过 8 KB 的 JSON 配置文件。',
        'My question types':'我的题型', 'Available variables':'可用变量', 'Maximum negations':'最多否定数',
        'Question quality':'题目质量', 'Allow constant answers':'允许恒定答案', 'Exclude constant answers':'排除恒定答案',
        'Boolean Demo Flexible':'布尔求值：灵活演示',
        'PG file preview':'PG 文件预览', 'PG file':'PG 文件', 'Drop a .pg file':'拖入 .pg 文件',
        'Choose PG file':'选择 PG 文件', 'Trusted PG files only.':'仅导入可信的 PG 文件。',
        'No file selected':'未选择文件', 'No PG file loaded':'尚未载入 PG 文件',
        'Render':'渲染', 'Rendering...':'正在渲染...', 'Clear':'清空', 'PG source':'PG 源码',
        'PG problem seed':'PG 题目种子', 'Imported PG source':'导入的 PG 源码',
        'Imported PG question preview':'导入的 PG 题目预览', 'Resize file and preview':'调整文件区和预览区宽度',
        'Reading PG file...':'正在读取 PG 文件...', 'Ready to render':'可以开始渲染',
        'Seed changed. Render again.':'种子已更改，请重新渲染。',
        'Choose one .pg file at a time.':'每次请选择一个 .pg 文件。', 'Choose a .pg file.':'请选择 .pg 文件。',
        'The selected file is empty.':'所选文件为空。',
        'The selected file exceeds the PG preview size limit.':'所选文件超过 PG 预览大小限制。',
        'Choose a UTF-8 text PG file.':'请选择 UTF-8 文本格式的 PG 文件。',
        'Choose a complete PG document with DOCUMENT(); and ENDDOCUMENT();.':'请选择包含 DOCUMENT(); 和 ENDDOCUMENT(); 的完整 PG 文件。',
        'PG problem seed must be an integer between 1 and 2147483647.':'PG 题目种子必须是 1 至 2147483647 之间的整数。',
        'Rendered by WeBWorK. No answer fields found.':'已由 WeBWorK 渲染，但未找到答案框。',
        'Create question type':'创建新题型', 'Start from':'创建起点',
        'Basic template':'基础模板', 'Blank':'空白', 'From existing question type':'基于已有题型',
        'Existing question type':'已有题型', 'Standard library - read-only':'标准库，只读',
        'Validate and save':'验证并保存', 'Validating...':'正在验证...', 'Remove API key':'移除 API key',
        'API key verified':'API key 已验证', 'Saved key needs validation':'已保存的密钥需要验证',
        'Verified key: insufficient balance':'密钥已验证，但余额不足', 'API key not configured':'未配置 API key',
        'Saved API key removed.':'已移除保存的 API key。', 'Validating with DeepSeek...':'正在向 DeepSeek 验证...',
        'API key verified and saved.':'API key 已验证并保存。',
        'API key verified and saved, but the account has insufficient balance.':'API key 已验证并保存，但账户余额不足。',
        'Enter a DeepSeek API key.':'请输入 DeepSeek API key。',
        'Enter a complete DeepSeek API key without spaces.':'请输入完整且不含空格的 DeepSeek API key。',
        'Enter your DeepSeek API key':'输入 DeepSeek API key',
        'Validation contacts DeepSeek to check authentication and balance. It does not generate text or send your questions.':'验证会连接 DeepSeek 检查密钥和余额，不生成文本，也不发送题目。',
        'DeepSeek rejected this API key. Your saved key has not been changed.':'DeepSeek 拒绝了这个 API key，原有密钥未被更改。',
        'Could not reach DeepSeek. Your saved key has not been changed.':'无法连接 DeepSeek，原有密钥未被更改。',
        'DeepSeek is rate limiting requests. Try again later.':'DeepSeek 请求过于频繁，请稍后重试。',
        'DeepSeek validation is temporarily unavailable. Your saved key has not been changed.':'DeepSeek 验证暂时不可用，原有密钥未被更改。',
        'Question workspace':'出题工作台', 'New question':'新建题目', 'Question library':'题型库',
        'My presets':'我的预设', 'Recent generations':'生成记录', 'Classic generator':'经典生成器',
        'Classic settings':'经典生成器设置', 'Search question types':'搜索题型',
        'Question settings':'题目设置', 'Configure':'配置出题', 'Rhema source':'编写语法',
        'Question type':'题型', 'Question form':'子题型', 'Number of questions':'生成数量',
        'Advanced settings':'高级设置', 'Output settings':'输出设置', 'Output':'输出',
        'Save as':'预设名称', 'Additional instruction':'附加要求', 'Answer box width':'答案框宽度',
        'Reset settings':'恢复默认', 'Export specification':'导出规范', 'Save preset':'保存预设',
        'Generate questions':'生成题目', 'Student ID (optional for Rhema)':'学生编号（Rhema 可选）',
        'Optional student ID':'学生编号，可选', 'Question preview':'题目预览',
        'Student ID':'学生编号',
        'No questions generated':'尚未生成题目', 'Questions':'题目', 'Generation tree':'生成树',
        'Productions / Attributes':'规则与属性', 'AST / DCST Trees':'AST / DCST 树',
        'Checking renderer':'正在检查渲染服务', 'WeBWorK connected':'WeBWorK 已连接',
        'WeBWorK offline':'WeBWorK 未连接', 'Rendering with WeBWorK...':'正在通过 WeBWorK 渲染...',
        'Rendered by WeBWorK':'由 WeBWorK 渲染', 'Refresh preview':'刷新预览',
        'Check answers':'检查答案', 'Checking answers...':'正在检查答案...',
        'Answer results':'答案结果', 'Correct':'正确', 'Incorrect':'错误', 'Partially correct':'部分正确',
        'Answers changed. Check again.':'答案已更改，请重新检查。',
        'Could not read answer inputs. Refresh the preview.':'无法读取答案，请刷新预览。',
        'Local preview':'本地预览', 'Local preview - not rendered by WeBWorK':'本地预览，非 WeBWorK 渲染',
        'WeBWorK is offline. Start the renderer and refresh.':'WeBWorK 未连接，请启动 renderer 后刷新。',
        'Source changed. Refresh the preview.':'源代码已更改，请刷新预览。',
        'Standard answers':'标准答案', 'Settings changed':'设置已更改', 'Generated successfully':'生成成功',
        'Default settings':'默认配置', 'Saved preset':'已保存的预设', 'Loading settings':'正在加载配置',
        'Source mode available':'请使用代码模式', 'Generation budget':'生成预算',
        'Complexity budget':'复杂度预算', 'Budget preset':'预算预设', 'Custom':'自定义',
        'Lower budget':'较低预算', 'Default':'默认', 'Higher budget':'较高预算',
        'Question parameters':'题型参数', 'Random values':'数值范围', 'Expression operators':'表达式运算符数量',
        'Minimum (optional)':'最少，可选', 'Maximum (optional)':'最多，可选', 'No limit':'不限制',
        'Minimum':'最小值', 'Maximum':'最大值', 'Digits':'位数',
        'Question forms and rule settings':'题目形式与生成规则', 'Expression leaf ranges':'表达式叶节点范围',
        'Leaf values':'叶节点数值', 'Weight':'权重', 'Cost':'消耗预算', 'Generated Rhema':'生成的 Rhema 规范',
        'First term':'首项', 'Common difference':'公差', 'Common ratio':'公比', 'Term index':'项数',
        'Maximum digits':'最大位数', 'Matrix dimension':'矩阵维数', 'Evaluation point':'求值点',
        'Exponent':'指数', 'Question mode':'题型模式', 'Calculus mode':'微积分模式',
        'Vector mode':'向量模式', 'Set mode':'集合模式', 'Root':'根', 'Second root':'第二个根',
        'Mixed':'混合', 'Union':'并集', 'Intersection':'交集', 'Difference':'差集',
        'Random':'随机', 'True':'真', 'False':'假', 'Derivative':'导数', 'Integral':'积分',
        'Dot product':'点积', 'Cross product':'叉积', 'Magnitude':'模长', 'Unit vector':'单位向量',
        'Parallel vector':'平行向量', 'Same direction':'同向', 'Conjugate':'共轭', 'Modulus':'模',
        'Power of i':'i 的幂', 'Arithmetic':'算术', 'Sequences':'数列',
        'Arithmetic sequence: nth term':'等差数列求项', 'Geometric sequence: nth term':'等比数列求项',
        'Arithmetic sequence: sum':'等差数列求和', 'Geometric sequence: sum':'等比数列求和',
        'Boolean evaluation':'布尔表达式求值', 'Boolean equivalence':'布尔表达式等价',
        'Calculus':'微积分', 'Complex numbers':'复数', 'Counting and probability':'计数与概率',
        'Calculus and logic':'微积分与逻辑', 'Determinants':'行列式', 'Eigenvalues and eigenvectors':'特征值与特征向量',
        'Polynomial factoring':'多项式因式分解', 'Inequalities':'不等式', 'Formula operations':'公式运算',
        'Linear equations: fixed forms':'一次方程：固定形式', 'Polynomial operations':'多项式运算',
        'Quadratic equations':'二次方程', 'Limits':'极限', 'Linear equations: expressions':'一次方程：表达式',
        'Linear systems':'线性方程组', 'Logic: classification and transformations':'逻辑分类与变换',
        'Matrix expressions':'矩阵表达式', 'Matrix inverses':'逆矩阵', 'Number theory':'数论',
        'Polynomial expansion':'多项式展开', 'Expansion and factoring':'展开与因式分解',
        'Sequences: two-part questions':'数列：多部分题目', 'Series':'级数', 'Set operations':'集合运算',
        'Vector operations':'向量运算', 'Vector expressions':'向量表达式',
        'Definite integrals':'定积分', 'Applications of the derivative':'导数的应用',
        'Exponentials and logarithms':'指数与对数', 'Lines and circles':'直线与圆',
        'Differential equations':'微分方程', 'Statistics':'统计',
        'Partial fractions':'部分分式', 'Recurrence relations':'递推关系', 'Taylor polynomials':'泰勒多项式',
        'Row reduction and rank':'行化简与秩', 'Number bases':'进位制', 'Trigonometry':'三角函数',
        'Partial derivatives':'偏导数',
        'Probability of events':'事件的概率', 'Modular arithmetic':'模运算', 'Graphs':'图论',
        'The binomial theorem':'二项式定理', 'Numerical methods':'数值方法',
        'Lines and planes in space':'空间直线与平面',
        'Double integrals':'二重积分', 'Implicit differentiation':'隐函数求导', 'Markov chains':'马尔可夫链',
        'Linear regression':'线性回归', 'Complex numbers in polar form':'复数的三角形式',
        'Relations and functions':'关系与函数',
        'Vector calculus':'向量微积分', 'Improper integrals':'反常积分', 'Linear programming':'线性规划',
        'Graph algorithms':'图算法', 'Orthogonality and projections':'正交与投影',
        'Counting principles':'计数原理',
        'Random variables':'随机变量', 'Laplace transforms':'拉普拉斯变换', 'Finite automata':'有限自动机',
        'Power series':'幂级数', 'Optimisation in several variables':'多元函数的最优化',
        'Linear transformations':'线性变换',
        'Fourier series':'傅里叶级数', 'Applications of integration':'积分的应用',
        'Parametric and polar curves':'参数曲线与极坐标曲线', 'Hypothesis tests':'假设检验',
        'Groups':'群', 'Conic sections':'圆锥曲线',
        'The normal distribution':'正态分布', 'Graph colouring':'图的着色', 'Vector spaces':'向量空间',
        'Integrals in polar and spherical coordinates':'极坐标与球坐标下的积分',
        'Techniques of integration':'积分方法', 'Non-homogeneous differential equations':'非齐次微分方程',
        'Limits of indeterminate forms':'未定式的极限', 'Financial mathematics':'金融数学',
        'Diophantine equations':'不定方程', 'Related rates':'相关变化率',
        'Powers of matrices':'矩阵的幂', 'Triangles':'三角形',
        'Polynomial division and roots':'多项式的除法与根', 'Solids':'立体图形', 'Limits of sequences':'数列的极限', 'Circles':'圆', 'Surds':'根式', 'Quadratic forms':'二次型', 'Counting the steps of an algorithm':'算法步数的计算', 'Error-correcting codes':'纠错码', 'Matrix games':'矩阵博弈', 'Hyperbolic functions':'双曲函数', 'Information and entropy':'信息与熵', 'Rings and fields':'环与域', 'Polygons':'多边形', 'Motion in a line':'直线运动', 'Ciphers':'密码',
        'Functions':'函数', 'Forces':'力', 'Work, energy and momentum':'功、能量与动量', 'Numbers in a computer':'计算机中的数', 'Partitions':'分拆', 'Ratio and percentage':'比与百分数',
        'Inverse trigonometric functions':'反三角函数', 'Discrete distributions':'离散分布', 'Transformations of the plane':'平面变换', 'Binary trees and heaps':'二叉树与堆', 'Network flows and project networks':'网络流与工程网络', 'Systems of differential equations':'微分方程组',
        'Sorting and searching':'排序与查找', 'Quadratic residues':'二次剩余', 'Generating functions':'生成函数', 'Electric circuits':'电路', 'Circular motion and oscillations':'圆周运动与振动', 'Dynamic programming':'动态规划',
        'Stacks, queues and postfix expressions':'栈、队列与后缀表达式', 'Hash tables':'散列表', 'Lenses and mirrors':'透镜与面镜',
        'Units and conversions':'单位与换算', 'Waves and sound':'波与声', 'Gas laws':'气体定律',
        'Heat and temperature':'热与温度',
        'Density, pressure and floating':'密度、压强与浮力', 'Logarithmic scales':'对数标度', 'Radioactive decay':'放射性衰变',
        'Refraction of light':'光的折射', 'Magnetic forces, induction and transformers':'磁场力、电磁感应与变压器', 'Solutions and dilution':'溶液与稀释',
        'Projectiles':'抛体运动', 'Electric charges and fields':'电荷与电场', 'Reacting quantities':'化学反应中的量',
        'Clocks and calendars':'时钟与日历',
        'Moments and centres of mass':'力矩与质心', 'Trigonometric identities':'三角恒等式', 'Computer memory and caches':'计算机内存与缓存',
        'Circular motion and gravitation':'圆周运动与万有引力', 'IP networks':'IP 网络', 'Bearings and maps':'方位角与地图',
        'Genetics':'遗传学', 'Simple machines':'简单机械', 'Scheduling':'调度',
        'Arithmetic and algebra':'算术与代数', 'Logic and sets':'逻辑与集合',
        'Calculus and sequences':'微积分与数列', 'Vectors and linear algebra':'向量与线性代数',
        'Other topics':'其他题型', 'No matching question types':'没有匹配的题型',
        'Edit Grammar':'编辑语法', 'Hide Grammar':'收起语法', 'New Grammar':'新建语法',
        'File name':'文件名', 'Create Draft':'创建草稿', 'Cancel':'取消', 'Reload':'重新加载',
        'Check':'检查', 'Save':'保存', 'Saved':'已保存', 'Unsaved changes':'未保存',
        'Generated PGML':'生成的 PGML', 'Read-only until edit mode is enabled':'只读',
        'Copy PGML Code':'复制 PGML', 'Activate Edit Mode':'编辑 PGML', 'Save Changes':'保存修改',
        'Generation failed':'生成失败', 'Generating your question set':'正在生成题目',
        'Building PGML and validating the output…':'正在生成 PGML 并检查输出...',
        'Back to generator':'返回出题', 'Generation history':'生成记录', 'Question set':'题目集',
        'Saved output':'保存的输出', 'Saved PGML':'已保存的 PGML', 'Open edit mode to make changes':'只读',
        'Add context to arithmetic questions':'为算术题添加情境', 'Set API key':'设置 API key',
        'Save API Key':'保存 API key', 'Edit API Key':'修改 API key', 'API key configured':'已配置 API key',
        'Switch language':'切换语言', 'Collapse history sidebar':'折叠侧栏', 'Collapse sidebar':'折叠侧栏',
        'Resize settings and preview':'调整设置区和预览区宽度', 'Resize panels':'调整面板宽度',
        'Expand history sidebar':'展开侧栏', 'Expand sidebar':'展开侧栏',
        'Checking and saving':'正在检查并保存', 'Checking export':'正在检查导出', 'Preset saved':'预设已保存',
        'Exported':'已导出', 'Check settings':'请检查配置', 'Specification exported.':'规范已导出。',
        'Two integer roots':'两个整数根', 'Repeated root':'重根', 'No real roots':'无实根',
        'Two rational roots':'两个有理根', '2 x 2 eigenvalues':'二阶矩阵特征值', '3 x 3 eigenvalues':'三阶矩阵特征值',
        'Characteristic polynomial':'特征多项式', 'Eigenvector':'特征向量',
        'Save the source draft before switching to the form editor.':'请先保存语法草稿，再切换至配置出题。'
    };
    const reverse = new Map(Object.entries(zh).map(([key,value]) => [value,key]));
    let language = 'en';
    try {language = localStorage.getItem('rhema.language') === 'zh' ? 'zh' : 'en';} catch {}
    const blocked = 'script,style,textarea,pre,code,iframe,[data-no-translate],.katex,.rhema-highlight,.rhema-line-numbers';
    function english(value) {
        if (/^\d+ 道题$/.test(value)) return value.replace(' 道题', ' questions');
        const random = value.match(/^数值范围（(\d+)）$/);
        if (random) return `Random values (${random[1]})`;
        const score = value.match(/^得分：(\d+)%（(\d+)\/(\d+) 正确）$/);
        if (score) return `Score: ${score[1]}% (${score[2]}/${score[3]} correct)`;
        return reverse.get(value) || value;
    }
    function translate(value) {
        const key = english(value);
        if (language === 'en') return key;
        if (zh[key]) return zh[key];
        const count = key.match(/^(\d+) questions$/);
        if (count) return `${count[1]} 道题`;
        const random = key.match(/^Random values \((\d+)\)$/);
        if (random) return `数值范围（${random[1]}）`;
        const score = key.match(/^Score: (\d+)% \((\d+)\/(\d+) correct\)$/);
        if (score) return `得分：${score[1]}%（${score[2]}/${score[3]} 正确）`;
        return key;
    }
    const originalText = new WeakMap();
    const originalAttrs = new WeakMap();
    function apply() {
        const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
        let text;
        while ((text = walker.nextNode())) {
            if (text.parentElement?.closest(blocked)) continue;
            const current = text.textContent;
            const previous = originalText.get(text);
            const base = previous && (current === previous || current === translate(previous) || current === (zh[previous] || previous)) ? previous : english(current.trim());
            originalText.set(text, base);
            const next = current.replace(current.trim(), translate(base));
            if (next !== current) text.textContent = next;
        }
        document.querySelectorAll('[placeholder],[title],[aria-label]').forEach(element => {
            if (element.closest(blocked)) return;
            const attrs = originalAttrs.get(element) || {};
            for (const name of ['placeholder','title','aria-label']) {
                if (!element.hasAttribute(name)) continue;
                const current = element.getAttribute(name);
                const previous = attrs[name];
                const base = previous && (current === previous || current === translate(previous) || current === zh[previous])
                    ? previous : english(current);
                attrs[name] = base;
                const next = translate(base);
                if (current !== next) element.setAttribute(name, next);
            }
            originalAttrs.set(element, attrs);
        });
        document.documentElement.lang = language === 'zh' ? 'zh-CN' : 'en';
        for (const button of document.querySelectorAll('#languageToggle, [data-language-toggle]')) {
            if (button.textContent !== (language === 'en' ? '中文' : 'English')) button.textContent = language === 'en' ? '中文' : 'English';
        }
    }
    let scheduled = false;
    function schedule() {
        if (scheduled) return;
        scheduled = true; requestAnimationFrame(() => {scheduled = false; apply();});
    }
    document.addEventListener('DOMContentLoaded', () => {
        for (const button of document.querySelectorAll('#languageToggle, [data-language-toggle]')) button.addEventListener('click', () => {
            language = language === 'en' ? 'zh' : 'en';
            try {localStorage.setItem('rhema.language', language);} catch {}
            apply(); document.dispatchEvent(new Event('rhema:language'));
        });
        new MutationObserver(schedule).observe(document.body, {subtree:true, childList:true, characterData:true});
        apply();
    });
    window.RhemaI18n = {t:translate, language:() => language};
})();
