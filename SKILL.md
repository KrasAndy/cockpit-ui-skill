---
name: cockpit-ui-skill
license: MIT
description: 暗色 cockpit 风格的 UI/UX 词库与 cheatsheet。Claude 在开发能源 / 工业驾驶舱、暗色 dashboard、B 端 SaaS 前端时加载本 skill,会按 cheatsheet 中的三主题 token、字号 / 间距 / 圆角 / 阴影梯度、6 个核心组件 API(LayoutShell / SplitPane / ResponsiveGrid / DataTable / ThemeProvider / I18nProvider)以及实际可导出的 React + TypeScript 代码。
when_to_use: |
  Trigger this skill when the user asks for:
    - 暗色 cockpit 风格 / dashboard 风格 / 驾驶舱 UI
    - "cockpit" / "bigscreen" / "大屏" / "dashboard" / "驾驶舱" 关键词
    - 三主题切换 (light / bigScreenTheme / brandColor) 实现
    - token 表 / 组件 API 的咨询
    - LayoutShell / SplitPane / ResponsiveGrid / DataTable 组件使用
    - 引用 cockpit-ui / cockpit-starter / react-cockpit-map 的安装与集成
---

# Cockpit UI Skill

为使用 cockpit-starter 的开发者准备的交互词库与 cheatsheet。

## 触发条件

当用户开发 cockpit 风格的暗色驾驶舱 UI,需要参考:
- 三主题 CSS 变量表(12 字段,实导出)
- 字号 / 间距 / 圆角 / 阴影梯度
- 6 个核心组件 API(LayoutShell / SplitPane / ResponsiveGrid / DataTable / ThemeProvider / I18nProvider)
- i18n 可选 hook

## 入口

`@krasandy/cockpit-ui` 包 + `cockpit-starter` GitHub repo + `cheatsheet.md` 文档。

## cheatsheet 文件

加载 `cheatsheet.md`(本目录)获取:
- 三主题 token 变量表(12 字段实导出)
- 字号 / 间距 / 圆角 / 阴影梯度
- 6 个组件 API(LayoutShell / SplitPane / ResponsiveGrid / DataTable / ThemeProvider / I18nProvider)
- 反模式(不要引用未实现的交互类名 / keyframe)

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

Derived from production React dashboard experience。各项架构决策的取舍详见 README "架构原则" 节,本仓库 commit 历史保留完整决策溯源。