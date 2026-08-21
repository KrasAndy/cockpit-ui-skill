# Cockpit UI Cheatsheet

> Claude 在生成 cockpit 风格代码时,会按本 cheatsheet 选择类名、动画、token 与组件 API。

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

使用示例:

```tsx
<button className="hover-elevate click-pulse focus-ring">
  操作按钮
</button>
```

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

使用示例:

```css
.pipe-flow {
  stroke-dasharray: 10 6;
  animation: pulse-line 2s linear infinite;
}
```

## 三主题 CSS 变量表(12 字段完整)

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

## 字号梯度(7 级)

```
--font-size-xs    11px  ← 辅助标签、tooltip
--font-size-sm    13px  ← 次要文本
--font-size-base  14px  ← 正文
--font-size-lg    16px  ← 小标题
--font-size-xl    20px  ← 卡片标题
--font-size-2xl   28px  ← KPI 数值
--font-size-3xl   36px  ← 大屏核心 KPI
```

## 间距梯度(5 级)

```
--space-xs    4px   ← icon 间距
--space-sm    8px   ← 元素内边距
--space-md    16px  ← 卡片内边距、组件间距
--space-lg    24px  ← 区块间距
--space-xl    32px  ← 大区块间距
```

## 圆角(3 级)

```
--radius-sm   2px   ← tag、chip
--radius-base 4px   ← 按钮、输入框、卡片
--radius-lg   8px   ← 弹窗、Drawer
```

## 阴影(3 级)

```
--shadow-sm   0 1px 2px rgba(0,0,0,0.05)   ← chip
--shadow-md   0 4px 12px rgba(0,0,0,0.1)    ← 卡片 hover
--shadow-lg   0 8px 24px rgba(0,0,0,0.15)   ← 弹窗
```

## 组件 API 速查

### LayoutShell

```tsx
<LayoutShell sidebar={<Nav />} header={<TopBar />} sidebarWidth={240} headerHeight={56}>
  {content}
</LayoutShell>
```

### SplitPane

```tsx
<SplitPane left={<MapView />} right={<DetailPanel />} defaultSplitPercent={65} resizable />
```

### ResponsiveGrid + GridCell

```tsx
<ResponsiveGrid preset="bigScreen" gap={8}>
  <GridCell x={1} y={1} w={6} h={6}><MapCanvas /></GridCell>
  <GridCell x={7} y={1} w={2} h={3}><Stats /></GridCell>
</ResponsiveGrid>
```

`preset`: `'bigScreen'` (8x6) / `'desktop'` (12x4) / `'mobile'` (4x6)

### DataTable

```tsx
<DataTable dataSource={data} stateMode="uncontrolled">
  <DataTable.Toolbar title="设备监控" showFilter showExport showRefresh />
  <DataTable.Column dataIndex="name" title="名称" sorter />
  <DataTable.Column dataIndex="status" title="状态"
    filters={[{ text: '在线', value: 'online' }]}
    onFilter={(value, record) => record.status === value}
    render={(v) => <Tag>{v}</Tag>}
  />
</DataTable>
```

`stateMode`: `'uncontrolled'` (默认) / `'controlled'`

### ThemeProvider + useTheme

```tsx
<ThemeProvider defaultTheme="bigScreenTheme">
  <Inner />
</ThemeProvider>

function Inner() {
  const { theme, setTheme, tokens } = useTheme();
  // theme: 'light' | 'bigScreenTheme' | 'brandColor'
}
```

### useI18n(可选)

```tsx
<I18nProvider defaultLocale="zh-CN" messages={{
  'zh-CN': { 'gis.title': 'GIS 总览' },
  'en-US': { 'gis.title': 'GIS Overview' },
}}>
  <App />
</I18nProvider>

const { t, locale } = useI18n();
t('gis.title'); // → 'GIS 总览' 或 'GIS Overview'
```

## 反模式(不要这样做)

- ❌ 不要 hardcode 颜色:`color: #00d4ff` → 用 `var(--color-primary)`
- ❌ 不要混用 px 与 token:全部用 token 让主题切换工作
- ❌ 不要 inline `style={{}}` 控制 hover:用 `.hover-elevate` 类名
- ❌ 不要写自己的大屏主题色:用 `bigScreenTheme` preset
- ❌ 不要给 cockpit 风格加渐变背景:渐变违例(见 README 风格纪律)