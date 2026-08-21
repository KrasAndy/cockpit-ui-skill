# Cockpit UI Skill

> 暗色 cockpit 风格的 UI/UX 词匵与组件库 — 8 类交互词汇 + 8 动画词汇 + 三主题 token + Layout primitives + DataTable compound。npm 包 + GitHub starter 模板 + 本 skill 三位一体。

[![npm](https://img.shields.io/badge/npm-%40krasandy%2Fcockpit--ui-lightgrey)](https://github.com/KrasAndy/cockpit-ui#readme)
[![license](https://img.shields.io/badge/license-MIT-green)](./LICENSE)
[![version](https://img.shields.io/badge/version-0.1.0-orange)]()

---

## 📑 目录

- [这是什么](#这是什么)
- [快速上手](#快速上手)
- [三个交付物](#三个交付物)
- [核心交付物详情](#核心交付物详情)
  - [Layout primitives](#layout-primitives)
  - [DataTable compound](#datatable-compound)
  - [Visual Style System](#visual-style-system)
- [8 个交互类名](#8-个交互类名)
- [8 个动画 keyframe](#8-个动画-keyframe)
- [三主题 token 表](#三主题-token-表)
- [设计梯度](#设计梯度)
- [i18n hook](#i18n-hook)
- [7 个 PageTemplate](#7-个-pagetemplate)
- [Cheatsheet](#cheatsheet)
- [架构原则](#架构原则)
- [常见问题](#常见问题)
- [License](#license)

---

## 这是什么

为开发**暗色 cockpit 风格驾驶舱 UI**的开发者准备的全套工具包:

| 需求 | 解决方式 |
|---|---|
| 想快速启动一个 cockpit 风格应用 | `npx degit KrasAndy/cockpit-starter my-app` |
| 想引入 cockpit UI 组件到现有项目 | `npm install @krasandy/cockpit-ui`(待 npm publish) |
| 想让 Claude 帮你写 cockpit 风格代码 | 把本仓库 `~/.claude/skills/cockpit-ui` |

目标用户:**能源/工业驾驶舱开发者**、**暗色 dashboard 设计者**、**B 端 SaaS 前端工程师**。

> **npm 包状态**:`@krasandy/cockpit-ui` v0.1.0 已构建并 push 到 [GitHub](https://github.com/KrasAndy/cockpit-ui),目前**未发布到 npm**。需要本地引用时,用 `file:../krasandy-cockpit-ui` 协议。本 README 顶部 badge 暂为灰色占位。

---

## 快速上手

### 方式 1: 用 starter 模板(推荐)

```bash
npx degit KrasAndy/cockpit-starter my-app
cd my-app
npm install
npm run dev
# 打开 http://localhost:5173 → 默认进入 /gis 路由
```

会得到:
- 完整的 AppShell(Sidebar + Header + 三主题切换)
- 7 个 PageTemplate(GIS / BigScreen / PersonnelRealtime / TrackPlayback / LocationOverview / DeviceDetail / PipelineMap)
- Storybook 主题快照

### 方式 2: 装 npm 包到自己项目(待发布)

```bash
# 当前 cockpit-ui 未发布到 npm,请用 file: 协议引用本地构建产物
npm install @krasandy/cockpit-ui  # 待发布
# 或本地引用:
npm install file:../krasandy-cockpit-ui
```

```tsx
import { LayoutShell, ThemeProvider, DataTable, themes } from '@krasandy/cockpit-ui';
import '@krasandy/cockpit-ui/styles.css';

export function App() {
  return (
    <ThemeProvider defaultTheme="bigScreenTheme">
      <LayoutShell sidebar={<MySidebar />} header={<MyHeader />}>
        <MyPage />
      </LayoutShell>
    </ThemeProvider>
  );
}
```

### 方式 3: 让 Claude 用本 skill 帮你写

```bash
gh repo clone KrasAndy/cockpit-ui-skill ~/.claude/skills/cockpit-ui
```

然后在 Claude Code 里说"帮我写一个 cockpit 风格的暗色驾驶舱",它会自动加载 `SKILL.md` + `cheatsheet.md` + `demo-links.md`,按本 skill 的词匵生成代码。

---

## 三个交付物

| 交付物 | 类型 | 仓库 | 状态 |
|---|---|---|---|
| `@krasandy/cockpit-ui` | npm scoped 包 | https://github.com/KrasAndy/cockpit-ui | v0.1.0 已构建,**未发布 npm** |
| `cockpit-starter` | degit 模板 | https://github.com/KrasAndy/cockpit-starter | v0.1.0 已 push,7 PageTemplate + Storybook |
| `cockpit-ui-skill`(本仓库) | Claude skill 模板 | https://github.com/KrasAndy/cockpit-ui-skill | v0.1.0 词匵 + cheatsheet |

三者关系:
```
cockpit-ui-skill (Claude 加载)
  ↓ 引用 cheatsheet
  ↓ 引用 demo-links → cockpit-starter (本地 demo)
  ↓ 导出词匵 → @krasandy/cockpit-ui (运行时使用)
```

---

## 核心交付物详情

### Layout primitives

三个 slot-props 风格的布局原语,无 prop drilling,无 context 嵌套:

```tsx
import { LayoutShell, SplitPane, ResponsiveGrid, GridCell } from '@krasandy/cockpit-ui';

// LayoutShell: 全屏三段式(sidebar + header + content)
<LayoutShell
  sidebar={<MySidebar />}
  header={<MyHeader />}
  sidebarWidth={240}
  headerHeight={56}
>
  {pageContent}
</LayoutShell>

// SplitPane: 可拖拽分栏(horizontal / vertical)
<SplitPane
  left={<MapView />}
  right={<DetailPanel />}
  defaultSplitPercent={65}
  resizable
  onSplitChange={(p) => console.log(p)}
/>

// ResponsiveGrid: 三 preset(bigScreen / desktop / mobile)
<ResponsiveGrid preset="bigScreen" gap={8}>
  <GridCell x={1} y={1} w={6} h={6}><MapCanvas /></GridCell>
  <GridCell x={7} y={1} w={2} h={3}><Stats /></GridCell>
</ResponsiveGrid>
```

**设计决策(详见对话历史):不做 viewport 响应,大屏/桌面/移动各一套独立 preset**。驾驶舱页面布局复杂,响应式反而降低可观测性。

### DataTable compound

`DataTable.Toolbar` + `DataTable.Column` 复合组件,双模式 state:

```tsx
import { DataTable } from '@krasandy/cockpit-ui';

// Uncontrolled(默认)— 内部维护 pagination/sorter/filter
<DataTable dataSource={data} stateMode="uncontrolled">
  <DataTable.Toolbar title="设备监控" showFilter showExport showRefresh />
  <DataTable.Column dataIndex="name" title="设备名" sorter />
  <DataTable.Column dataIndex="status" title="状态"
    filters={[
      { text: '在线', value: 'online' },
      { text: '告警', value: 'warning' },
    ]}
    onFilter={(value, record) => record.status === value}
    render={(v) => <Tag>{v}</Tag>}
  />
</DataTable>

// Controlled — 外部完全控制
<DataTable dataSource={data} stateMode="controlled" onChange={handleChange}>
  ...
</DataTable>
```

### Visual Style System

三主题并列,没有核心:

```tsx
import { ThemeProvider, useTheme, themes } from '@krasandy/cockpit-ui';

<ThemeProvider defaultTheme="bigScreenTheme">
  <Inner />
</ThemeProvider>

function Inner() {
  const { theme, setTheme, tokens } = useTheme();
  return (
    <select value={theme} onChange={(e) => setTheme(e.target.value)}>
      <option value="light">亮色</option>
      <option value="bigScreenTheme">暗色 cockpit</option>
      <option value="brandColor">品牌色</option>
    </select>
  );
}
```

主题切换时:`CSS variables` 注入 `:root` + `ConfigProvider token` 同步,antd 组件自动跟随。

---

## 8 个交互类名

| 类名 | 用途 | 触发 | CSS 关键属性 |
|---|---|---|---|
| `.hover-elevate` | hover 抬升 + 微缩放 | mouseenter | `transform: translateY(-2px) scale(1.02)` |
| `.hover-glow` | hover 增强发光 | mouseenter | `box-shadow: 0 0 12px var(--color-primary)` |
| `.click-pulse` | click 触发脉冲 | click | `animation: pulse-ring 0.4s ease-out` |
| `.focus-ring` | 键盘 focus 环 | focus-visible | `outline: 2px solid var(--color-primary)` |
| `.drag-handle` | 拖拽抓手(可拖动区域) | dragstart | `cursor: grab / grabbing` |
| `.active-highlight` | active 状态高亮 | active | `border-color: var(--color-primary)` |
| `.dimmed` | 暗化(非激活态) | — | `opacity: 0.4 / filter: grayscale(0.6)` |
| `.lift` | 抬升 + 阴影增强 | active | `box-shadow: 0 8px 24px rgba(0,0,0,0.2)` |

使用:
```tsx
<button className="hover-elevate click-pulse focus-ring">
  操作按钮
</button>
```

---

## 8 个动画 keyframe

| 名称 | 用途 | duration | 适用场景 |
|---|---|---|---|
| `pulse-line` | 线段脉冲流动 | 2s | 地图管线、轨迹、连接线 |
| `pulse-ring` | 同心圆扩散 | 1.5s | 告警点位、辐射范围 |
| `pulse-lens` | 沿线光刃滑动 | 3s | 拓扑归属线、攻击链 |
| `halo` | 光晕呼吸 | 2.5s | 在线设备 hover |
| `glow` | 发光增强 | 1.8s | 数据高亮、选中态 |
| `fade-in` | 淡入 | 0.3s | 弹窗、Drawer、tooltip |
| `lift` | 抬升过渡 | 0.2s | hover / active 状态 |
| `marquee` | 无缝循环滚动 | 30s | 底部公告、滚动列表 |

使用:
```css
.pipe-flow {
  stroke-dasharray: 10 6;
  animation: pulse-line 2s linear infinite;
}
```

---

## 三主题 token 表

| CSS 变量 | light | bigScreenTheme(dark) | brandColor |
|---|---|---|---|
| `--bg-base` | `#f5f7fa` | `#0a0e1a` | `#ffffff` |
| `--bg-container` | `#ffffff` | `#0f1729` | `#ffffff` |
| `--bg-elevated` | `#ffffff` | `#1a2236` | `#f9fafb` |
| `--color-primary` | `#1677ff` | `#00d4ff` | `#7c3aed` |
| `--color-primary-hover` | `#4096ff` | `#33ddff` | `#8b5cf6` |
| `--color-text` | `#1f2937` | `#e2e8f0` | `#111827` |
| `--color-text-secondary` | `#6b7280` | `#94a3b8` | `#6b7280` |
| `--color-success` | `#52c41a` | `#00ff88` | `#10b981` |
| `--color-warning` | `#faad14` | `#ffaa00` | `#f59e0b` |
| `--color-danger` | `#ff4d4f` | `#ff3366` | `#ef4444` |
| `--border-color` | `#e5e7eb` | `#1e293b` | `#e5e7eb` |
| `--font-family` | system-ui | system-ui | system-ui |

CSS variable 注入方式:
```css
:root {
  --bg-base: #0a0e1a; /* bigScreenTheme default */
}
```

**关键工程**:vite library mode 通过 `aggregate.css` 入口把 CSS emit 到 `dist/style.css`,用户用 `import '@krasandy/cockpit-ui/styles.css'` 引入,Netlify 部署不会丢 CSS。

---

## 设计梯度

### 字号梯度(7 级)

```
--font-size-xs    11px  ← 辅助标签、tooltip
--font-size-sm    13px  ← 次要文本
--font-size-base  14px  ← 正文
--font-size-lg    16px  ← 小标题
--font-size-xl    20px  ← 卡片标题
--font-size-2xl   28px  ← KPI 数值
--font-size-3xl   36px  ← 大屏核心 KPI
```

### 间距梯度(5 级)

```
--space-xs    4px   ← icon 间距
--space-sm    8px   ← 元素内边距
--space-md    16px  ← 卡片内边距、组件间距
--space-lg    24px  ← 区块间距
--space-xl    32px  ← 大区块间距
```

### 圆角(3 级)

```
--radius-sm   2px   ← tag、chip
--radius-base 4px   ← 按钮、输入框、卡片
--radius-lg   8px   ← 弹窗、Drawer
```

### 阴影(3 级)

```
--shadow-sm   0 1px 2px rgba(0,0,0,0.05)   ← chip
--shadow-md   0 4px 12px rgba(0,0,0,0.1)    ← 卡片 hover
--shadow-lg   0 8px 24px rgba(0,0,0,0.15)   ← 弹窗
```

---

## i18n hook

可选 hook,不强制使用:

```tsx
import { I18nProvider, useI18n } from '@krasandy/cockpit-ui';

// Provider 注入 locale
<I18nProvider defaultLocale="zh-CN" messages={{
  'zh-CN': { 'gis.title': 'GIS 总览', 'gis.online': '在线' },
  'en-US': { 'gis.title': 'GIS Overview', 'gis.online': 'Online' },
}}>
  <App />
</I18nProvider>

// 组件中用
function GISTitle() {
  const { t, locale } = useI18n();
  return <h1>{t('gis.title')}</h1>;
}
```

**设计决策**:i18n 可选,不内置 — 让 starter 项目按需包装,降低包体积。

---

## 7 个 PageTemplate

通过 `cockpit-starter` 演示 cockpit-ui 全部能力:

| 路由 | 演示组件 | 关键 cheatsheet 词汇 |
|---|---|---|
| `/gis` | MapCanvas + ResponsiveGrid preset="bigScreen" | hover-elevate / pulse-ring |
| `/bigscreen` | ResponsiveGrid preset="bigScreen" + KPI row | lift / glow |
| `/personnel-realtime` | MapCanvas heat colorMode + areaCircles | halo / pulse-ring |
| `/track-playback` | MapCanvas polyline + pointLabels | pulse-line / pulse-lens |
| `/location-overview` | SplitPane + MapCanvas + list | drag-handle / active-highlight |
| `/device-detail` | DataTable compound + Toolbar + Column | hover-glow / click-pulse |
| `/pipeline-map` | MapCanvas + 桩线分布 | pulse-lens / dimmed |

本地启动:
```bash
npx degit KrasAndy/cockpit-starter my-app && cd my-app && npm install && npm run dev
```

> 在线 demo 暂未托管(KrasAndy/cockpit-starter 仓库未启用 GitHub Pages)。

---

## Cheatsheet

加载 [`cheatsheet.md`](./cheatsheet.md) 即可获取完整词匵速查:
- 8 交互类名 + 8 动画 keyframe + 12 字段 token 表
- 字号 7 级 / 间距 5 级 / 圆角 3 级 / 阴影 3 级
- 5 个核心组件 API(LayoutShell / SplitPane / ResponsiveGrid / DataTable / ThemeProvider)
- 5 个反模式(不要 hardcode / 不要混用 px / 不要 inline hover / 不要自创主题色 / 不要渐变背景)

Claude 在生成 cockpit 风格代码时会自动引用本 cheatsheet。

---

## 架构原则

封装自 KrasAndy/大庆油田 AI 智能监查平台的 7 大页面迭代经验(对话记录保留,决策 ID 见 commit history):

| 决策 | 选择 | 替代方案 |
|---|---|---|
| **EncapsulationFormat** | 组合(skill + npm + starter) | 单一 npm 包 / 单一文档 |
| **InteractionVocabulary** | CSS classes + cheatsheet | 组件 props / Storybook addon |
| **LayoutPrimitives** | Slot props + TS strict | render props / Context |
| **VisualStyleSystem** | 三主题并列(无核心) | 一主题 + dark mode |
| **DataTable API** | Compound(Toolbar + Column) | props columns |
| **i18n** | 可选 hook,不内置 | 强制 Provider |
| **ResponsiveGrid** | 三 preset,不响应式 | viewport 自适应 |

---

## 常见问题

### Q:为什么不做 viewport 响应式?
驾驶舱页面布局复杂,响应式会降低可观测性。决策:大屏/桌面/移动各一套独立 preset。

### Q:为什么不用 render props?
Slot props 让组件树更扁平,调试更直观。配合 React DevTools 一目了然。

### Q:为什么 i18n 不内置?
降低包体积,让 starter 项目按需包装。

### Q:Netlify 部署 CSS 丢失怎么办?
vite library mode 已经 emit `dist/style.css`,用户 `import '@krasandy/cockpit-ui/styles.css'` 即可。

### Q:能否只用 npm 包不装 starter?
可以。`file:../krasandy-cockpit-ui` 引用本地构建产物即可。starter 只是为了演示。

### Q:能否自定义主题?
可以。`themes` 对象导出所有 token,你可以在 ThemeProvider 外层包一层自己的 theme。

### Q:TypeScript 支持?
全量严格模式,导出完整 `.d.ts`。

### Q:为什么本仓库是 skill 文件而不是源码?
本 skill 是 Claude 用的**交互词匵 + 设计纪律**,运行时组件代码在 [`@krasandy/cockpit-ui`](https://github.com/KrasAndy/cockpit-ui) 仓库。skill 仓库只承载 Markdown + 一个 publish.sh 脚本。

---

## 版本历史

- **0.1.0**(2026-08-21)— 初始发布
  - LayoutShell / SplitPane / ResponsiveGrid / GridCell
  - DataTable compound
  - ThemeProvider / 三主题
  - i18n 可选 hook
  - cheatsheet 12 字段完整 token 表

详见 [`CHANGELOG.md`](./CHANGELOG.md)

---

## License

MIT © KrasAndy

详见 [`LICENSE`](./LICENSE)