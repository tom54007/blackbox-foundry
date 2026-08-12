# Demos

每个子目录对应一个可独立运行的软件实验。目录名采用 `epNNN-英文短名`，Episode 的权威身份来自 [`catalog.json`](catalog.json)。

每个 Demo 至少应包含：

- `README.md`：项目入口、状态和运行方式；
- `docs/requirements.md`：冻结范围、页面、闭环和验收标准；
- 可运行源码与种子数据；
- 自动测试或可重复的浏览器验收脚本；
- 与 `content/episodes/EPNNN/content_manifest.json` 一致的事实描述。

“完成”不等于页面能打开。核心操作必须触发实际接口、持久化状态变化，并能通过重新读取和刷新页面验证。
