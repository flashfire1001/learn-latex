# 关于学习$LaTex$ 的小结

通过一些学习，我基本上掌握了：

- 读取latex文档的能力（看懂）
- 写一个latex note的能力
- 有许多latex资源：overleaf的资源，latexppt浙大，一些模板，cloudtax 线上编译。
- 拥有初步debug latex file 技能

### 我的现阶段latex 任务：

使用latex + notability 进行物理课程学习

1. 用元宝/chatgpt，使用orc识别文本，转成latex文档. prompt:

```text
 把这几张图片的内容按照我传入的次序（0-1-2-3）识别，之后转成A4 大小的latex article（可以直接编译），使用一个code block输出给我。输出前检查：1.latex依赖包是否正确调用，2.数学内容是否正确使用行间公式或者行内公式和恰当对齐，3.找出并改正可能的语法错误

```

2. chatgpt translation, prompt:

> translate this chinese file to english. all zh character should be replace. requirement:1.Given that it is a physic note, check the academic words is precisely translated. 2. output in a .tex file. 3.keep the format neat and clean. Below is the tex file:

3. debug 直接：
   - 截图，发给元宝。
   - 问gpt 给出错误，叫它指出怎么修改，那里修改。

4. 使用shell / vscode / texstudio 进行render, 编辑和修改。

```shell
#!/bin/bash
# render.sh - Compile LaTeX file with xelatex

# Name of your LaTeX file (without extension)
TEXFILE="electromagnetism_notes"

# Run xelatex twice to ensure references and TOC are updated
xelatex -interaction=nonstopmode "${TEXFILE}.tex"
xelatex -interaction=nonstopmode "${TEXFILE}.tex"

# Optional: open PDF automatically (Linux)
if command -v xdg-open &> /dev/null
then
    xdg-open "${TEXFILE}.pdf"
fi

```

5. 上课前， 看这个笔记，并且对英文版
   - watch the video in smartphysics.
   - do complement and refinement to the notes
6. when having classes/doing homework, do extra notes on the pdf file,
   - 你犯错的点（错题）
   - 批注图像。

7. I could finalize the notes in a "book" spliting files, each as a section and create a toc for the notebook I create!

### Further topics 

之后的latex学习顺序：

- [ ] how to write a beamer.
- [ ] use pandoc to convert md to tex file(as a integrated document)
- [ ] split files and include phote / pdf.
- [ ] 
- [ ] try templates to beatify the layout.
- [ ] 郑韩冰是如何实现，让图和表并列出现的。
- [ ] dealing with reference, using latex to draft a real paper