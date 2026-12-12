# 模型类型与显示：译文来源

[全部分类](README.md) · [来源说明](../TRANSLATION_SOURCES.md) · [论文与官方资料](../REFERENCES.md)

“英文原文”固定到已审定官方 commit；“完整译文”固定到本仓库对应 TSV 行。预览仅用于查找，完整原文和译文请点链接。

“相关背景”列用于核对概念；该列不表示参数、公式、性能数字或应用实现均由论文证明。普通操作标签不强行归入论文。

| 位置与分类 | 中文预览 | 英文原文 | 完整译文 | 相关背景 |
| --- | --- | --- | --- | --- |
| TrainingModels.swift:18:22<br>界面原文 | 训练 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L18) | [译文](../../localization/catalog/model-display.tsv?plain=1#L1) | 应用原文 |
| TrainingModels.swift:19:24<br>界面原文 | 实时指标 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L19) | [译文](../../localization/catalog/model-display.tsv?plain=1#L2) | 应用原文 |
| TrainingModels.swift:20:26<br>界面原文 | 合成数据（旧版） | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L20) | [译文](../../localization/catalog/model-display.tsv?plain=1#L3) | 应用原文 |
| TrainingModels.swift:21:23<br>界面原文 | 上传到 HF | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L21) | [译文](../../localization/catalog/model-display.tsv?plain=1#L4) | 应用原文 |
| TrainingModels.swift:22:22<br>界面原文 | 算法指南 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L22) | [译文](../../localization/catalog/model-display.tsv?plain=1#L5) | 应用原文 |
| TrainingModels.swift:23:21<br>界面原文 | 运行记录 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L23) | [译文](../../localization/catalog/model-display.tsv?plain=1#L6) | 应用原文 |
| TrainingModels.swift:25:22<br>界面原文 | 关于 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L25) | [译文](../../localization/catalog/model-display.tsv?plain=1#L7) | 应用原文 |
| TrainingModels.swift:387:22<br>界面原文 | 提取的 &lt;answer&gt; 与 dataset answer 完全一致时，得分为 2.0。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L387) | [译文](../../localization/catalog/model-display.tsv?plain=1#L8) | 应用原文 |
| TrainingModels.swift:392:22<br>界面原文 | 提取的 &lt;answer&gt; 是仅含数字的 integer 时，得分为 0.5。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L392) | [译文](../../localization/catalog/model-display.tsv?plain=1#L9) | 应用原文 |
| TrainingModels.swift:397:22<br>界面原文 | 输出严格符合 &lt;think&gt; ... &lt;/think&gt; &lt;answer&gt; ... &lt;/answer&gt; 格式时，得分为 0.5… | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L397) | [译文](../../localization/catalog/model-display.tsv?plain=1#L10) | 应用原文 |
| TrainingModels.swift:402:22<br>界面原文 | think 和 answer XML tags 按正确顺序出现且包含内容时，得分为 0.5。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L402) | [译文](../../localization/catalog/model-display.tsv?plain=1#L11) | 应用原文 |
| TrainingModels.swift:407:22<br>界面原文 | 恰好有一组 think/answer tags 时给予少量得分，并对末尾多余文本扣分。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L407) | [译文](../../localization/catalog/model-display.tsv?plain=1#L12) | 应用原文 |
| TrainingModels.swift:442:13<br>界面原文 | 生成完整的 DPO triple：teacher response 作为 chosen，base response 作为 r… | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L442) | [译文](../../localization/catalog/model-display.tsv?plain=1#L13) | 应用原文 |
| TrainingModels.swift:444:13<br>界面原文 | 仅生成或重新生成 chosen，并保留源 dataset 中的 rejected。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L444) | [译文](../../localization/catalog/model-display.tsv?plain=1#L14) | 应用原文 |
| TrainingModels.swift:446:13<br>界面原文 | 仅生成或重新生成 rejected，并保留源 dataset 中的 chosen。 | [原文](https://github.com/Goekdeniz-Guelmez/MLX-LoRA-Studio/blob/ed9af61a4cd67fd587209f064dcdd404440b344f/Sources/MLXLoRAStudio/Models/TrainingModels.swift#L446) | [译文](../../localization/catalog/model-display.tsv?plain=1#L15) | 应用原文 |
