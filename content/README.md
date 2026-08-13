# Content

本目录保存可被内容流水线读取的结构化事实和文本资产。每个 Episode 使用 `episodes/EPNNN/`，其中 `content_manifest.json` 是内容、Demo 页面和指标的语义事实源。

Manifest 按十组信息组织：identity、audience、problem、features、production、media、story、localization、business、metrics。字段定义见 [`content_manifest.schema.json`](content_manifest.schema.json)。脚本、字幕和文章可以后续加入同一 Episode 目录，但不得描述软件中不存在的功能。
