# 简历的本地编译依赖

主文件为 `王增焕-CItyU-AI.tex`，使用 LuaLaTeX。该文件的引擎注释及本目录 `.latexmkrc` 均指定 LuaLaTeX。

## 缺少宏包

若日志只显示 `Nothing to do`，同时报告 `lualatex: gave an error in previous invocation`，表示 `latexmk` 记住了此前失败，并不表示已经生成可用 PDF。原始错误应查看 `build/王增焕-CItyU-AI.log`。

2026-11-03 排查发现首个阻塞错误为 `File ctex.sty not found`。使用精简 TeX Live 时，需补齐以下依赖（`tlmgr` 不在 PATH 中时使用其完整路径）：

```bash
~/Library/TinyTeX/bin/universal-darwin/tlmgr install \
  ctex fontawesome5 lastpage changepage paracol needspace
```

`tlmgr` 会一并安装所需的 LuaTeX-ja 等依赖；它们用于 `ctex` 在 LuaLaTeX 下的中文排版。

## 中文字体

原文使用以下三个字体家族，每套均需要 Regular、Bold 两个字重：

| 字体家族 | 字体文件 |
| --- | --- |
| Noto Serif CJK SC | `NotoSerifCJKsc-Regular.otf`、`NotoSerifCJKsc-Bold.otf` |
| Noto Sans CJK SC | `NotoSansCJKsc-Regular.otf`、`NotoSansCJKsc-Bold.otf` |
| Noto Sans Mono CJK SC | `NotoSansMonoCJKsc-Regular.otf`、`NotoSansMonoCJKsc-Bold.otf` |

