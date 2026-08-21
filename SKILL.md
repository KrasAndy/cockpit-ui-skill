---
name: cockpit-ui
license: MIT
description: 暗色 cockpit 风格的 UI/UX 词匵与 cheatsheet。Claude 在开发能源 / 工业驾驶舱、暗色 dashboard、B 端 SaaS 前端时加载本 skill,会用 cheatsheet 中的 8 个交互类名、8 个动画 keyframe、三主题 token、字号 / 间距 / 圆角 / 阴影梯度等设计词汇,以及对应的 @krasandy/cockpit-ui 组件 API,生成符合 cockpit 视觉规范的 React + TypeScript 代码。
when_to_use: |
  Trigger this skill when the user asks for:
    - 暗色 cockpit 风格 / dashboard 风格 / 驾驶舱 UI
    - "cockpit" / "bigscreen" / "大屏" / "dashboard" / "驾驶舱" 关键词
    - 三主题切换 (light / dark / brandColor) 实现
    - 8 类交互类名 / 8 动画 / token 表的咨询
    - LayoutShell / SplitPane / ResponsiveGrid / DataTable 组件使用
    - 引用 cockpit-ui / cockpit-starter / react-cockpit-map 的安装与集成
---

# Cockpit UI Skill

为使用 cockpit-starter 的开发者准备的交互词匵与 cheatsheet。

## 触发条件

当用户开发 cockpit 风格的暗色驾驶舱 UI,需要参考:
- 8 个 hover/click/drag/keyboard 反馈类名
- 8 个动画 keyframe 名称
- 三主题 CSS 变量表(12 字段)
- 字号 / 间距 / 圆角 / 阴影梯度
- i18n 可选 hook

## 入口

`@krasandy/cockpit-ui` 包 + `cockpit-starter` GitHub repo + `dev-cheatsheet.md` 文档。

## cheatsheet 文件

加载 `cheatsheet.md`(本目录)获取:
- 8 类名清单(hover-elevate / click-pulse / focus-ring / drag-handle 等)
- 8 动画清单(pulse-line / pulse-ring / pulse-lens / halo / glow / fade-in / lift / marquee)
- token 变量表(bg-base / bg-container / color-primary / font-size 等)
- 三主题对照

## demo 链接

详见 `demo-links.md` — 7 个 PageTemplate 的本地启动步骤(无在线 demo,见 issue 修复说明)。

## i18n hook

`useI18n` hook 接入示例:

```tsx
import { useI18n } from '@krasandy/cockpit-ui';

const { t } = useI18n({ locale: 'zh-CN' });
t('gis.title'); // → 'GIS 总览'
```

## 设计决策摘要

- **EncapsulationFormat** = 组合 skill + npm + starter
- **InteractionVocabulary** = CSS classes + cheatsheet
- **LayoutPrimitives** = Slot props + TS strict
- **VisualStyleSystem** = 三主题并列(没有核心)

## 决策依据

本 skill 封装自 KrasAndy/大庆油田 AI 智能监查平台的 7 大页面迭代经验。决策 ID(R10 / R12 / R46 等)的对话记录保留在私有 spec 中,公开仓库不附带以保持轻量。详见本仓库 commit 历史与 README "架构原则" 节。