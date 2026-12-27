# 泰坦之魂 简体中文补丁（Titan Souls Chinese Patch）

适用于 **Steam 正版《Titan Souls》（泰坦之魂）** 的简体中文汉化补丁。

游戏原生只支持 English / Français / Deutsch / Italiano / Português / Español 六种语言，且没有创意工坊。本补丁基于游戏**原生**的语言与字体机制制作，不修改 `TITAN.exe`，不改动存档，不影响 Steam 成就与云同步。

![主菜单](screenshots/shot_k21_main.png)

## 汉化效果

- **文本**：在 `data/gametext.xml` 中新增 `language="chinese"` 语言，共 **264 条**完整简体中文：
  - 主菜单、选项、存档界面、操作提示
  - Boss 名称与称号、Elder 对话
  - 27 个 Steam 成就名称与描述
  - 游戏内隐藏的 PSN/说明书文本
  - 未改动任何英文原文
- **字体**：原字体 `IMG/Andrios-Font.ttf` 不含汉字，替换为开源像素字体 **Zpix（最像素）**，并等比调整了字体度量，使中文在游戏各界面中字号匹配、不出现行距重叠。中文为像素风，与游戏画风一致。
- **配置**：`data/config.txt` 中语言设为 `chinese`，游戏内「选项 → 语言」会显示 `CHINESE`。

| 选项界面 | 游戏内 |
| --- | --- |
| ![选项](screenshots/shot_k21_opt.png) | ![游戏内](screenshots/ng5_game.png) |

## 安装

补丁已按默认 Steam 路径 `D:\Steam\steamapps\common\Titan Souls` 配置好：

1. 双击 `apply_cn.bat` 重新安装（会覆盖 `data/gametext.xml`、`IMG/Andrios-Font.ttf` 并把语言设为 `chinese`）。
2. 从 Steam 启动游戏即可看到中文。

如果游戏装在别的目录：把 `apply_cn.bat` 拖到游戏目录（`TITAN.exe` 所在文件夹）上，或修改 bat 里的默认路径。

## 还原

双击 `restore_en.bat`，会用 `backup/` 里的原版文件还原为英文版。

## 注意事项

1. 游戏内「选项 → 语言」显示 `CHINESE`，**请勿改回 `ENGLISH`**，否则会切回英文（改回去后可在同一处选回 `CHINESE`）。
2. Steam「验证游戏文件完整性」或游戏更新可能会覆盖 `data/gametext.xml`、`IMG/Andrios-Font.ttf`、`data/config.txt`，发现变回英文时重新运行 `apply_cn.bat` 即可。
3. 本补丁只替换文本、字体与语言设置，不修改游戏可执行文件，不触及存档。
4. 文本为社区风格意译（非官方翻译），人名/Boss 名按中文习惯音译，例如：Sludgeheart = 污泥之心、Gol-Iath = 戈尔-伊亚斯、Gol-Qayin = 戈尔-卡因。

## 文件清单

| 文件 | 说明 |
| --- | --- |
| `apply_cn.bat` / `apply_cn.ps1` | 一键安装汉化 |
| `restore_en.bat` / `restore_en.ps1` | 一键还原原版英文 |
| `files/gametext.xml` | 含中文的游戏文本（264 条） |
| `files/Andrios-Font.ttf` | 调整后的像素中文字体（Zpix） |
| `backup/` | 原版 `gametext.xml` / 字体 / `config.txt` 备份 |
| `screenshots/` | 实机效果截图 |
| `说明.txt` | 原始说明文档 |

## 致谢与声明

- 字体：[Zpix 最像素](https://github.com/SolidZORO/zpix-pixel-font)（作者 SolidZORO），版权归原作者所有。
- 本补丁为非官方社区汉化，仅供学习交流；《Titan Souls》游戏及原始文本、素材版权归 Acid Nerve / Devolver Digital 所有。`backup/` 与 `files/gametext.xml` 中的原始游戏文本仅作为补丁安装/还原所需，请于下载后 24 小时内自行删除，并支持正版。
- 若相关权利方认为内容不当，请通过 Issue 联系，将立即删除。
