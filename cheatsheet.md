# Cockpit UI Cheatsheet

> Claude 在生成 cockpit-ui 风格代码时,按本 cheatsheet 选择 token 与组件 API。本 cheatsheet 与 `@krasandy/cockpit-ui` 源码 1:1 对齐 — 任何与 cheatsheet 冲突的代码都不是从本 skill 生成。

> **数据源**: 本 cheatsheet 内容必须可在以下文件中 grep 到:
> - `cockpit-ui/src/visual/themes.ts`(token 颜色值)
> - `cockpit-ui/src/visual/ThemeProvider.tsx`(theme 三选项)
> - `cockpit-ui/src/layout/types.ts`(Layout / SplitPane / Grid props)
> - `cockpit-ui/src/data-table/types.ts`(DataTable props)
> - `cockpit-ui/src/i18n/index.tsx`(I18nProvider / useI18n 签名)
>
> 与上述源文件冲突时,以源文件为准。

---

## 三主题 CSS 变量(12 字段,实导出)

实际导出自 `cockpit-ui/src/visual/themes.ts`,所有 12 个字段均可在 `themes[themeName]` 上访问。

| CSS 变量 | light | bigScreenTheme(dark) | brandColor |
|---|---|---|---|
| `--color-primary` | `#1677ff` | `#00d4ff` | `#7c3aed` |
| `--color-primary-hover` | `#4096ff` | `#33dfff` | `#8b5cf6` |
| `--bg-base` | `#f5f7fa` | `#0a0e1a` | `#ffffff` |
| `--bg-container` | `#ffffff` | `#0f1729` | `#ffffff` |
| `--bg-elevated` | `#ffffff` | `#1a2332` | `#faf5ff` |
| `--color-text` | `#1f2937` | `#e8eef7` | `#1f2937` |
| `--color-text-secondary` | `#6b7280` | `#8896ab` | `#6b7280` |
| `--color-success` | `#52c41a` | `#00ff88` | `#10b981` |
| `--color-warning` | `#faad14` | `#ffaa00` | `#f59e0b` |
| `--color-danger` | `#ff4d4f` | `#ff3366` | `#ef4444` |
| `--border-color` | `#e5e7eb` | `#1f2a3d` | `#e5e7eb` |
| `--font-family` | system-ui stack | system-ui stack | system-ui stack |

CSS variable 注入方式(`ThemeProvider` 内部用 `cssVar()` 工具):

```tsx
import { ThemeProvider, cssVar, themes } from '@krasandy/cockpit-ui';

// ThemeProvider 会把 themes[themeName] 注入到 :root + ConfigProvider token
<ThemeProvider defaultTheme="bigScreenTheme">{children}</ThemeProvider>

// 组件中读取:
const primary = cssVar('--color-primary'); // → '#00d4ff'
```

---

## 字号梯度(7 级)

| 变量 | 值 | 用途 |
|---|---|---|
| `--font-size-xs` | 11px | 辅助标签、tooltip |
| `--font-size-sm` | 13px | 次要文本 |
| `--font-size-base` | 14px | 正文 |
| `--font-size-lg` | 16px | 小标题 |
| `--font-size-xl` | 20px | 卡片标题 |
| `--font-size-2xl` | 28px | KPI 数值 |
| `--font-size-3xl` | 36px | 大屏核心 KPI |

## 间距梯度(5 级)

| 变量 | 值 | 用途 |
|---|---|---|
| `--space-xs` | 4px | icon 间距 |
| `--space-sm` | 8px | 元素内边距 |
| `--space-md` | 16px | 卡片内边距、组件间距 |
| `--space-lg` | 24px | 区块间距 |
| `--space-xl` | 32px | 大区块间距 |

## 圆角(3 级)

| 变量 | 值 | 用途 |
|---|---|---|
| `--radius-sm` | 2px | tag、chip |
| `--radius-base` | 4px | 按钮、输入框、卡片 |
| `--radius-lg` | 8px | 弹窗、Drawer |

## 阴影(3 级)

| 变量 | 值 | 用途 |
|---|---|---|
| `--shadow-sm` | `0 1px 2px rgba(0,0,0,0.05)` | chip |
| `--shadow-md` | `0 4px 12px rgba(0,0,0,0.1)` | 卡片 hover |
| `--shadow-lg` | `0 8px 24px rgba(0,0,0,0.15)` | 弹窗 |

---

## 组件 API 速查

### LayoutShell — AppShell 外壳(Slot props)

实导出自 `cockpit-ui/src/layout/LayoutShell.tsx`。

```tsx
import { LayoutShell } from '@krasandy/cockpit-ui';

<LayoutShell
  theme="dark"                        // 'light' | 'dark'  (默认 'dark')
  sidebarWidth={240}                  // px
  headerHeight={56}                   // px
  sidebar={<MySidebar />}
  header={<MyHeader />}
>
  {pageContent}
</LayoutShell>
```

注意:`theme` prop 只接 `'light' | 'dark'`,三主题切换通过 `themes` 对象外层实现(ThemeProvider 默认 `bigScreenTheme`)。

### SplitPane — 可拖拽分栏

实导出自 `cockpit-ui/src/layout/SplitPane.tsx`。

