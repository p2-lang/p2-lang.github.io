<a href="https://p2-lang.github.io/"><img src="assets/readme/hero.webp" alt="P2. Say it. Train it. A programming language for machine learning on top of Python." width="100%"></a>

<p align="center">
<a href="https://p2-lang.github.io/#windows"><img src="assets/readme/get_windows.png" alt="P2 for Windows" height="35"></a>
<a href="https://p2-lang.github.io/#linux"><img src="assets/readme/get_linux.png" alt="P2 for Linux" height="35"></a>
<a href="https://p2-lang.github.io/#macos"><img src="assets/readme/get_macos.png" alt="P2 for macOS" height="35"></a>
<a href="https://p2-lang.github.io/#vscode"><img src="assets/readme/get_vscode.png" alt="Extension for VS Code (Visual Studio Code)" height="35"></a>
<a href="https://p2-lang.github.io/#vscodium"><img src="assets/readme/get_vscodium.png" alt="Extension for VSCodium" height="35"></a>
<a href="https://p2-lang.github.io/#notebook"><img src="assets/readme/get_notebook.png" alt="P2 in Kaggle and Colab" height="35"></a>
<br>
<a href="https://p2-lang.github.io/"><img src="assets/readme/get_website.png" alt="Website of P2" height="38"></a>
<a href="https://p2-lang.github.io/guide.html"><img src="assets/readme/get_guide.png" alt="Language guide" height="38"></a>
<a href="https://p2-lang.github.io/#book"><img src="assets/readme/get_book.png" alt="Get the book" height="38"></a>
</p>

# P2: a language for machine learning on top of Python

You write short English sentences. P2 trains the models, tests them fairly and blocks common data leakage. Every normal Python line still works in the same file.

```
!pip install p2lang
%load_ext p2lang
```
```
load "records.csv" as df
clean df
explore df for label
predict label from df
    using random forest, xgboost
    prepare with clip outliers, balance smote
    as result
plot all of result save to "figures"
```

<img src="assets/readme/why.png" alt="Why P2 is better. A complete first study takes 5 lines and not 50. When one ID was measured many times, a random split in Python says 100 percent on pure noise and P2 says 47 percent, the truth. Test rows that leak into training are blocked, repaired or reported. All mistakes in P2 sentences are shown before the start. Statistical tests and a folder for the paper take one sentence each. All Python libraries still work." width="100%">

## The pipeline

<img src="assets/readme/pipeline.png" alt="The research pipeline in ten steps: load, look, split, prepare, train, choose, test once, prove, explain, report. The test rows stay locked from the split to the one test." width="100%">

One sentence runs all of it and writes a folder with the tables and figures for your paper:

```
research label from df
    using random forest, xgboost
    proposed MyNet(dim=64) called "My-Net"
    seeds 42, 7, 123 epochs 20
    save to "study"
    as result
```

## The architecture

<img src="assets/readme/architecture.png" alt="How P2 works inside: you write a sentence, P2 reads its words, checks names, grammar and leakage, translates it to one line of Python and runs it with pandas, NumPy, scikit-learn, PyTorch, Plotly and Jupyter." width="100%">

