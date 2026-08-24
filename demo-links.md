# Demo Links — Cockpit UI Skill

对应 cockpit-starter 7 个 PageTemplate 的入口。本仓库**不托管在线 demo**(KrasAndy/cockpit-starter 仓库未启用 GitHub Pages)。

## 本地启动(推荐)

```bash
npx degit KrasAndy/cockpit-starter my-app
cd my-app
npm install
npm run dev
# 打开 http://localhost:5173
```

启动后可访问以下路由,验证 cheatsheet 中的组件 API 与主题 token:

| 路由 | 演示组件 | 关键 cheatsheet 词汇 |
|---|---|---|
| `/gis` | MapCanvas + ResponsiveGrid preset="bigScreen" | 三主题 token / ResponsiveGrid |
| `/bigscreen` | ResponsiveGrid + KPI row | 三主题 token / KPI 字号梯度 |
| `/personnel-realtime` | MapCanvas heat colorMode + areaCircles | SplitPane / DataTable |
| `/track-playback` | MapCanvas polyline + pointLabels | SplitPane / DataTable |
| `/location-overview` | SplitPane + MapCanvas + list | SplitPane |
| `/device-detail` | DataTable compound + Toolbar + Column | DataTable compound |
| `/pipeline-map` | MapCanvas + 桩线分布 | ResponsiveGrid |

## Storybook 主题快照

```bash
npx degit KrasAndy/cockpit-starter my-app
cd my-app
npm install
npm run build-storybook
# → storybook-static/ 目录 — 可用任意静态服务器托管
```

或直接 dev 看实时主题切换:

```bash
npm run storybook
# → http://localhost:6006
```

## 验证清单

启动后按 cheatsheet 逐项验证:
- [ ] 切换 light / bigScreenTheme / brandColor 三主题,所有 12 个 token 跟随变化
- [ ] 字号梯度(--font-size-xs 到 --font-size-3xl)生效
- [ ] LayoutShell sidebar + header + content 三段式布局正确
- [ ] SplitPane 拖拽调整左右分栏比例
- [ ] DataTable 复合组件 (DataTable.Toolbar + DataTable.Column) 渲染正常
- [ ] I18nProvider 包裹后 useI18n().t(key) 返回本地化字符串

> **注意**:当前 `@krasandy/cockpit-ui` 包内未实现全局 hover/click 交互类名和 keyframe 动画,验证清单不包含 `.hover-elevate` / `pulse-ring` 等词汇(详见 cheatsheet.md § 反模式)。