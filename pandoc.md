# Pandoc For Conversion from markdown/ html/ latex to pdf/ word/ latex

Pandoc 是一个强大的文档转换工具，它支持 **多种输入格式（如 Markdown、HTML、LaTeX）和输出格式（如 PDF、Word、LaTeX）**，并通过 **各种参数（arguments）** 控制转换行为。

你提到的 `-f`、`-s`、`-o`、`-t`、`native` 等都是 Pandoc 的 **常用参数**，下面我会详细解释它们的含义和用法。

------

## **1. `-f` / `--from`（输入格式）**

### **作用**

指定 **输入文件的格式**（如 Markdown、HTML、LaTeX 等）。

- **默认情况下，Pandoc 会自动检测输入格式**（比如 `.md` 文件默认是 Markdown）。
- **但如果你输入的是非标准格式（如 `native` 格式），或者文件没有扩展名，就需要手动指定 `-f`。**

### **常见输入格式**

| 格式              | 说明                                | 示例       |
| ----------------- | ----------------------------------- | ---------- |
| `markdown` / `md` | 标准 Markdown                       | `input.md` |
| `commonmark`      | CommonMark 标准 Markdown            |            |
| `gfm`             | GitHub Flavored Markdown            |            |
| `html`            | HTML 文件                           |            |
| `latex`           | LaTeX 文件                          |            |
| `native`          | Pandoc 的内部 AST（抽象语法树）格式 |            |
| `docx`            | Word 文档                           |            |
| `pdf`             | PDF（但通常用 `-t pdf` 输出）       |            |

### **示例**

```
pandoc input.md -o output.html --from=markdown
# 等同于（因为 .md 默认就是 markdown）
pandoc input.md -o output.html
```

------

## **2. `-t` / `--to`（输出格式）**

### **作用**

指定 **输出文件的格式**（如 LaTeX、PDF、Word、HTML 等）。

- **默认情况下，Pandoc 会根据 `-o` 的文件扩展名自动推断输出格式**（比如 `-o output.pdf` 默认就是 PDF）。
- **但如果你想明确指定输出格式（比如 `.tex` 文件但用 `--to=html` 输出 HTML），可以用 `-t`。**

### **常见输出格式**

| 格式              | 说明                                | 示例          |
| ----------------- | ----------------------------------- | ------------- |
| `html`            | HTML 文件                           | `output.html` |
| `latex`           | LaTeX 文件                          | `output.tex`  |
| `pdf`             | PDF 文件（需要 LaTeX 引擎）         | `output.pdf`  |
| `docx`            | Word 文档                           | `output.docx` |
| `native`          | Pandoc 的内部 AST（抽象语法树）格式 |               |
| `markdown` / `md` | Markdown                            | `output.md`   |

### **示例**

```
pandoc input.md -o output.tex --to=latex
# 等同于（因为 .tex 默认就是 latex）
pandoc input.md -o output.tex
```

------

## **3. `-o` / `--output`（输出文件名）**

### **作用**

指定 **输出文件的名称和路径**。

- **如果不加 `-o`，Pandoc 默认会输出到终端（stdout），或者覆盖输入文件（不推荐）。**
- **`-o` 后面跟的是目标文件名（如 `output.tex`、`output.pdf`）。**

### **示例**

```
pandoc input.md -o output.tex
# 把 input.md 转成 output.tex
```

------

## **4. `-s` / `--standalone`（生成完整文档）**

### **作用**

- **默认情况下，Pandoc 只转换内容**（比如 Markdown → LaTeX 时，不会加 `\documentclass{article}` 这些 LaTeX 文档结构）。
- **如果加 `-s`，Pandoc 会生成一个完整的、可编译的文档**（比如带 `\documentclass`、`\begin{document}`、`\end{document}` 的 LaTeX 文件）。

### **适用场景**

- 当你要 **直接编译生成的 LaTeX / HTML / PDF** 时，通常要用 `-s`。
- 如果只是 **提取部分内容（如片段）**，可以不用 `-s`。

### **示例**

```
pandoc input.md -o output.tex --standalone
# 生成完整的 LaTeX 文档（带 \documentclass 等）
```

------

## **5. `native`（Pandoc 内部格式）**

### **作用**

