\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{unitsthesis}[2026/10/01 Latex class for UniTs thesis]


% ========================================
% Options
% ========================================

\RequirePackage{kvoptions}

\SetupKeyvalOptions{
    family=options,
    prefix=option@
}

\DeclareStringOption{Course}
\DeclareStringOption{Department}
\DeclareStringOption{DepartmentCode}
\DeclareStringOption[12pt]{FontSize}
\DeclareStringOption[italian]{Language}
\DeclareStringOption[1.25]{LineSpacing}
\DeclareStringOption{SecondTeacher}
\DeclareStringOption[oneside]{Side}
\DeclareStringOption{Student}
\DeclareStringOption{StudentID}
\DeclareStringOption{Teacher}
\DeclareStringOption{Title}
\DeclareStringOption{Subtitle}

\ProcessKeyvalOptions*


% ========================================
% Class extension
% ========================================

\PassOptionsToClass{\option@Side}{book}
\PassOptionsToClass{\option@FontSize}{book}

\LoadClass{book}


% ========================================
% Page settings
% ========================================

\RequirePackage{geometry}
\geometry{
    a4paper,
    hmargin = 3cm,
    top = 4cm,
    bottom = 3.5cm,
    headsep = 1.5cm,
    headheight = 15pt
}

\RequirePackage[
	skip = \baselineskip,
	indent = 0pt
]{parskip}

\RequirePackage{setspace}
\setstretch{\option@LineSpacing}

\RequirePackage{fontspec}
\setmainfont{Latin Modern Roman}

\RequirePackage{xcolor}

\RequirePackage{hyperref}
\hypersetup{hidelinks}

\RequirePackage{enumitem}
\setlist{
    topsep = 0pt,
    partopsep = 0pt,
    parsep = 0pt,
    itemsep = 0.4\baselineskip
}


% ========================================
% Babel
% ========================================

% If babel don't have correct hyphen for language
\ifdefined\directlua
    \@ifundefined{l@\option@Language}{%
        \expandafter\newlanguage\csname l@\option@Language\endcsname
        \directlua{
            require("luatex-hyphen")
            luatexhyphen.loadlanguage("\option@Language", \the\csname l@\option@Language\endcsname)
        }%
    }{}
\fi

\RequirePackage[\option@Language]{babel}

% Names used by \autoref, in the language of the document
\RequirePackage{ifthen}
\ifthenelse{\equal{\option@Language}{english}}{%
    \addto\extrasenglish{%
        \renewcommand{\sectionautorefname}{Section}%
        \renewcommand{\subsectionautorefname}{Section}%
        \renewcommand{\subsubsectionautorefname}{Section}%
        \renewcommand{\figureautorefname}{Figure}%
        \renewcommand{\tableautorefname}{Table}%
        \renewcommand{\equationautorefname}{Equation}%
    }%
}{}
\ifthenelse{\equal{\option@Language}{italian}}{%
    \addto\extrasitalian{%
        \renewcommand{\sectionautorefname}{Sezione}%
        \renewcommand{\subsectionautorefname}{Sezione}%
        \renewcommand{\subsubsectionautorefname}{Sezione}%
        \renewcommand{\figureautorefname}{Figura}%
        \renewcommand{\tableautorefname}{Tabella}%
        \renewcommand{\equationautorefname}{Equazione}%
    }%
}{}


% ========================================
% Fancy style
% ========================================

\RequirePackage{fancyhdr}

\fancypagestyle{style}{%
    \fancyhf{}%

    \if@twoside
        % Even pages
        \fancyhead[LE]{\thepage}%
        \fancyhead[RE]{\nouppercase{\leftmark}}%

        % Odd pages
        \fancyhead[LO]{\nouppercase{\leftmark}}%
        \fancyhead[RO]{\thepage}%
    \else
        \fancyhead[L]{\nouppercase{\leftmark}}%
        \fancyhead[R]{\thepage}%
    \fi

    % Header
    \renewcommand{\headrulewidth}{0.4pt}%

    % Footer
    \fancyfoot{}%
    \renewcommand{\footrulewidth}{0pt}%
}

\fancypagestyle{plain}{%
    \fancyhf{}%
    \if@twoside
        \fancyhead[LE]{\thepage}%
        \fancyhead[RO]{\thepage}%
    \else
        \fancyhead[R]{\thepage}%
    \fi
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
}


% ========================================
% Bibliography
% ========================================

