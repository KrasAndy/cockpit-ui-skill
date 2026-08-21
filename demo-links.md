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

启动后可访问以下路由,验证 cheatsheet 中的交互类名 + 动画:

| 路由 | 演示组件 | 关键 cheatsheet 词汇 |
|---|---|---|
| `/gis` | MapCanvas + ResponsiveGrid preset="bigScreen" | hover-elevate / pulse-ring |
| `/bigscreen` | ResponsiveGrid + KPI row | lift / glow |
| `/personnel-realtime` | MapCanvas heat colorMode + areaCircles | halo / pulse-ring |
| `/track-playback` | MapCanvas polyline + pointLabels | pulse-line / pulse-lens |
| `/location-overview` | SplitPane + MapCanvas + list | drag-handle / active-highlight |
| `/device-detail` | DataTable compound + Toolbar + Column | hover-glow / click-pulse |
| `/pipeline-map` | MapCanvas + 桩线分布 | pulse-lens / dimmed |

## Storybook 主题快照

```bash
npx degit KrasAndy/cockpit-starter my-app
cd my-app
npm install
npm run build-storybook
# → storybook-static/ 目录(5.5 MB) — 可用任意静态服务器托管
```

或直接 dev 看实时主题切换:

```bash
npm run storybook
# → http://localhost:6006
```

## 验证清单

启动后按 cheatsheet 逐项验证:
- [ ] hover 按钮有抬升效果(`.hover-elevate`)
- [ ] 点击按钮有脉冲反馈(`.click-pulse`)
- [ ] 切换 light / bigScreenTheme / brandColor 三主题,所有 token 跟随变化
- [ ] 地图上的告警点位有 `pulse-ring` 动画
- [ ] 轨迹沿 `pulse-line` 流动
- [ ] SplitPane 拖拽手柄显示 `drag-handle` 光标