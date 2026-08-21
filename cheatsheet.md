# Cockpit UI Cheatsheet

> 完整 cheatsheet 内容由 B.4.2 任务填充。本文件为骨架。

## 8 个交互类名

| 类名 | 用途 | 触发 |
|---|---|---|
| `.hover-elevate` | hover 抬升 + 微缩放 | mouseenter |
| `.hover-glow` | hover 增强发光 | mouseenter |
| `.click-pulse` | click 触发脉冲 | click |
| `.focus-ring` | 键盘 focus 环 | focus-visible |
| `.drag-handle` | 拖拽抓手(可拖动区域) | dragstart |
| `.active-highlight` | active 状态高亮 | active |
| `.dimmed` | 暗化(非激活态) | — |
| `.lift` | 抬升 + 阴影增强 | active |

## 8 个动画 keyframe

| 名称 | 用途 | duration |
|---|---|---|
| `pulse-line` | 线段脉冲流动 | 2s |
| `pulse-ring` | 同心圆扩散 | 1.5s |
| `pulse-lens` | 沿线光刃滑动 | 3s |
| `halo` | 光晕呼吸 | 2.5s |
| `glow` | 发光增强 | 1.8s |
| `fade-in` | 淡入 | 0.3s |
| `lift` | 抬升过渡 | 0.2s |
| `marquee` | 无缝循环滚动 | 30s |

## 三主题 CSS 变量表

| 变量 | light | bigScreenTheme(dark) | brandColor |
|---|---|---|---|
| `--bg-base` | `#f5f7fa` | `#0a0e1a` | `#ffffff` |
| `--bg-container` | `#ffffff` | `#0f1729` | `#ffffff` |
| `--color-primary` | `#1677ff` | `#00d4ff` | `#7c3aed` |
| `--color-success` | `#52c41a` | `#00ff88` | `#10b981` |
| `--color-warning` | `#faad14` | `#ffaa00` | `#f59e0b` |
| `--color-danger` | `#ff4d4f` | `#ff3366` | `#ef4444` |

## 字号梯度

`--font-size-xs`(11px)→ `--font-size-sm`(13px)→ `--font-size-base`(14px)→ `--font-size-lg`(16px)→ `--font-size-xl`(20px)→ `--font-size-2xl`(28px)→ `--font-size-3xl`(36px)

## 间距

`--space-xs`(4px)→ `--space-sm`(8px)→ `--space-md`(16px)→ `--space-lg`(24px)→ `--space-xl`(32px)

详见 cheatsheet 中各组件使用示例。