\RequirePackage{csquotes}
\RequirePackage[
    backend = biber,
    style = numeric-comp,
    sorting = ynt
]{biblatex}

\setcounter{biburllcpenalty}{7000}
\setcounter{biburlucpenalty}{8000}


% ========================================
% Math
% ========================================

\RequirePackage{amsmath}

\RequirePackage{amssymb}
\RequirePackage{dsfont} % mathds for digits

\RequirePackage{mathtools}

\RequirePackage{unicode-math}
\setmathfont{Latin Modern Math}

\RequirePackage{array}
\renewcommand{\arraystretch}{1.5}

\DeclareMathOperator*{\argmax}{arg\,max}
\DeclareMathOperator*{\argmin}{arg\,min}


% ========================================
% Begin and End
% ========================================

\RequirePackage{graphicx}
\RequirePackage{tabularray}

% Caption with correct position
\RequirePackage{caption}
\captionsetup[table]{position = top}
\captionsetup{justification = centering}

% ========================================
% List of figures and tables
% ========================================

% Print list only if file exists and is not empty
\newif\ifunitsthesis@nonempty

% #1 = file extension, #2 = list command, #3 = title used in the table of contents
\newcommand{\unitsthesis@list}[3]{%
    \global\unitsthesis@nonemptyfalse
    \IfFileExists{\jobname.#1}{%
        \begingroup
        \endlinechar=-1
        \openin\@inputcheck=\jobname.#1\relax
        \loop
            \read\@inputcheck to \@tempa
            \edef\@tempb{\detokenize\expandafter{\@tempa}}%
            \@expandtwoargs\in@{\detokenize{contentsline}}{\@tempb}%
            \ifin@ \global\unitsthesis@nonemptytrue \fi
        \unless\ifeof\@inputcheck
        \repeat
        \closein\@inputcheck
        \endgroup
    }{}%
    \ifunitsthesis@nonempty
        % Unnumbered chapter listed in the table of contents, like the bibliography
        \cleardoublepage
        \phantomsection
        \addcontentsline{toc}{chapter}{#3}%
        #2%
    \else
        \if@filesw
            \expandafter\newwrite\csname tf@#1\endcsname
            \immediate\openout\csname tf@#1\endcsname=\jobname.#1\relax
        \fi
    \fi
}


\AtBeginDocument{
    \frontmatter
    \pagestyle{empty}
    \pagenumbering{gobble}

    %
    % Title page
    %
    \newgeometry{
        hmargin = 3cm,
        vmargin = 2cm
    }
    \begin{titlepage}
        \centering
        \fontsize{12}{16}\selectfont

        \includegraphics[
            height = 3cm,
            width = \textwidth,
            keepaspectratio
        ]{./unitsthesis.images/departments/\option@DepartmentCode.pdf}\\[20pt]
        \textbf{\large UNIVERSITÀ DEGLI STUDI DI TRIESTE}
        \vspace{20pt}
        \hrule
        \vspace{10pt}
        \MakeUppercase{\option@Department}\\[10pt]
        {\option@Course}\\[50pt]
        {TESI DI LAUREA TRIENNALE}

        \vfill

        \textbf{ 
            {\LARGE \option@Title}\\[10pt]
            {\large \option@Subtitle}
        }

        \vfill

        \begin{minipage}[t]{0.3\textwidth}
            \centering
            \textbf{Laureando}\\[5pt]
            \option@Student
            \ifx\option@StudentID\@empty
            \else
                \\
                \option@StudentID
            \fi
        \end{minipage}
        \hspace{0.3\textwidth}
        \begin{minipage}[t]{0.3\textwidth}
            \centering
            \textbf{Relatore}\\[5pt]
            \option@Teacher
            \ifx\option@SecondTeacher\@empty
            \else
                \\[10pt]
                \textbf{Correlatore}\\[5pt]
                \option@SecondTeacher
            \fi
        \end{minipage}

        \vfill

        {\large Anno Accademico 2025/2026}
    \end{titlepage}
    \restoregeometry
    \cleardoublepage

    %
    % Table of contents
    %
    \pagenumbering{roman}
    \tableofcontents
    \cleardoublepage

    %
    % Content
    %
    \mainmatter
    \pagestyle{style}
}


\AtEndDocument{
    \printbibliography[heading=bibintoc]

    \unitsthesis@list{lof}{\listoffigures}{\listfigurename}
    \unitsthesis@list{lot}{\listoftables}{\listtablename}
}