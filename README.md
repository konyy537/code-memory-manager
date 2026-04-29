# Code Memory Manager

一个面向 Claude Code、Codex 等 AI 编程代理的项目记忆管理 Skill。

## 简介

在使用 Claude Code、Codex、Cursor、Gemini CLI 等 AI 编程工具时，经常会遇到几个问题：

- AI 每次进入项目时都需要重新理解目录结构
- 修改代码后没有同步更新文档
- 项目中的关键接口、入口文件、配置文件越来越难找
- 多轮开发后，历史决策和当前任务状态容易丢失
- Git 提交不规范，难以追踪每次修改的目的
- 子目录的职责不清晰，后续维护成本越来越高

`code-memory-manager` 试图解决这些问题。

它会要求 AI 编程代理在每次代码修改任务中：

- 检查并使用 Git
- 在没有 Git 仓库时自动初始化仓库
- 维护项目根目录的说明和记忆文件
- 为重要子目录维护局部 `memory.md`
- 在修改代码后同步更新相关文档
- 用清晰的 commit message 提交变更

## 功能特性

### Git 变更管理

- 检查当前项目是否为 Git 仓库
- 如果没有 Git 仓库，则初始化 Git
- 修改前检查 `git status` 和 `git diff`
- 避免覆盖用户已有修改
- 每个独立任务完成后进行一次清晰的提交
- 使用规范化 commit message，例如：
  - `feat: add user authentication`
  - `fix: resolve serialization error`
  - `docs: update project memory`
  - `refactor: simplify route module`

### 项目级长期记忆

在项目根目录维护：

- `README.md`
- `long_memory.md`
- `task_memory.md`
- `CHANGELOG.md`
- `API_INDEX.md`
- `.gitignore`

这些文件用于保存项目简介、目录职责、关键文件位置、接口索引、当前任务状态和历史变更。

### 子目录短期记忆

在重要子目录下维护：

```text
memory.md
````

例如：

```text
backend/memory.md
frontend/memory.md
scripts/memory.md
models/memory.md
```

每个 `memory.md` 记录当前子目录的作用、重要文件、稳定说明、短期记忆和过期说明。

### 文档同步

每次代码修改后，AI 需要判断是否同步更新：

* `README.md`
* `long_memory.md`
* `task_memory.md`
* `CHANGELOG.md`
* `API_INDEX.md`
* 相关子目录下的 `memory.md`

例如：

* 新增接口时，更新 `API_INDEX.md`
* 新增目录时，更新 `long_memory.md`
* 修改启动方式时，更新 `README.md`
* 修复重要 bug 时，更新 `CHANGELOG.md`
* 修改某个模块时，更新该目录下的 `memory.md`

## 目录结构

```text
code-memory-manager/
├── SKILL.md
├── README.md
├── assets/
│   ├── README.template.md
│   ├── long_memory.template.md
│   ├── task_memory.template.md
│   ├── CHANGELOG.template.md
│   ├── API_INDEX.template.md
│   └── memory.template.md
├── examples/
│   └── example-output.md
├── references/
│   └── usage.md
└── scripts/
    └── init_project_memory.sh
```

其中：

| 文件/目录         | 作用                      |
| ------------- | ----------------------- |
| `SKILL.md`    | Skill 的核心文件，定义触发条件和执行规则 |
| `README.md`   | 给用户看的项目说明               |
| `assets/`     | 常用记忆文件模板                |
| `examples/`   | 示例输出                    |
| `references/` | 补充说明文档                  |
| `scripts/`    | 可选初始化脚本                 |

## 安装方式

### 安装到 Claude Code 全局 Skills

```bash
mkdir -p ~/.claude/skills
git clone https://github.com/konyy537/code-memory-manager.git ~/.claude/skills/code-memory-manager
```

安装后，Claude Code 可以在合适的编程任务中自动使用该 Skill。

### 安装到某个项目中

如果只想在某个项目中使用，可以放到项目级 `.claude/skills/` 目录：

```bash
mkdir -p .claude/skills
git clone https://github.com/konyy537/code-memory-manager.git .claude/skills/code-memory-manager
```

项目结构示例：

```text
your-project/
└── .claude/
    └── skills/
        └── code-memory-manager/
            └── SKILL.md
```

### 手动复制安装

也可以直接复制整个 `code-memory-manager` 文件夹到：

```text
~/.claude/skills/
```

或：

```text
your-project/.claude/skills/
```

## 使用方式

安装后，在 Claude Code、Codex 等工具中进行代码任务时，可以直接描述你的需求，例如：

```text
请帮我修复这个 bug，并按照 code-memory-manager 的规则维护项目记忆。
```

或者：

```text
请新增一个用户登录接口，完成后更新 README、接口索引和项目记忆。
```

也可以在项目中明确要求：

```text
之后所有代码修改任务，都请按照 code-memory-manager 的规则执行。
```

## 工作流程

该 Skill 会要求 AI 编程代理按照以下流程工作：

```text
1. 检查项目根目录
2. 检查是否存在 Git 仓库
3. 如果没有 Git 仓库，则执行 git init
4. 检查 git status 和 git diff
5. 识别当前任务涉及的文件和目录
6. 创建缺失的项目记忆文件
7. 执行代码修改
8. 更新 README、long_memory、task_memory、CHANGELOG 等文档
9. 更新受影响子目录下的 memory.md
10. 运行可用测试或验证命令
11. 查看最终 diff
12. 提交 Git commit
13. 总结修改内容、验证结果和后续注意事项
```

## 记忆文件说明

### README.md

面向用户和开发者的项目说明文件，主要记录：

* 项目简介
* 主要功能
* 安装方式
* 启动方式
* 测试方式
* 重要接口或入口文件
* 基本维护说明

### long_memory.md

项目长期记忆文件，主要记录：

* 项目整体架构
* 各主要目录的作用
* 核心文件位置
* 关键模块职责
* 重要接口
* 重要配置文件
* 长期设计决策
* 不应破坏的约束

### task_memory.md

当前任务记忆文件，主要记录：

* 当前任务
* 最近完成的工作
* 待办事项
* 已知问题
* 临时假设
* 尚未验证的内容
* 下一步建议

### CHANGELOG.md

项目的变更记录，主要记录：

* 新增内容
* 修改内容
* 修复内容
* 文档变化
* 重要备注

### API_INDEX.md

接口索引文件，适合记录：

* 后端 HTTP API
* 前端 API 封装
* CLI 命令
* 模型输入输出接口
* 配置项接口
* 跨模块公共函数

### 子目录 memory.md

每个重要子目录下的局部记忆文件，主要记录：

* 当前目录的职责
* 重要文件说明
* 稳定说明
* 短期记忆
* 已过期说明

推荐结构：

```md
# Directory Memory

## Purpose

说明当前目录负责什么。

## Important Files

- `file_name`: 文件作用

## Stable Notes

长期有效的说明。

## Short-term Notes

最近修改、临时问题、正在进行的工作。

## Deprecated Notes

已经过时的信息。
```

## 注意事项

* 该 Skill 不会替代真实的项目管理工具，但可以显著降低 AI 多轮开发中的上下文丢失问题。
* `long_memory.md` 应只保存长期有效的信息，不要放太多临时内容。
* `task_memory.md` 可以记录当前阶段任务，但需要定期清理。
* 子目录 `memory.md` 不应无限增长，过期内容应移动到 `Deprecated Notes` 或删除。
* 不要把密钥、token、账号密码等敏感信息写入任何记忆文件。
* 不要把大型模型文件、临时数据、训练输出等直接提交到 Git。


## License

MIT License