More in [How P2 works](https://github.com/p2-lang/p2lang/blob/main/docs/how-it-works.md) and in the [grammar](https://github.com/p2-lang/p2lang/blob/main/docs/grammar.ebnf).

## Features

<img src="assets/readme/features.png" alt="What is inside version 1.0: 100 models by name, your own networks, a leakage guard, statistics, ablation studies, stress tests, SHAP, LIME and Grad-CAM, 31 kinds of Plotly figures, and Bangla support." width="100%">

<img src="assets/readme/photos.webp" alt="Four skin photos after each preparation step: original, remove hair, balance color, clahe and resize. The hair is gone and the dark spots stay." width="100%">

<img src="assets/readme/figures.png" alt="Figures from a real study of 1,797 handwritten digits: confusion matrix, training curves, ablation study, damaged inputs and cost. The winner reached an f1 of 0.986 on 365 test images." width="100%">

## Install

| Where | Write |
|---|---|
| Kaggle, Colab, Jupyter | `!pip install p2lang` and `%load_ext p2lang` in the first cell |
| Debian, Ubuntu, Parrot, Mint, Kali | `curl -LO https://p2-lang.github.io/downloads/p2lang_1.0.0-1_all.deb` and `sudo apt install ./p2lang_1.0.0-1_all.deb` |
| Fedora | `sudo dnf install https://p2-lang.github.io/downloads/p2lang-1.0.0-1.noarch.rpm` |
| Every other Linux, macOS | `curl -fsSL https://p2-lang.github.io/install.sh \| sh` |
| Windows | `powershell -ExecutionPolicy Bypass -c "irm https://p2-lang.github.io/install.ps1 \| iex"` |
| Your own Python environment | `pip install p2lang`, or `pip install "p2lang[all]"` for deep models |
| VS Code (Visual Studio Code) | download `p2-language-1.0.0.vsix` from the [website](https://p2-lang.github.io/#vscode), then **Extensions**, the three dots, **Install from VSIX** |
| VSCodium | the same file and the same steps, or `codium --install-extension p2-language-1.0.0.vsix` |

The name for pip is `p2lang`. The package called `p2` is another program. After the installation `p2` opens the prompt, `p2 run file.p2` runs a program, `p2 help` shows every sentence and `p2 always on` switches P2 on in every notebook of your computer.

Everything about the language is in the [guide](https://p2-lang.github.io/guide.html). The code of P2 is in [p2-lang/p2lang](https://github.com/p2-lang/p2lang).

## The book

*Say It, Train It* takes you from your first sentence to a finished paper. [Fill in the short form](https://p2-lang.github.io/#book) and the download opens.

## Author

<img src="assets/readme/author.png" alt="Nafees Al Mahadi, developer of P2, AI/ML researcher, Dhaka, Bangladesh. Final-year student of Computer Science and Engineering at IUBAT and Founding Chairperson of the IEEE Computational Intelligence Society Student Branch Chapter there." width="100%">

<p align="center">
<a href="https://nafeesalmahadi.github.io"><img src="assets/readme/me_website.png" alt="Website" height="38"></a>
<a href="mailto:nafeesalmahadi007@gmail.com"><img src="assets/readme/me_email.png" alt="Email" height="38"></a>
<a href="https://github.com/nafeesalmahadi"><img src="assets/readme/me_github.png" alt="GitHub" height="38"></a>
<a href="https://www.linkedin.com/in/nafeesalmahadi007/"><img src="assets/readme/me_linkedin.png" alt="LinkedIn" height="38"></a>
<a href="https://scholar.google.com/citations?user=rA9nL5wAAAAJ&hl=en"><img src="assets/readme/me_scholar.png" alt="Google Scholar" height="38"></a>
<a href="https://www.kaggle.com/nafeesalmahadi"><img src="assets/readme/me_kaggle.png" alt="Kaggle" height="38"></a>
</p>

If you use P2 in a paper, please cite it. The text is at the bottom of the [website](https://p2-lang.github.io). Ideas and mistakes are welcome in the [issues](https://github.com/p2-lang/p2lang/issues), see [how to help](https://github.com/p2-lang/p2lang/blob/main/CONTRIBUTING.md) and the [changelog](https://github.com/p2-lang/p2lang/blob/main/CHANGELOG.md).

## What is in this repository

This is the website [p2-lang.github.io](https://p2-lang.github.io).

| File | What it is |
|---|---|
| `index.html`, `guide.html` | the start page and the language guide |
| `downloads` | the Windows installer, the `.deb` and `.rpm` packages, the extension for VS Code (Visual Studio Code) and VSCodium, and the encrypted book |
| `install.sh`, `install.ps1` | the scripts behind the one-line commands for Linux, macOS and Windows |
| `assets` | pictures, fonts and the 3D animation, made with [three.js](https://threejs.org) (MIT licence) |

## Licence

P2 and all code are free under the MIT licence. The book *Say It, Train It* is not part of it: © 2027 Nafees Al Mahadi, all rights reserved. The logos of other products belong to their owners. The skin photos in `assets/readme/photos.webp` and `assets/fig/photos.webp` come from HAM10000 (Tschandl, Rosendahl and Kittler, 2018, [doi.org/10.1038/sdata.2018.161](https://doi.org/10.1038/sdata.2018.161)), CC BY-NC 4.0, and were changed by P2.