字体来源：[Noto CJK 官方仓库](https://github.com/notofonts/noto-cjk)，其中 Serif/Sans 也可从 [CTAN 的 notocjksc 包](https://ctan.org/pkg/notocjksc)取得。在 macOS 上将六个 OTF 文件安装到 `~/Library/Fonts/`。

## 补齐依赖后重编译

在 `prism` 根目录执行：

```bash
bash scripts/latex-preview.sh --rebuild \
  "风控算法CV/王增焕-CItyU-AI.tex"
```

`--rebuild` 使用 `latexmk -g` 重新运行引擎。它适合已经补齐依赖、但失败结果仍被缓存的情况；仅增加强制参数无法解决实际缺包或缺字体的问题。

也可以在 VS Code 左侧 **TeX** 面板的编译方案列表中选择 **Prism: rebuild (after fixing dependencies)**，无需打开命令面板或终端。日常自动编译仍使用第一个普通方案。

编译成功后，PDF 位于本目录的 `build/王增焕-CItyU-AI.pdf`。回到 VS Code 打开主文件，点击右上角 **View LaTeX PDF file**，后续保存将继续自动编译和刷新预览。

本次排查与验证结果见根目录 [CHANGELOG.md](../CHANGELOG.md)。

2026-11-03 已在本机补齐上述依赖并通过 LuaLaTeX 生成 2 页 PDF；再次普通编译也返回成功。


## 2026-11-04 风控岗位定向版

- 当前入口：`王增焕-CItyU-AI.tex`；可直接查看同目录 `王增焕-CItyU-AI.pdf`（两页）。
- 项目顺序：IEEE-CIS 交易反欺诈方案 / Gemma 4 开发智能体 SFT + GRPO 方案 / 原 AgentForge。
- AgentForge 正文保留；四段实习已按本轮要求润色，详见下方更新说明。前两个项目为用户要求的模拟方案，无项目代码、实测结果、参赛成绩或完成日期。
- 来源与设计细节见 [项目方案与依据.md](项目方案与依据.md)，逐项修改与验证见 [修改记录.md](修改记录.md)。修改前源文件保存在 `history/2026-11-04-修改前.tex`，用于核验及回退。副本中的微信 ID 于 2026-11-23 同步更新。

独立编译（在本目录执行，先将本机 TeX 工具目录加入 PATH）：

```bash
export PATH="$HOME/Library/TinyTeX/bin/universal-darwin:$PATH"
latexmk -lualatex -synctex=1 -interaction=nonstopmode -halt-on-error -outdir=build 王增焕-CItyU-AI.tex
```

若字体加载报 `no writeable cache path`，可将本次编译缓存放在临时目录后重试：

```bash
mkdir -p /tmp/risk-cv-tex-cache
TEXMFCACHE=/tmp/risk-cv-tex-cache TEXMFVAR=/tmp/risk-cv-tex-cache latexmk -g -lualatex -synctex=1 -interaction=nonstopmode -halt-on-error -outdir=build 王增焕-CItyU-AI.tex
```

构建目录默认忽略；确认页数和排版后，将 `build/王增焕-CItyU-AI.pdf` 复制至本目录作为交付件。`yyvs.jpg` 为主文件使用的原有头像，随本版保存以支持重新编译。

## 2026-11-04 实习经历润色

- 杭州：突出 Spring Boot / FastAPI 服务拆分、Redis、LangChain 对话记忆与 AWS 应用交付。
- 华大：突出 SciAgents 复现、Pasa 方法下的 RL 数据构造、LangGraph / Milvus 开发，以及 Dify 与后端长任务的轮询衔接。
- WEEX：突出 Multica 本地部署、Jira / 代码仓库 / Lark 研发协作；Skill 加载、任务匹配和自动生成草案以设计 / 探索表述，保留回放验证与人工审核。
- 腾娱：突出 CloudAgent ACP 接入、云端模型 / 工作流调用，以及沙箱与 Workflow Generator Skill 的方案设计。
- 本轮事实依据、措辞边界、逐项差异与验证见 [修改记录.md](修改记录.md) 的“实习经历润色”条目。

## 2026-11-17：Cannot find LaTeX root file

日志中的 active editor 为 `extension-output-...`、languageId 为 `latex_workshop_log`，表示当前焦点在输出日志，插件尚未识别主文件。此错误发生在启动编译器之前。

1. 在 VS Code 中打开本目录的 `风控算法CV.code-workspace`（文件 → 从文件打开工作区）。本目录 `.vscode` 配置仅在该工作区或直接打开本目录时生效。
2. 打开 `王增焕-CItyU-AI.tex`，点击正文，再运行 **LaTeX Workshop: Build LaTeX project**。默认方案为 **Risk CV: LuaLaTeX**。
3. 如焦点仍在日志页，可运行 **Tasks: Run Build Task**（macOS：Cmd+Shift+B），选择 **Risk CV: build main file**。此任务固定传入主文件路径，不依赖插件根文件识别。

配置仅搜索当前主文件并排除 `history/`、`build/`，编译使用 LuaLaTeX，输出到 `build/`；同时补充本机 TinyTeX 的 PATH。保留现有 `.latexmkrc`。任务编译后可直接打开 `build/王增焕-CItyU-AI.pdf`。

根文件判定与当前编辑器有关，详见 [LaTeX Workshop 官方编译说明](https://github.com/James-Yu/LaTeX-Workshop/wiki/Compile#the-root-file)。本次配置与验证记录见 [修改记录.md](修改记录.md)。

## 2026-11-17：自动编译与并排预览

本目录工作区已启用自动保存（停止输入约 1 秒）、文件变化自动编译，以及右侧 PDF 预览。打开 `风控算法CV.code-workspace`，再打开主 TeX，首次执行 **LaTeX Workshop: Build LaTeX project**，随后执行 **LaTeX Workshop: View LaTeX PDF file**。保持正文与插件 PDF 预览并排，之后编辑会自动保存、触发 LuaLaTeX，编译成功后 PDF 自动刷新，无需反复点击编译。

这是“停止输入后编译”的预览体验，刷新时间还需加上 LuaLaTeX 实际编译耗时。语法错误时需修正后才能更新预览。查看 `build/` 下的编译结果；本目录顶层交付 PDF 不会随编译自动复制更新。