```tsx
import { SplitPane } from '@krasandy/cockpit-ui';

<SplitPane
  left={<MapView />}
  right={<DetailPanel />}
  defaultSplitPercent={65}            // 默认 50
  resizable={true}                    // 可拖拽
  minPercent={20}
  maxPercent={80}
  direction="horizontal"             // 'horizontal' | 'vertical'
  onSplitChange={(p) => console.log(p)}
/>
```

### ResponsiveGrid + GridCell — 不响应式网格

实导出自 `cockpit-ui/src/layout/ResponsiveGrid.tsx`。

```tsx
import { ResponsiveGrid, GridCell } from '@krasandy/cockpit-ui';

<ResponsiveGrid
  preset="bigScreen"                  // 'bigScreen' | 'desktop' | 'mobile'
  rows={6}                            // 覆盖 preset 默认行数
  cols={8}                            // 覆盖 preset 默认列数
  gap={8}                             // px
>
  <GridCell x={1} y={1} w={6} h={6}><MapCanvas /></GridCell>
  <GridCell x={7} y={1} w={2} h={3}><Stats /></GridCell>
</ResponsiveGrid>
```

`preset` 默认网格:
- `bigScreen`: 8×6
- `desktop`: 12×4
- `mobile`: 4×6

### DataTable + DataTable.Toolbar + DataTable.Column — 复合组件

实导出自 `cockpit-ui/src/data-table/`。

```tsx
import { DataTable } from '@krasandy/cockpit-ui';

// Uncontrolled(默认)— 内部维护 pagination/sorter/filter
<DataTable
  dataSource={data}
  stateMode="uncontrolled"           // 'controlled' | 'uncontrolled'
  pageSize={10}
  rowKey="id"
  size="middle"                       // 'small' | 'middle' | 'large'
>
  <DataTable.Toolbar
    title="设备监控"
    showFilter
    showExport
    showRefresh
    searchPlaceholder="搜索设备..."
    onSearch={(v) => console.log(v)}
    onExport={() => console.log('export')}
    onRefresh={() => console.log('refresh')}
  />
  <DataTable.Column dataIndex="name" title="设备名" sorter />
  <DataTable.Column
    dataIndex="status" title="状态"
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

### ThemeProvider + useTheme — 三主题切换

实导出自 `cockpit-ui/src/visual/ThemeProvider.tsx` + `themes.ts`。

```tsx
import { ThemeProvider, useTheme, themes } from '@krasandy/cockpit-ui';

<ThemeProvider defaultTheme="bigScreenTheme">  {/* 'light' | 'bigScreenTheme' | 'brandColor' */}
  <Inner />
</ThemeProvider>

function Inner() {
  const { theme, setTheme, tokens } = useTheme();
  // theme: 'light' | 'bigScreenTheme' | 'brandColor'
  // tokens: 12 字段 token 对象
  return (
    <select value={theme} onChange={(e) => setTheme(e.target.value)}>
      <option value="light">亮色</option>
      <option value="bigScreenTheme">暗色 cockpit</option>
      <option value="brandColor">品牌色</option>
    </select>
  );
}
```

### I18nProvider + useI18n(可选 hook)

实导出自 `cockpit-ui/src/i18n/index.tsx`。**真实签名**:`locale=` 不是 `defaultLocale=`,`useI18n()` 不接参。

```tsx
import { I18nProvider, useI18n } from '@krasandy/cockpit-ui';

// Provider — locale + messages + children
<I18nProvider
  locale="zh-CN"                      // 不是 defaultLocale
  messages={{
    'gis.title': 'GIS 总览',
    'gis.online': '在线',
  }}
>
  <App />
</I18nProvider>

// useI18n — 不接参,返回 { locale, setLocale, t }
function GISTitle() {
  const { t, locale, setLocale } = useI18n();
  return <h1>{t('gis.title')}</h1>;   // → 'GIS 总览'
}
```

i18n 默认字典(`DEFAULT_DICT`)包含:
- `common.confirm` / `common.cancel` / `common.search` / `common.export` / `common.refresh`
- `gis.title` / `gis.onlineCount` / `gis.warningCount`
- `bigscreen.title` / `bigscreen.deviceTotal` / `bigscreen.onlineRate`
- `table.toolbar.title`

---

## 反模式(不要这样做)

- ❌ 不要 hardcode 颜色:`color: #00d4ff` → 用 `var(--color-primary)`
- ❌ 不要混用 px 与 token:全部用 token 让主题切换工作
- ❌ 不要引用本 cheatsheet 不存在的类名(如 `hover-elevate` / `click-pulse` 等)— 当前源码未实现
- ❌ 不要引用本 cheatsheet 不存在的 keyframe(如 `pulse-line` / `halo` / `marquee` 等)— 当前源码未实现
- ❌ 不要给 cockpit 风格加渐变背景:渐变违例(README 风格纪律)

---

## 关于"交互类名 / 动画"词汇

> 当前 `cockpit-ui` 包内**未实现**任何全局交互类名(`.hover-elevate` 等)和 keyframe(`@keyframes pulse-line` 等)。
>
> 仅有的过渡效果:
> - `LayoutShell.module.css` 第 54 行:`transition: background-color 0.2s ease;`
> - `SplitPane.module.css` 第 26 行:`transition: background-color 0.15s ease;`
>
> 上述词汇**不要写进生成的代码**,否则编译/运行时会失败。Cheatsheet 列为"未来扩展"项,等 cockpit-ui 真正实现后才会启用。
