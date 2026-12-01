# unitsthesis

A LaTeX class for bachelor's and master's theses at the **University of Trieste (UniTs)**.

Every thesis repeats the same work: a title page with the university and department logo, a table of contents, consistent margins and fonts, a bibliography, a list of figures… `unitsthesis` does all of this for you. You describe your thesis with a few class options (title, student, supervisor, department, …) and you only write the chapters.

## Contents

- [What the class does for you](#what-the-class-does-for-you)
- [Requirements](#requirements)
- [Installation](#installation)
- [Organising the thesis folder](#organising-the-thesis-folder)
- [A complete example](#a-complete-example)
- [Compiling](#compiling)
- [How to write the options](#how-to-write-the-options)
- [Class options](#class-options)
  - [Thesis data](#thesis-data)
  - [Title page labels](#title-page-labels)
  - [Layout and language](#layout-and-language)
  - [Other options](#other-options)
- [Department logos](#department-logos)
- [Structure of the document](#structure-of-the-document)
- [The title page](#the-title-page)
- [Epigraph](#epigraph)
- [Writing the chapters](#writing-the-chapters)
- [Page layout and typography](#page-layout-and-typography)
- [Language and cross-references](#language-and-cross-references)
- [Bibliography](#bibliography)
  - [1. The `.bib` file](#1-the-bib-file)
  - [2. Importing the file](#2-importing-the-file)
  - [3. Citing in the text](#3-citing-in-the-text)
  - [4. The printed bibliography](#4-the-printed-bibliography)
  - [Entry types and fields](#entry-types-and-fields)
  - [Exporting from a reference manager](#exporting-from-a-reference-manager)
  - [Bibliography tips](#bibliography-tips)
- [Mathematics](#mathematics)
- [Figures and tables](#figures-and-tables)
- [Packages loaded by the class](#packages-loaded-by-the-class)
- [Warnings and common mistakes](#warnings-and-common-mistakes)
- [TeXstudio support](#texstudio-support)
- [Known limitations](#known-limitations)
- [License](#license)

## What the class does for you

When you compile a document with `unitsthesis`, the class automatically:

- builds the **title page** from the options, with the logo of your department (the logos of several UniTs departments are already included);
- writes the title page texts in **Italian or English** (*Laureando* / *Candidate*, *Relatore* / *Supervisor*, …) and lets you change each of them, for example to use the feminine form;
- adds an optional **epigraph** (a quotation on its own page) after the title page;
- adds the **table of contents** after the title page, with Roman page numbers;
- starts your chapters on page 1, with the chapter name and the page number in the header;
- adds the **bibliography** at the end, listed in the table of contents, with numeric citations;
- adds the **list of figures** and the **list of tables** after the bibliography, but only if the thesis actually contains figures or tables;
- sets up fonts, margins, line spacing, paragraphs, lists, captions, links and cross-references;
- fills the PDF properties (title, subject, author) from the options;
- warns you when an important piece of information, such as the title or the academic year, is missing.

The body of your document therefore contains only your chapters.

## Requirements

- **LuaLaTeX** (recommended) or **XeLaTeX**. The class uses `fontspec` and `unicode-math`, which do not work with pdfLaTeX.
- **biber**, which processes the bibliography. It is part of TeX Live and MiKTeX.
- A recent **TeX Live** (2023 or later) or **MiKTeX** with the packages listed in [Packages loaded by the class](#packages-loaded-by-the-class). A full TeX Live installation already contains all of them.
- **git**, to download the class.

Any editor works: TeXstudio, VS Code with LaTeX Workshop, Overleaf (upload the files of the repository and set the compiler to LuaLaTeX), or a plain text editor with `latexmk`.

## Installation

Clone the repository. The folder you get is ready to become the folder of your thesis:

```sh
git clone <repository-url> my-thesis
cd my-thesis
```

It contains:

| File | Purpose |
|---|---|
| `unitsthesis.cls` | The class itself. |
| `unitsthesis.images/departments/` | Logos of the UniTs departments, already included and used on the title page (see [Department logos](#department-logos)). |
| `unitsthesis.cwl` | Optional completion file for TeXstudio (see [TeXstudio support](#texstudio-support)). |
| `README.md` | This guide. |
| `LICENSE` | MIT license. |

Create your main file (for example `main.tex`) in this folder and compile it there. LaTeX finds the class and the logos because they are in the same folder; nothing has to be installed system-wide.

> **Several theses, one copy of the class.** If you prefer to keep the class in a single place (for example to update it with `git pull` for all your documents), clone it once and, in the folder of each thesis, create two links named `unitsthesis.cls` and `unitsthesis.images` pointing to the files of the clone. The logo folder must be reachable from the folder you compile from, so link it even if the class itself is found through `TEXINPUTS`.

To get a newer version of the class later, run `git pull` in the cloned folder.

## Organising the thesis folder

A layout that keeps a long thesis tidy:

```
my-thesis/
├── main.tex                 preamble and list of chapters
├── bibliography.bib         references
├── chapters/
│   ├── introduction.tex
│   ├── background.tex
│   ├── method.tex
│   ├── results.tex
│   └── conclusions.tex
├── images/                  figures and plots (PDF, PNG, JPG)
├── unitsthesis.cls
└── unitsthesis.images/
```

- Each chapter lives in its own file and is included in `main.tex` with `\input`.
- Write `\graphicspath{{images/}}` in the preamble, so that `\includegraphics{plot.pdf}` finds `images/plot.pdf`.
- Prefer **PDF** for plots and diagrams (they stay sharp at any zoom) and **JPG** or **PNG** for photos.

## A complete example

This `main.tex` uses **every option** of the class. Optional options can simply be removed; the comments say what each one does.

```latex
\documentclass[
    % ---- Thesis data ------------------------------------------------------
    Title = {{Titolo della tesi}},                        % thesis title
    Subtitle = {{Un sottotitolo che descrive il lavoro}}, % optional
    Student = {{Mario Rossi}},                            % student's name
    StudentID = SM1234567,                                % optional: matricola
    Teacher = {{Prof.~Anna Bianchi}},                     % supervisor
    SecondTeacher = {{Dott.~Luca Verdi}},                 % optional: co-supervisor
    Department = {{Dipartimento di Ingegneria e Architettura}},
    DepartmentCode = dia,                                 % logo: deams, df, dia, mige
    Course = {{Corso di Laurea in Ingegneria Informatica}},
    AcademicYear = {{2025/2026}},
    % ---- Title page labels (optional, they replace the defaults) ----------
    ThesisType = {{Tesi di laurea magistrale}},           % default: Tesi di laurea triennale
    StudentLabel = Laureando,                             % e.g. Laureanda
    TeacherLabel = Relatrice,                             % default: Relatore
    SecondTeacherLabel = Correlatore,                     % e.g. Correlatrice
    % ---- Layout and language (optional) -----------------------------------
    Language = italian,                                   % italian or english
    FontSize = 12pt,                                      % 10pt, 11pt or 12pt
    LineSpacing = 1.25,                                   % line spacing factor
    Side = oneside                                        % oneside or twoside
]{unitsthesis}

% Bibliography database
\addbibresource{bibliography.bib}

% Optional: a quotation printed on its own page after the title page
\Epigraph[Francesco De Gregori, \textit{La leva calcistica della classe '68}]{%
    Ma Nino non aver paura\\
    di sbagliare un calcio di rigore%
}

% Folder of figures and plots
\graphicspath{{images/}}

% Extra packages for your own needs
\usepackage{tikz}

\begin{document}
    \input{chapters/introduction.tex}
    \input{chapters/background.tex}
    \input{chapters/method.tex}
    \input{chapters/results.tex}
    \input{chapters/conclusions.tex}
\end{document}
```

A chapter file, for example `chapters/introduction.tex`:

```latex
\chapter{Introduzione}\label{chap:introduction}

Il problema studiato in questa tesi è stato introdotto da Knuth~\cite{knuth1984}
e ripreso in numerosi lavori successivi~\cite{lamport1994, mittelbach2023}.

\section{Obiettivi}\label{sec:goals}

Gli obiettivi sono descritti nella \autoref{sec:goals}, mentre la
\autoref{fig:overview} riassume il metodo.

\begin{figure}[ht]
    \centering
    \includegraphics[width = 0.7\textwidth]{overview.pdf}
    \caption{Schema generale del metodo}\label{fig:overview}
\end{figure}
```

And the matching `bibliography.bib`:

```bibtex
@book{knuth1984,
    author    = {Donald E. Knuth},
    title     = {The {\TeX}book},
    publisher = {Addison-Wesley},
    location  = {Reading, MA},
    year      = {1984}
}

@book{lamport1994,
    author    = {Leslie Lamport},
    title     = {{\LaTeX}: A Document Preparation System},
    edition   = {2},
    publisher = {Addison-Wesley},
    year      = {1994}
}

@book{mittelbach2023,
    author    = {Frank Mittelbach and Ulrike Fischer},
    title     = {The {\LaTeX} Companion},
    edition   = {3},
    publisher = {Addison-Wesley},
    year      = {2023}
}
```

Note what is **not** in the document: no `\maketitle`, `\tableofcontents`, `\printbibliography` or `\listoffigures`. The class adds them in the right place.

The same thesis in English only needs `Language = english` and English labels where you want something different from the defaults (*Bachelor's thesis*, *Candidate*, *Supervisor*, *Co-supervisor*, *Academic Year*).

## Compiling

The easiest way is `latexmk`, which runs LuaLaTeX and biber as many times as needed and recompiles only when something changed:

```sh
latexmk -lualatex main.tex      # build main.pdf
latexmk -lualatex -pvc main.tex # rebuild automatically at every save
latexmk -c                      # delete the auxiliary files
```

By hand, the sequence is:

```sh
lualatex main
biber main
lualatex main
lualatex main
```

Several runs are needed because the table of contents, the bibliography, the cross-references and the lists of figures and tables are written during one run and read during the next one. Until then you may see `??` instead of a reference number, or citations shown as their key: this is normal, compile again.

**Editors.**

- *TeXstudio*: in *Options → Configure TeXstudio → Build* set the *Default Compiler* to **LuaLaTeX** and the *Default Bibliography Tool* to **Biber**.
- *VS Code (LaTeX Workshop)*: choose the recipe `latexmk (lualatex)`.
- *Overleaf*: in the project menu set the *Compiler* to **LuaLaTeX**; biber is run automatically.

## How to write the options

Options are written as `Key = value` pairs, separated by **commas**, inside the square brackets of `\documentclass`.

- Wrap every value that contains spaces, commas, accents or commands in **double braces**: `Title = {{Analisi di un modello, con applicazioni}}`. A single word or code can be written without braces: `DepartmentCode = dia`.
- Do not forget the **comma** at the end of each option except the last one. Without it, the next option is read as part of the previous value and silently lost (the class will warn you that the option is empty).
- Use `~` for a non-breaking space between a title and a name: `{{Prof.~Anna Bianchi}}`.
- Accented letters can be typed directly: `{{Università}}`.
- The order of the options does not matter. Option names are case sensitive (`Title`, not `title`).

## Class options

Summary of all the options:

| Option | Group | Default | Shown on |
|---|---|---|---|
| [`Title`](#title) | Thesis data | empty | title page, PDF properties |
| [`Subtitle`](#subtitle) | Thesis data | empty | title page, PDF properties |
| [`Student`](#student) | Thesis data | empty | title page, PDF properties |
| [`StudentID`](#studentid) | Thesis data | empty | title page |
| [`Teacher`](#teacher) | Thesis data | empty | title page |
| [`SecondTeacher`](#secondteacher) | Thesis data | empty | title page |
| [`Department`](#department) | Thesis data | empty | title page |
| [`DepartmentCode`](#departmentcode) | Thesis data | empty | title page (logo) |
| [`Course`](#course) | Thesis data | empty | title page |
| [`AcademicYear`](#academicyear) | Thesis data | empty | title page |
| [`ThesisType`](#thesistype) | Labels | depends on language | title page |
| [`StudentLabel`](#studentlabel) | Labels | depends on language | title page |
| [`TeacherLabel`](#teacherlabel) | Labels | depends on language | title page |
| [`SecondTeacherLabel`](#secondteacherlabel) | Labels | depends on language | title page |
| [`Language`](#language) | Layout | `italian` | whole document |
| [`FontSize`](#fontsize) | Layout | `12pt` | whole document |
| [`LineSpacing`](#linespacing) | Layout | `1.25` | whole document |
| [`Side`](#side) | Layout | `oneside` | whole document |

### Thesis data

These options fill the title page. The ones marked *recommended* produce a warning when they are missing, because a title page without them is incomplete.

#### `Title`
- **Default:** empty (*recommended*)
- **Example:** `Title = {{Titolo della tesi}}`

The title of the thesis. It is printed in large bold type in the middle of the title page and it is stored as the title in the PDF properties, so it is shown by PDF readers and search engines. A long title is broken over several lines automatically; you can force a line break with `\\`.

#### `Subtitle`
- **Default:** empty
- **Example:** `Subtitle = {{Un sottotitolo che descrive il lavoro}}`

An optional subtitle, printed in bold below the title in a smaller size. It is stored as the subject in the PDF properties. Leave it out if the thesis has no subtitle.

#### `Student`
- **Default:** empty (*recommended*)
- **Example:** `Student = {{Mario Rossi}}`

Full name of the student. It is printed in the bottom-left block of the title page, below the label set by [`StudentLabel`](#studentlabel), and it is stored as the author in the PDF properties.

#### `StudentID`
- **Default:** empty
- **Example:** `StudentID = SM1234567`

Student ID (*numero di matricola*), printed on a new line below the student's name. If empty, the line is omitted.

#### `Teacher`
- **Default:** empty (*recommended*)
- **Example:** `Teacher = {{Prof.~Anna Bianchi}}`

Name of the supervisor (*relatore*), printed in the bottom-right block of the title page, below the label set by [`TeacherLabel`](#teacherlabel). Include the academic title (*Prof.*, *Prof.ssa*, *Dott.*) if you want it to appear.

#### `SecondTeacher`
- **Default:** empty
- **Example:** `SecondTeacher = {{Dott.~Luca Verdi}}`

Name of the co-supervisor (*correlatore*), printed below the supervisor with its own label (see [`SecondTeacherLabel`](#secondteacherlabel)). If empty, the co-supervisor block is omitted entirely. To list two co-supervisors, separate them with a line break: `{{Dott.~Luca Verdi \\ Dott.ssa Sara Neri}}`.

#### `Department`
- **Default:** empty (*recommended*)
- **Example:** `Department = {{Dipartimento di Ingegneria e Architettura}}`

Full name of the department, printed in capital letters below the university name. If empty, the line is omitted. This option is only text: the logo is chosen by [`DepartmentCode`](#departmentcode). If the name is too long for one line, put a `|` where it should break, for example `Department = {{Dipartimento di Matematica, | Informatica e Geoscienze}}`. A `\\` cannot be used here, because packages such as `geometry` also read the class options.

#### `DepartmentCode`
- **Default:** empty (*recommended*)
- **Values:** `deams`, `df`, `dia`, `mige`, or the code of a logo you added
- **Example:** `DepartmentCode = dia`

Code of the department, used to choose the logo at the top of the title page: the class looks for the file `unitsthesis.images/departments/<DepartmentCode>.pdf`. The logos listed in [Department logos](#department-logos) are **already included**, so for those departments you only need to write the code. If the file does not exist, the title page is built without the logo and a warning is shown.

#### `Course`
- **Default:** empty (*recommended*)
- **Example:** `Course = {{Corso di Laurea in Ingegneria Informatica}}`

Name of the degree course, printed below the department. If empty, the line is omitted.

#### `AcademicYear`
- **Default:** empty (*recommended*)
- **Example:** `AcademicYear = {{2025/2026}}`

Academic year of the graduation session, printed at the bottom of the title page after the label *Anno Accademico* (or *Academic Year* in English). Note that it is the academic year the session belongs to, which may differ from the calendar year (a session in March 2027 usually belongs to the academic year 2025/2026). If empty, the whole line is omitted.

### Title page labels

The fixed texts of the title page depend on [`Language`](#language). These options replace each of them, for example to use the feminine form or to write *Tesi di laurea magistrale*. If an option is empty, the default text of the language is used.

#### `ThesisType`
- **Default:** `Tesi di laurea triennale` (Italian), `Bachelor's thesis` (English)
- **Example:** `ThesisType = {{Tesi di laurea magistrale}}`, `ThesisType = {{Master's thesis}}`

Type of thesis, printed in capital letters below the course name.

#### `StudentLabel`
- **Default:** `Laureando` (Italian), `Candidate` (English)
- **Example:** `StudentLabel = Laureanda`

Label printed in bold above the student's name.

#### `TeacherLabel`
- **Default:** `Relatore` (Italian), `Supervisor` (English)
- **Example:** `TeacherLabel = Relatrice`

Label printed in bold above the supervisor's name.

#### `SecondTeacherLabel`
- **Default:** `Correlatore` (Italian), `Co-supervisor` (English)
- **Example:** `SecondTeacherLabel = Correlatrice`, `SecondTeacherLabel = Correlatori`

Label printed in bold above the co-supervisor's name. It is used only if [`SecondTeacher`](#secondteacher) is given.

### Layout and language

#### `Language`
- **Default:** `italian`
- **Values:** `italian`, `english` (other `babel` languages, with the limits below)
- **Example:** `Language = english`

Language of the document. It is passed to `babel`, which sets:

- the **hyphenation** rules, used to break long words at the end of a line;
- the **names generated by LaTeX**: *Indice* / *Contents*, *Capitolo* / *Chapter*, *Bibliografia* / *Bibliography*, *Elenco delle figure* / *List of Figures*, *Figura* / *Figure* in captions, …;
- typographic details such as quotation marks.

It also chooses the default [title page labels](#title-page-labels) and the names used by `\autoref` (see [Language and cross-references](#language-and-cross-references)).

Italian and English are fully supported. Any other language known to `babel` (for example `slovene` or `german`) works for hyphenation and for the names generated by LaTeX, but the title page labels stay in Italian unless you set them with the label options, and `\autoref` uses the names of `hyperref`.

#### `FontSize`
- **Default:** `12pt`
- **Values:** `10pt`, `11pt`, `12pt`
- **Example:** `FontSize = 11pt`

Size of the main text, passed to the `book` class. Headings, footnotes and captions are scaled accordingly. Most theses use 12 pt, which is also the most comfortable size on A4 paper with these margins.

#### `LineSpacing`
- **Default:** `1.25`
- **Example:** `LineSpacing = 1.5`

Line spacing factor, applied to the whole text through `\setstretch`. `1` is single spacing; values between `1.2` and `1.5` are common in theses (the "interlinea 1,5" of word processors corresponds roughly to `1.25`–`1.5` here). Footnotes, captions and the content of figures and tables keep single spacing. Increasing the spacing increases the number of pages.

#### `Side`
- **Default:** `oneside`
- **Values:** `oneside`, `twoside`
- **Example:** `Side = twoside`

Choose `oneside` if the thesis is read on screen or printed on one side of the paper: every page has the same layout and the page number is always on the right.

Choose `twoside` if the thesis is printed on both sides of the paper: the page number is on the outer side of each page (left on even pages, right on odd pages) and every chapter starts on an odd (right-hand) page, adding a blank page when needed.

### Other options

Any option not listed above is passed to the `book` class. The most useful one is `draft`, which replaces images with empty frames (much faster compilation) and marks overfull lines with a black box, so that you can find the lines that stick into the margin:

```latex
\documentclass[
    draft,
    Title = {{Titolo della tesi}},
    ...
]{unitsthesis}
```

Remove it before producing the final PDF.

## Department logos

The logos of these departments are **already included** in `unitsthesis.images/departments/`. Write the code in the `DepartmentCode` option and the logo appears on the title page, without any extra step:

| `DepartmentCode` | Department |
|---|---|
| `deams` | Dipartimento di Scienze Economiche, Aziendali, Matematiche e Statistiche |
| `df` | Dipartimento di Fisica |
| `dia` | Dipartimento di Ingegneria e Architettura |
| `mige` | Dipartimento di Matematica, Informatica e Geoscienze |

To use a department that is not in the list:

1. get its logo as a PDF (a vector PDF looks best when printed);
2. save it as `unitsthesis.images/departments/<code>.pdf`, choosing a short lowercase code;
3. write `DepartmentCode = <code>` in the options.

The logo is scaled to a height of 3 cm, keeping its proportions and never exceeding the width of the text.

## Structure of the document

The final PDF is made of these parts, in this order:

| Part | Added by | Page numbers |
|---|---|---|
| Title page | the class | none |
| Epigraph | the class, only if `\Epigraph` is used | none |
| Table of contents | the class | Roman (i, ii, …) |
| Your chapters | you | Arabic, starting from 1 |
| Bibliography | the class | Arabic, continued |
| List of figures | the class, only if there are figures | Arabic, continued |
| List of tables | the class, only if there are tables | Arabic, continued |

The bibliography and the two lists are unnumbered chapters, listed in the table of contents like the other chapters.

The class decides whether to print the list of figures and the list of tables by reading the `.lof` and `.lot` files written in the previous run. After adding the first figure or table, the list appears from the second compilation onwards (`latexmk` does this automatically).

## The title page

From top to bottom, the title page contains:

1. the logo of the department ([`DepartmentCode`](#departmentcode));
2. **UNIVERSITÀ DEGLI STUDI DI TRIESTE**, followed by a horizontal rule;
3. the department in capitals ([`Department`](#department));
4. the course ([`Course`](#course));
5. the type of thesis in capitals ([`ThesisType`](#thesistype));
6. the title and subtitle in bold ([`Title`](#title), [`Subtitle`](#subtitle));
7. two blocks side by side:
   - on the left, the student: label ([`StudentLabel`](#studentlabel)), name ([`Student`](#student)) and ID ([`StudentID`](#studentid));
   - on the right, the supervisor: label ([`TeacherLabel`](#teacherlabel)) and name ([`Teacher`](#teacher)), followed by the optional co-supervisor ([`SecondTeacherLabel`](#secondteacherlabel), [`SecondTeacher`](#secondteacher));
8. the academic year ([`AcademicYear`](#academicyear)).

Empty optional fields are simply left out, so the layout stays tidy.

Default labels by language:

| Text | `italian` | `english` |
|---|---|---|
| Type of thesis | Tesi di laurea triennale | Bachelor's thesis |
| Student | Laureando | Candidate |
| Supervisor | Relatore | Supervisor |
| Co-supervisor | Correlatore | Co-supervisor |
| Academic year | Anno Accademico | Academic Year |

The university name is always written in Italian, because it is the official name that also appears in the logos.

## Epigraph

An epigraph is a short quotation placed at the beginning of the thesis. To add one, use `\Epigraph` in the **preamble**, that is between `\documentclass` and `\begin{document}`:

```latex
\Epigraph[<author>]{<text>}
```

- `<text>` is the quotation. It is printed in italics; use `\\` to break lines (for example between the lines of a poem or a song) and a blank line to start a new paragraph.
- `<author>` is optional. When present, it is printed below the quotation, preceded by a dash. It may also contain the source, for example the title of a book or a song.

```latex
\Epigraph[Donald E. Knuth]{%
    Beware of bugs in the above code;\\
    I have only proved it correct, not tried it.%
}
```

The quotation is printed on its own page, right after the title page and before the table of contents, in a block aligned to the right in the upper third of the page. The page has no header and no page number. With `Side = twoside` the table of contents still starts on a right-hand page.

If `\Epigraph` is not used, no page is added. If it is used more than once, only the last quotation is printed. Using it inside the document body raises an error, because the epigraph page is built at `\begin{document}`.

## Writing the chapters

The class is based on `book`, so all its sectioning commands are available:

| Command | Numbering | In the table of contents |
|---|---|---|
| `\chapter{…}` | 1, 2, 3 | yes |
| `\section{…}` | 1.1, 1.2 | yes |
| `\subsection{…}` | 1.1.1 | yes (change with `\setcounter{tocdepth}{1}` to hide it) |
| `\subsubsection{…}` | not numbered | no |
| `\paragraph{…}` | not numbered, run-in title | no |

**Unnumbered chapters**, such as acknowledgements or an abstract, are written with `\chapter*`. They are not added to the table of contents and do not change the header automatically; to do both:

```latex
\chapter*{Ringraziamenti}
\addcontentsline{toc}{chapter}{Ringraziamenti}
\markboth{Ringraziamenti}{}
```

**Appendices** follow `\appendix`: the chapters after it are numbered A, B, C. The bibliography and the lists are still added at the very end by the class.

```latex
\begin{document}
    \input{chapters/introduction.tex}
    ...
    \input{chapters/conclusions.tex}

    \appendix
    \input{chapters/appendix-code.tex}
\end{document}
```

**Footnotes** work as usual with `\footnote{…}`.

## Page layout and typography

| Setting | Value |
|---|---|
| Paper | A4 |
| Margins | 3 cm left and right, 4 cm top, 3.5 cm bottom |
| Main font | Latin Modern Roman, the classic LaTeX font |
| Math font | Latin Modern Math, matching the text |
| Text size | [`FontSize`](#fontsize), 12 pt by default |
| Line spacing | [`LineSpacing`](#linespacing), 1.25 by default |
| Paragraphs | No first-line indentation; paragraphs are separated by a blank line |
| Lists | `itemize`, `enumerate` and `description` are compact, with a small space between items |

**Paragraphs.** A new paragraph starts after an empty line in the source. Do not use `\\` or `\newline` to start a paragraph: they only break the line and leave the spacing wrong.

**Headers.** On every page of the chapters the header shows the chapter name on the left and the page number on the right, above a thin rule (with `twoside`, the page number moves to the outer side). On the first page of each chapter the header contains only the page number, at the top, without rule. The title page has no header.

The page style used for the chapters is called `style`; you can use it with `\thispagestyle{style}` or `\pagestyle{style}` if you change the page style somewhere in your document.

## Language and cross-references

Hyphenation follows the [`Language`](#language) option. If the LuaLaTeX installation has no hyphenation patterns for that language (this happens with some Linux distribution packages), the class loads them by itself while compiling, so long words are still hyphenated correctly.

To refer to a chapter, section, figure, table or equation, give it a label and refer to it with `\autoref`. The command writes the name of the object in the document language, and the whole text is a link:

```latex
\section{Risultati}\label{sec:results}
...
\begin{equation}\label{eq:model}
    y = a x + b
\end{equation}
...
Come mostrato nella \autoref{sec:results}, l'\autoref{eq:model} ...
% → "Come mostrato nella Sezione 3.2, l'Equazione 3.1 ..."
```

| Reference to | `italian` | `english` |
|---|---|---|
| `\section`, `\subsection`, `\subsubsection` | Sezione | Section |
| figure | Figura | Figure |
| table | Tabella | Table |
| equation | Equazione | Equation |

Other commands:

- `\ref{label}` writes only the number (`3.2`);
- `\eqref{label}` writes the equation number in parentheses (`(3.1)`);
- `\pageref{label}` writes the page number.

A good habit is to prefix labels with the type of object (`chap:`, `sec:`, `fig:`, `tab:`, `eq:`), so that they are easy to recognise.

## Bibliography

The bibliography is managed by `biblatex`, with `biber` as the program that reads the references. Using it takes four steps.

### 1. The `.bib` file

References are stored in a plain text file with extension `.bib`, for example `bibliography.bib`, in the folder of the thesis. Each reference is an **entry**: a type (`@book`, `@article`, …), a **key** chosen by you, and a list of fields.

```bibtex
@article{smith2020,
    author       = {John Smith and Maria Garcia},
    title        = {A Study of Discrete-Time Models},
    journaltitle = {Journal of Applied Mathematics},
    volume       = {12},
    number       = {3},
    pages        = {45--67},
    year         = {2020},
    doi          = {10.1234/jam.2020.003}
}
```

- The **key** (`smith2020`) is the name you use to cite the entry. It must be unique; a common convention is the first author's surname followed by the year.
- **Authors** are separated by `and`, never by commas: `{John Smith and Maria Garcia}`.
- Page ranges use a double dash: `45--67`.
- Accented letters can be typed directly (`{Università degli Studi di Trieste}`), since biber reads UTF-8.

### 2. Importing the file

Declare the file in the preamble of `main.tex`, before `\begin{document}`:

```latex
\addbibresource{bibliography.bib}
```

The extension `.bib` is required. You can declare more than one file by repeating the command.

Do **not** load `biblatex` again and do **not** write `\printbibliography`: the class already does both.

### 3. Citing in the text

| Command | Result | Use |
|---|---|---|
| `\cite{smith2020}` | [4] | Standard citation. |
| `\cite{smith2020, knuth1984}` | [2, 4] | Several works at once. |
| `\cite{a, b, c}` (consecutive numbers) | [3–5] | Consecutive numbers are compressed. |
| `\cite[p.~23]{knuth1984}` | [2, p. 23] | Citation of a specific page. |
| `\cite[cap.~3]{knuth1984}` | [2, cap. 3] | Citation of a chapter or section. |
| `\textcite{smith2020}` | Smith e Garcia [4] | The authors become part of the sentence ("Smith and Garcia" in English). |
| `\footcite{smith2020}` | footnote with [4] | Citation in a footnote. |
| `\nocite{key}` | nothing in the text | Adds the entry to the bibliography without citing it. |
| `\nocite{*}` | nothing in the text | Adds **all** the entries of the `.bib` file. |

Put a non-breaking space `~` before `\cite`, so that the number is never alone at the start of a line:

```latex
Questo risultato è noto in letteratura~\cite{smith2020}.
Secondo \textcite{smith2020}, il modello converge in pochi passi.
La dimostrazione completa si trova in~\cite[pp.~45--50]{smith2020}.
```

### 4. The printed bibliography

The class prints the bibliography automatically at the end of the document, as an unnumbered chapter (*Bibliografia* or *Bibliography*) listed in the table of contents. It contains only the works you cited (plus those added with `\nocite`).

The style is configured as follows:

| Setting | Value | Effect |
|---|---|---|
| `backend` | `biber` | Supports Unicode and modern `.bib` fields. |
| `style` | `numeric-comp` | Citations are numbers in square brackets; consecutive numbers are compressed: [1, 3–5]. |
| `sorting` | `ynt` | Entries are sorted by **y**ear, then author **n**ame, then **t**itle. The numbers follow this order. |

Long URLs and DOIs are broken across lines when needed, so they do not stick into the margin.

### Entry types and fields

The most common entry types and their main fields (required fields in bold):

| Type | For | Main fields |
|---|---|---|
| `@article` | journal articles | **author, title, journaltitle, year**, volume, number, pages, doi |
| `@book` | books | **author, title, year**, publisher, location, edition |
| `@incollection` | chapters of edited books | **author, title, booktitle, year**, editor, publisher, pages |
| `@inproceedings` | conference papers | **author, title, booktitle, year**, editor, pages, doi |
| `@thesis` | theses | **author, title, type, institution, year** |
| `@report` | technical reports | **author, title, type, institution, year** |
| `@online` | web pages | **title, url, urldate**, author, organization, year |
| `@software` | software and libraries | **author, title, year**, version, url |
| `@misc` | anything else | title, author, year, howpublished, url |

More examples:

```bibtex
@inproceedings{rossi2019,
    author    = {Mario Rossi},
    title     = {Optimal Control of Training Loads},
    booktitle = {Proceedings of the International Conference on Sport Science},
    pages     = {101--110},
    year      = {2019},
    doi       = {10.5555/icss.2019.101}
}

@thesis{bianchi2022,
    author      = {Anna Bianchi},
    title       = {Modelli matematici per lo sport},
    type        = {Tesi di laurea magistrale},
    institution = {Università degli Studi di Trieste},
    year        = {2022}
}

@online{ijf2024,
    author       = {{International Judo Federation}},
    title        = {Sport and Organisation Rules},
    url          = {https://www.example.org/rules},
    urldate      = {2026-01-15},
    year         = {2024}
}

@software{python,
    author  = {{Python Software Foundation}},
    title   = {Python},
    version = {3.12},
    url     = {https://www.python.org},
    year    = {2023}
}
```

Notes:

- Organisations used as authors need **double braces** (`{{International Judo Federation}}`), otherwise biber reads "Federation" as a surname.
- `urldate` is the date you consulted the page, in the format `YYYY-MM-DD`.
- Prefer the `doi` field to a `url` for articles: it is permanent and becomes a link.
- The traditional BibTeX names `journal` and `address` are also accepted and are converted to `journaltitle` and `location`.

### Exporting from a reference manager

You do not have to write the entries by hand:

- **Zotero**: select the references, *right click → Export Items…* and choose the **BibLaTeX** format. With the *Better BibTeX* add-on, Zotero can also keep the `.bib` file updated automatically and generate stable keys.
- **Google Scholar**: click the quotation mark under a result, then *BibTeX*, and copy the entry into your file.
- **DOI**: many publishers offer a "Cite" or "Export citation" button with a BibTeX option on the article page.

Always check exported entries: titles in capitals, missing pages or wrong entry types are common.

### Bibliography tips

- After changing the `.bib` file, biber must be run again (`latexmk` does it automatically).
- If a citation appears as its key in bold (**smith2020**), the key is wrong or biber has not been run.
- If the bibliography does not change after editing the `.bib` file, delete the auxiliary files (`latexmk -c`) and compile again.
- Keep one `.bib` file for the whole thesis: it is simpler to maintain and avoids duplicate keys.

## Mathematics

The class loads `amsmath`, `mathtools` and `unicode-math` with the Latin Modern Math font, so all the usual commands and environments are available: `equation`, `align`, `gather`, `multline`, `cases`, `\mathbb{R}`, `\mathcal{L}`, `\operatorname{…}`, and so on. You can also type Unicode symbols directly in formulas (`α`, `≤`, `∑`).

```latex
\begin{align}
    x(t+1) &= x(t) + \alpha \, u(t) \label{eq:state} \\
    J      &= \sum_{t=0}^{T-1} \bigl( x(t)^2 + \lambda u(t)^2 \bigr)
\end{align}
```

In addition the class provides:

- `\mathds` from `dsfont`, for double-struck digits such as the indicator function `\mathds{1}_{A}(x)`;
- the operators `\argmin` and `\argmax`, whose subscript goes below in displayed formulas:

  ```latex
  \[
      u^* = \argmin_{u \in U} J(u)
  \]
  ```

- extra vertical space between the rows of `array` and `tabular` (`\arraystretch` = 1.5), useful for matrices and tables with fractions.

## Figures and tables

Figures are included with `graphicx`; tables are best written with the `tblr` environment of `tabularray`, which is already loaded. Captions are handled by `caption`:

- figure captions go **below** the figure and table captions go **above** the table, as is customary;
- all captions are **centred**, also when they span more than one line.

```latex
\begin{figure}[ht]
    \centering
    \includegraphics[width = 0.8\textwidth]{diagram.pdf}
    \caption{Schema del metodo proposto}\label{fig:diagram}
\end{figure}

\begin{table}[ht]
    \centering
    \caption{Valori dei parametri}\label{tab:parameters}
    \begin{tblr}{
        colspec = {lc},
        hline{1,Z} = {0.08em},   % thick rules at the top and bottom
        hline{2} = {0.05em},     % thin rule below the header
    }
        Parametro & Valore \\
        $\alpha$  & $0.5$  \\
        $\beta$   & $1.2$  \\
    \end{tblr}
\end{table}
```

Some advice:

- `[ht]` lets LaTeX place the figure **h**ere or at the **t**op of a page. Figures "float": they are not always exactly where they appear in the source, and that is normal. Refer to them with `\autoref` instead of writing "the figure below".
- Size images relative to the text width (`width = 0.8\textwidth`), so that they adapt to the margins.
- Every captioned figure and table appears in the list of figures or the list of tables. To show a shorter text in the list, give it in square brackets: `\caption[Short text]{Long caption, with all the details}`.
- If you use images taken from other works, cite their source in the caption.

## Packages loaded by the class

These packages are already loaded and configured: do not load them again in your preamble, and do not load packages that conflict with them (for example `inputenc`, `fontenc` or `amssymb`, which are not needed with LuaLaTeX and `unicode-math`).

| Area | Packages | Main settings |
|---|---|---|
| Options | `kvoptions`, `ifthen` | Read the class options. |
| Page | `geometry` | A4, margins listed above. |
| Text | `parskip`, `setspace`, `fontspec`, `xcolor` | Blank line between paragraphs, line spacing, Latin Modern, colours. |
| Lists | `enumitem` | Compact lists. |
| Language | `babel` | Language from the `Language` option. |
| Headers | `fancyhdr` | Page styles `style` and `plain`. |
| Bibliography | `csquotes`, `biblatex` | biber, `numeric-comp`, `ynt`. |
| Math | `amsmath`, `mathtools`, `unicode-math`, `dsfont`, `array` | Latin Modern Math, `\argmin`, `\argmax`. |
| Figures and tables | `graphicx`, `tabularray`, `caption` | Table captions above, centred captions. |
| Links | `hyperref` | Loaded last, links without coloured boxes, PDF metadata. |

Other packages can be loaded normally in your preamble, for example `tikz` (diagrams), `siunitx` (numbers and units), `listings` or `minted` (source code), `subcaption` (sub-figures), `pdfpages` (PDF pages from other documents).

## Warnings and common mistakes

The class writes these warnings in the log file without stopping the compilation:

| Warning | Meaning | What to do |
|---|---|---|
| `Option 'X' is empty` | One of `Title`, `Student`, `Teacher`, `Department`, `DepartmentCode`, `Course`, `AcademicYear` has no value. | Add the option. If it is already there, check the comma at the end of the previous option. |
| `Logo for department 'X' not found` | There is no file `unitsthesis.images/departments/X.pdf`. | Check the code against [Department logos](#department-logos), or add the logo. |

Other common problems:

| Problem | Cause and solution |
|---|---|
| A field of the title page is missing, or contains the text of another field | A comma is missing between two options. |
| Error with a value containing a comma or `=` | The value must be wrapped in double braces. |
| `??` instead of a number | The document needs another compilation, or the label does not exist. |
| Citations shown as their key, empty bibliography | biber was not run: compile with `latexmk`, or run `biber main` and then LuaLaTeX again. |
| The list of figures or tables does not appear | Compile once more. |
| `fontspec` error at the start | The document is compiled with pdfLaTeX: switch to LuaLaTeX or XeLaTeX. |
| `File 'unitsthesis.cls' not found` | The class is not in the folder of `main.tex` (see [Installation](#installation)). |
| A word is not hyphenated correctly | Tell LaTeX where it can break: `\hyphenation{pa-ro-la}` in the preamble. |

## TeXstudio support

`unitsthesis.cwl` tells TeXstudio which options and commands the class provides, so that the editor can complete them and does not mark them as unknown. With it, TeXstudio:

- completes all the class options inside `\documentclass[...]`, and offers the values of `Language` and `Side`;
- knows the commands of the packages loaded by the class;
- completes `\argmin`, `\argmax` and the page style `style`.

To install it, copy `unitsthesis.cwl` to the TeXstudio completion folder (on Linux `~/.config/texstudio/completion/user/`, on Windows `%APPDATA%\texstudio\completion\user\`), then enable it in *Options → Configure TeXstudio → Completion*.

## Known limitations

- The `unitsthesis.images` folder must be in the folder you compile from (or linked there).
- Title page labels and `\autoref` names are defined for Italian and English only; other languages use the Italian labels unless they are set with the [label options](#title-page-labels).
- pdfLaTeX is not supported.

## License

Released under the MIT License. See the `LICENSE` file.
