# MLX LoRA Studio 中文版

基于 [MLX LoRA Studio](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio) 的非官方简体中文适配，适用于 Apple Silicon Mac。原作者：Gökdeniz Gülmez；中文适配维护账号：inothing-cyber。

当前已审定：**官方 v3.0.0**，汉化修订 **2026-12-12-zh-cn**。不代表未来官方版本已兼容。

## 中文版包含什么

- 一般界面、帮助与算法指南的中文说明；参数采用“中文＋英文原名”，例如“学习率（Learning Rate）”。
- SFT、LoRA、DPO、token、tokens/s、模型 ID、JSON 字段、公式与提示词保留原文；Live memory 显示为“实时内存”。
- 新版 DSLA、KLPO、训练队列、递归分块、微批和 MCP 服务器页面及状态说明。
- 常驻参数标签、数值输入提示、可换行图例，以及窄窗展开控制台时的上下布局。
- 独立审定的吞吐量显示修复：只修正读数和历史记录的显示，不重写已有日志或指标文件。

训练后端、模型权重、Python 环境与训练配置不会因汉化而更新。1133 是审定的显示资源出现次数，不是翻译覆盖率百分比。

## 译文与论文出处

界面与指南直接依据官方 v3.0.0 英文源码翻译，中文表述由本项目 AI 辅助翻译、整理。参见[译文来源说明](docs/TRANSLATION_SOURCES.md)、[逐条原文与译文索引](docs/translation_sources/README.md)以及[19 篇论文与 11 项其他一手资料](docs/REFERENCES.md)。论文用于核对算法和术语；参数、字段、默认值及应用行为以对应版本实现为准。新增提示和必要澄清在来源说明中单独标明。

## 下载与使用

在 [3.0.0 中文版发布页](https://github.com/inothing-cyber/MLX-LoRA-Studio-zh-CN/releases/tag/v3.0.0-zh.20261212) 下载 `.app.zip`，解压后将“MLX LoRA Studio 中文版”放入“应用程序”。发布页也提供源码和 SHA-256 校验文件。

支持 Apple Silicon / macOS 14 及以上。当前构建使用本地 ad-hoc 签名，**没有 Apple Developer ID 公证**；签名核对不等于已获得 Apple 公证。不要运行来源不明的重打包版本。

中文版保留原应用 Bundle ID 以沿用原配置；原版与中文版不要同时运行。更新前应等待 Studio 自己的任务结束，保留旧版以便回退。外部终端启动的 Python 任务不会自动出现在 Studio 的控制台。

## 官方更新后怎么办

本仓库每天检查官方最新稳定版，也可在 Actions 手动运行“检查官方版本”。新版本、同名标签指向变化或无法识别的版本号会提示需要审查。网络/API 失败会报告失败，不会被当成“没有更新”。

**检测 → 文案迁移报告 → 审查参数与补丁 → 回归检查 → 发布对应中文版。** 检查工作流只读官方信息，不会自动合并代码、替换本机软件、更新 Python 或发布未经验证的应用。完整步骤见 [版本维护说明](docs/UPDATES.md)。定时任务要在本仓库默认分支上启用 GitHub Actions 后才运行，不是本机后台服务。

## 构建

需要 Python 3.10+、Xcode 26+ 和对应版本的官方原版 `.app`。构建只读取官方应用，不安装或启动任何应用，也不执行上游的 `build_and_run.sh`。

```sh
# 下载锁定的官方源码，不执行其中的代码。
python3 tools/upstream.py fetch --output .cache/upstream

# 核对源码、译文、补丁与当前提交的中文源码一致。
python3 tools/localize.py verify --source .cache/upstream

# 路径换成官方 v3.0.0 DMG 中的应用；输出目录必须尚不存在。
python3 tools/build.py --original-app "/path/to/MLX LoRA Studio.app" --output dist --public-package
```

构建会核对官方应用内容与已审定清单，生成中文 `.app`、ZIP、SHA256SUMS 和构建报告。公开包省略内置的 Git 元数据和 Python 缓存，并将训练器 README 的本机路径示例换为通用路径。其余后端文件与官方构建逐字节一致。请以官方 DMG 中的应用作为构建输入。

## 验证与已知边界

见 [验证说明](docs/VALIDATION.md)。当前训练配置对照及原有测试通过，本次未运行实际训练测速。

普通日志滚动、清空、折叠／展开已离线检查。特殊辅助功能滚动动作曾在 SwiftUI 内部异常；没有宣称所有辅助功能接口均通过。当前布局画面只覆盖已检查的窄窗／宽窗，未穷尽所有尺寸与系统版本。

## 源码组织

`Sources/` 是当前中文应用源码；`Backend/` 保持官方源码。`localization/` 保存独立译文、术语、精确补丁和版本清单。`tools/` 提供可重现汉化、版本检查与构建工具。缓存、安装包、模型和私人验收记录不进入源码仓库。

## 许可证与来源

主程序及本仓库汉化工具按 [MIT](LICENSE) 发布，保留原作者版权。原应用内置的 mlx-lm-lora 按 [Apache 2.0](licenses/mlx-lm-lora-Apache-2.0.txt) 发布，许可证随构建包保留。参见 [NOTICE](NOTICE) 与[第三方说明](docs/THIRD_PARTY.md)。本项目未附带模型／数据集，也不替其授权作保证。
