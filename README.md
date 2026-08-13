# Blackbox Foundry

用 100 个真实、可运行、可演示的 AI 软件实验，验证哪些小需求值得被软件化。

本仓库不是“100 张后台页面”的作品集。每个 Episode 同时是一项软件生产实验、内容实验和市场实验：先形成最小真实闭环，再用运行证据、内容数据和商业信号决定停止、继续试单或沉淀为软件母型。

## 当前进度

| Episode | 项目 | 阶段 | 下一验收点 |
| --- | --- | --- | --- |
| EP001 | 宠物医院经营驾驶舱 | UI 设计已完成 | 5 个页面与结算真实闭环可运行 |

EP001 的范围、页面、接口和验收口径见 [`demos/ep001-pet-clinic-ops-dashboard/docs/requirements.md`](demos/ep001-pet-clinic-ops-dashboard/docs/requirements.md)，5 页高保真 UI 稿见 [`demos/ep001-pet-clinic-ops-dashboard/design/`](demos/ep001-pet-clinic-ops-dashboard/design/)。

## 仓库结构

```text
blackbox-foundry/
├── demos/       # 每个可独立运行、测试和部署的软件实验
├── content/     # Content Manifest、脚本、字幕、文章等内容源
├── raw/         # 原始录屏、开发过程素材；大文件默认不进 Git
├── renders/     # 9:16、16:9、短切片等生成物；默认不进 Git
├── metrics/     # 内容、需求、商业、工厂四类指标
└── scripts/     # 仓库级校验和自动化脚本
```

目录以 `EP001`、`EP002`……作为跨软件、内容、素材、成片和指标的统一关联键。Episode 登记表位于 [`demos/catalog.json`](demos/catalog.json)，内容事实源位于各 Episode 的 `content_manifest.json`。

## EP001 的唯一演示主线

```text
经营看板基线
  → 今日接诊选择“豆包”
  → 就诊页添加服务与库存项目
  → 结算页完成收款
  → 库存真实扣减并出现低库存预警
  → 返回看板，营收与完成接诊数真实增加
```

首版明确不做登录与权限、多门店、采购审批、真实支付、AI 诊断、电子病历合规和通用低代码平台。它们都不能帮助 EP001 更快证明“核心操作会产生可持久化、可回读的数据变化”。

## 仓库校验

```bash
./scripts/check-repository.sh
```

校验脚本会确认五个顶层资产目录存在、JSON 文件合法，并检查 EP001 的关键交付文件。

## 开源协议

代码和仓库内文档按 [Apache License 2.0](LICENSE) 开源。演示数据均为虚构数据，不构成医疗建议，也不得替代真实宠物医院所需的诊疗、隐私或行业合规系统。
