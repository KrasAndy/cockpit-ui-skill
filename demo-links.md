# Demo Links — Cockpit UI Skill

对应 cockpit-starter 中 7 个 PageTemplate 的 demo URL。

| Demo | Starter Route | 描述 |
|---|---|---|
| [GIS 总览](https://krasandy.github.io/cockpit-starter/gis) | `/gis` | 多设备分布,设备归属关系 |
| [大屏驾驶舱](https://krasandy.github.io/cockpit-starter/bigscreen) | `/bigscreen` | 暗色 cockpit 全景 |
| [人员实时](https://krasandy.github.io/cockpit-starter/personnel-realtime) | `/personnel-realtime` | 区域热力图 + 实时联动 |
| [轨迹回放](https://krasandy.github.io/cockpit-starter/track-playback) | `/track-playback` | 数字沿线 + 时间轴 |
| [定位总览](https://krasandy.github.io/cockpit-starter/location-overview) | `/location-overview` | 设备聚合 |
| [设备详情](https://krasandy.github.io/cockpit-starter/device-detail) | `/device-detail` | 健康度 + 拓扑 |
| [管线地图](https://krasandy.github.io/cockpit-starter/pipeline-map) | `/pipeline-map` | 桩线分布 + 沿线监控 |

## 本地启动

```bash
npx degit krasandy/cockpit-starter my-app
cd my-app
npm install
npm run dev
# 打开 http://localhost:5173
```

每个路由都可手验证 cheatsheet 中的交互类名 + 动画。