- `native` 是 Pandoc 的 **内部抽象语法树（AST）格式**，通常用于 **Pandoc 开发者** 或 **调试**。
- 你可以用 `native` 格式 **查看 Pandoc 如何解析你的 Markdown**，或者 **手动编辑后再转换**。

### **示例**

```
pandoc input.md -t native
# 输出 Pandoc 内部表示（JSON-like 格式）
```

- 通常 **普通用户很少用 `native`**，除非你在做 Pandoc 插件开发或调试。

------

## **6. `--pdf-engine`（指定 LaTeX 引擎）**

### **作用**

- 当输出 **PDF** 时，Pandoc 依赖 **LaTeX 引擎**（如 `pdflatex`、`xelatex`、`lualatex`）。
- 你可以用 `--pdf-engine` 指定用哪个引擎编译 PDF。

### **常见 LaTeX 引擎**

| 引擎       | 说明                                                        |
| ---------- | ----------------------------------------------------------- |
| `pdflatex` | 默认，但 **不支持中文**（除非用 `\usepackage[UTF8]{ctex}`） |
| `xelatex`  | **推荐**，支持 **中文、Unicode**（推荐用于中文文档）        |
| `lualatex` | 类似 `xelatex`，但更现代（支持更多字体）                    |

### **示例**

```
pandoc input.md -o output.pdf --pdf-engine=xelatex
# 用 XeLaTeX 编译 PDF（支持中文）
```

------

## **7. 其他常用参数**

| 参数                         | 说明                                 | 示例                                                       |
| ---------------------------- | ------------------------------------ | ---------------------------------------------------------- |
| `--toc`                      | 生成 **目录（Table of Contents）**   | `pandoc input.md -o output.pdf --toc`                      |
| `--toc-depth=2`              | 目录层级深度（默认 3）               | `pandoc input.md -o output.pdf --toc --toc-depth=2`        |
| `--template=my-template.tex` | 使用自定义 **LaTeX 模板**            | `pandoc input.md -o output.tex --template=my-template.tex` |
| `--mathjax`                  | 让 HTML 支持 **数学公式（MathJax）** | `pandoc input.md -o output.html --mathjax`                 |
| `--highlight-style=tango`    | 代码高亮风格                         | `pandoc input.md -o output.pdf --highlight-style=tango`    |

------

## **总结：常用命令结构**

| 需求                 | 命令示例                                                     | 说明                |
| -------------------- | ------------------------------------------------------------ | ------------------- |
| **Markdown → LaTeX** | `pandoc input.md -o output.tex --standalone --pdf-engine=xelatex` | 生成完整 LaTeX 文件 |
| **Markdown → PDF**   | `pandoc input.md -o output.pdf --standalone --pdf-engine=xelatex` | 直接生成 PDF        |
| **指定输入格式**     | `pandoc input.html -o output.md --from=html`                 | 明确输入格式        |
| **指定输出格式**     | `pandoc input.md -o output.html --to=html`                   | 明确输出格式        |
| **生成目录**         | `pandoc input.md -o output.pdf --toc --pdf-engine=xelatex`   | 带目录的 PDF        |
| **中文支持**         | `pandoc input.md -o output.pdf --pdf-engine=xelatex`         | XeLaTeX 支持中文    |

------

## **常见问题**

### **Q1: 为什么 `-f` 和 `-t` 可以省略？**

- Pandoc 会 **自动检测输入格式（如 `.md` → Markdown）** 和 **输出格式（如 `.pdf` → PDF）**。
- 但如果你输入的是 **无扩展名文件** 或 **特殊格式（如 `native`）**，就要手动指定 `-f` 和 `-t`。

### **Q2: `-s` 什么时候用？**

- 当你要 **直接编译生成的 LaTeX / PDF / HTML** 时，通常要用 `-s`（生成完整文档）。
- 如果只是 **提取部分内容（如片段）**，可以不用 `-s`。

### **Q3: `native` 是什么？**

- `native` 是 Pandoc 的 **内部格式**，通常用于 **开发者** 或 **调试**，普通用户很少用。

------

现在你应该清楚这些参数的含义了！🚀
 如果你有具体的转换需求（比如 ​**​Markdown → PDF 带中文、目录、模板​**​），可以告诉我，我可以帮你优化命令！ 😊