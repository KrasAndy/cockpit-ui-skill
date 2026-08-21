---
name: cockpit-ui
description: 暗色 cockpit 风格 UI/UX 词匵与 cheatsheet — 8 类名 + 8 动画 + token 变量表。配合 cockpit-starter 使用
metadata:
  type: project
  version: 0.1.0
---

# Cockpit UI Skill

为使用 cockpit-starter 的开发者准备的交互词匵与 cheatsheet。

## 触发条件

当用户开发 cockpit 风格的暗色驾驶舱 UI,需要参考:
- 8 个 hover/click/drag/keyboard 反馈类名
- 8 个动画 keyframe 名称
- 三主题 CSS 变量表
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

详见 `demo-links.md` — 对应 starter 中 7 个 PageTemplate 的 demo URL。

## i18n hook

`useI18n` hook 接入示例:

```tsx
import { useI18n } from '@krasandy/cockpit-ui';

const { t } = useI18n({ locale: 'zh-CN' });
t('gis.title'); // → 'GIS 总览'
```

## 来源

封装 deep-interview `uiux-skill-extraction` spec 决策:
- EncapsulationFormat = 组合 skill + npm + starter
- InteractionVocabulary = CSS classes + cheatsheet
- LayoutPrimitives = Slot props + TS strict
- VisualStyleSystem = 三主题并列(没有核心)

详见 `.omc/specs/deep-interview-uiux-skill-extraction.md`