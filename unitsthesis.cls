\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{unitsthesis}[2026/11/24 LaTeX class for UniTs theses]


% ========================================
% Options
% ========================================

% Class options are given as key = value pairs
\RequirePackage{kvoptions}

% Comparisons between option values (e.g. the language)
\RequirePackage{ifthen}

\SetupKeyvalOptions{
    family=options,
    prefix=option@
}

% Title page data, font size, language, line spacing and page sides
\DeclareStringOption{AcademicYear}
\DeclareStringOption{Course}
\DeclareStringOption{Department}
\DeclareStringOption{DepartmentCode}
\DeclareStringOption[12pt]{FontSize}
\DeclareStringOption[italian]{Language}
\DeclareStringOption[1.25]{LineSpacing}
\DeclareStringOption{SecondTeacher}
\DeclareStringOption{SecondTeacherLabel}
\DeclareStringOption[oneside]{Side}
\DeclareStringOption{Student}
\DeclareStringOption{StudentID}
\DeclareStringOption{StudentLabel}
\DeclareStringOption{Teacher}
\DeclareStringOption{TeacherLabel}
\DeclareStringOption{Title}
\DeclareStringOption{Subtitle}
\DeclareStringOption{ThesisType}

% Any other option (e.g. draft) goes to the book class
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{book}}

\ProcessKeyvalOptions*

% Warn about missing title page data
\@for\unitsthesis@key:=Title,Student,Teacher,Department,DepartmentCode,Course,AcademicYear\do{%
    \expandafter\ifx\csname option@\unitsthesis@key\endcsname\@empty
        \ClassWarningNoLine{unitsthesis}{Option `\unitsthesis@key' is empty}%
    \fi
}


% ========================================
% Class extension
% ========================================

% Based on the standard book class
\PassOptionsToClass{\option@Side}{book}
\PassOptionsToClass{\option@FontSize}{book}

\LoadClass{book}


% ========================================
% Page settings
% ========================================

% A4 page with wide margins
\RequirePackage{geometry}
\geometry{
    a4paper,
    hmargin = 3cm,
    top = 4cm,
    bottom = 3.5cm,
    headsep = 1.5cm,
    headheight = 15pt
}

% Paragraphs separated by a blank line, without indentation
\RequirePackage[
	skip = \baselineskip,
	indent = 0pt
]{parskip}

% Line spacing from the LineSpacing option
\RequirePackage{setspace}
\setstretch{\option@LineSpacing}

% Latin Modern font (LuaLaTeX / XeLaTeX)
\RequirePackage{fontspec}
\setmainfont{Latin Modern Roman}

\RequirePackage{xcolor}

% Compact lists: parskip would put a full blank line between items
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

% Load the hyphenation patterns at runtime if the LuaLaTeX format lacks them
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



% Title page texts in the language of the document (Italian by default)
\ifthenelse{\equal{\option@Language}{english}}{%
    \def\unitsthesis@thesistype{Bachelor's thesis}%
    \def\unitsthesis@student{Candidate}%
    \def\unitsthesis@teacher{Supervisor}%
    \def\unitsthesis@secondteacher{Co-supervisor}%
    \def\unitsthesis@academicyear{Academic Year}%
}{%
    \def\unitsthesis@thesistype{Tesi di laurea triennale}%
    \def\unitsthesis@student{Laureando}%
    \def\unitsthesis@teacher{Relatore}%
    \def\unitsthesis@secondteacher{Correlatore}%
    \def\unitsthesis@academicyear{Anno Accademico}%
}

% Options given by the user replace the default texts (e.g. StudentLabel = Laureanda)
\ifx\option@ThesisType\@empty\else \let\unitsthesis@thesistype\option@ThesisType \fi
\ifx\option@StudentLabel\@empty\else \let\unitsthesis@student\option@StudentLabel \fi
\ifx\option@TeacherLabel\@empty\else \let\unitsthesis@teacher\option@TeacherLabel \fi
\ifx\option@SecondTeacherLabel\@empty\else \let\unitsthesis@secondteacher\option@SecondTeacherLabel \fi


% ========================================
% Fancy style
% ========================================

\RequirePackage{fancyhdr}

% Main page style: chapter name and page number in the header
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

% First page of each chapter: page number at the top, without rule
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

% Numeric citations, sorted by year, name and title
\RequirePackage{csquotes}
\RequirePackage[
    backend = biber,
    style = numeric-comp,
    sorting = ynt
]{biblatex}

% Allow line breaks inside long URLs
\setcounter{biburllcpenalty}{7000}
\setcounter{biburlucpenalty}{8000}


% ========================================
% Math
% ========================================

\RequirePackage{amsmath}

\RequirePackage{dsfont} % mathds for digits

\RequirePackage{mathtools}

% Math font matching the text font
\RequirePackage{unicode-math}
\setmathfont{Latin Modern Math}

% More vertical space in arrays and tables
\RequirePackage{array}
\renewcommand{\arraystretch}{1.5}

% Operators with limits below, e.g. \argmin_x
\DeclareMathOperator*{\argmax}{arg\,max}
\DeclareMathOperator*{\argmin}{arg\,min}


% ========================================
% Begin and End
% ========================================

\RequirePackage{graphicx}
\RequirePackage{tabularray}

% Table captions above the table, all captions centred
\RequirePackage{caption}
\captionsetup[table]{position = top}
\captionsetup{justification = centering}

% Clickable links, without coloured boxes, and PDF metadata
% hyperref is loaded after the other packages, as its documentation recommends
\RequirePackage{hyperref}
\hypersetup{
    hidelinks,
    pdftitle = {\option@Title},
    pdfsubject = {\option@Subtitle},
    pdfauthor = {\option@Student}
}

% Names used by \autoref, in the language of the document
% Defined after hyperref, otherwise its own names would replace them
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
% List of figures and tables
% ========================================

% Print a list only if its auxiliary file has at least one entry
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
        % Empty list: recreate the file so that new entries are collected
        \if@filesw
            \expandafter\newwrite\csname tf@#1\endcsname
            \immediate\openout\csname tf@#1\endcsname=\jobname.#1\relax
        \fi
    \fi
}


% ========================================
% Epigraph
% ========================================

% \Epigraph[<author>]{<text>}
\newcommand{\unitsthesis@epigraph}{}
\newcommand{\unitsthesis@epigraphauthor}{}
\NewDocumentCommand{\Epigraph}{O{} +m}{%
    \renewcommand{\unitsthesis@epigraph}{#2}%
    \renewcommand{\unitsthesis@epigraphauthor}{#1}%
}
\@onlypreamble\Epigraph

\newcommand{\unitsthesis@printepigraph}{%
    \ifx\unitsthesis@epigraph\@empty\else
        \thispagestyle{empty}%
        \null\vfill%
        \begin{flushright}
            \begin{minipage}{0.6\textwidth}
                \raggedleft\large
                {\itshape \unitsthesis@epigraph\par}
                \ifx\unitsthesis@epigraphauthor\@empty\else
                    \vspace{\baselineskip}
                    --- \unitsthesis@epigraphauthor\par
                \fi
            \end{minipage}
        \end{flushright}
        \vfill\vfill
        \cleardoublepage
    \fi
}


% Front matter: title page and table of contents
% Department name on the title page, in upper case: a | in the Department option starts a new line
% (a \\ cannot be used there, because packages such as geometry also read the class options)
\ExplSyntaxOn
\cs_new_protected:Npn \unitsthesis@department
    {
        \tl_set_eq:NN \l_tmpa_tl \option@Department
        \tl_replace_all:Nnn \l_tmpa_tl { | } { \\ }
        \exp_args:NV \MakeUppercase \l_tmpa_tl
    }
\ExplSyntaxOff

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
        % Whole title page in bold, so it stays readable when printed in gold on card
        \fontsize{12}{16}\selectfont\bfseries

        % Department logo, skipped with a warning if the file is missing
        \IfFileExists{./unitsthesis.images/departments/\option@DepartmentCode.pdf}{%
            \includegraphics[
                height = 3cm,
                width = \textwidth,
                keepaspectratio
            ]{./unitsthesis.images/departments/\option@DepartmentCode.pdf}\\[20pt]
        }{%
            \ClassWarningNoLine{unitsthesis}{Logo for department `\option@DepartmentCode' not found}%
        }
        {\large UNIVERSITÀ DEGLI STUDI DI TRIESTE}
        \vspace{20pt}
        \hrule height 0.6pt
        \vspace{10pt}
        \ifx\option@Department\@empty\else {\small \unitsthesis@department}\\[10pt] \fi
        \ifx\option@Course\@empty\else {\small \option@Course}\\[40pt] \fi
        {\MakeUppercase{\unitsthesis@thesistype}}

        \vfill

        {\LARGE \option@Title}\\[10pt]
        {\large \option@Subtitle}

        \vfill\vfill

        \begin{minipage}[t]{0.45\textwidth}
            \centering
            \MakeUppercase{\unitsthesis@student}\\[5pt]
            {\large \option@Student}
            \ifx\option@StudentID\@empty
            \else
                \\
                \option@StudentID
            \fi
        \end{minipage}
        \hfill
        \begin{minipage}[t]{0.45\textwidth}
            \centering
            \MakeUppercase{\unitsthesis@teacher}\\[5pt]
            {\large \option@Teacher}
            \ifx\option@SecondTeacher\@empty
            \else
                \\[10pt]
                \MakeUppercase{\unitsthesis@secondteacher}\\[5pt]
                {\large \option@SecondTeacher}
            \fi
        \end{minipage}

        \vfill\vfill

        \ifx\option@AcademicYear\@empty\else
            {\large \unitsthesis@academicyear{} \option@AcademicYear}
        \fi
    \end{titlepage}
    \restoregeometry
    \cleardoublepage

    %
    % Epigraph
    %
    \unitsthesis@printepigraph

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


% Back matter: bibliography, list of figures and list of tables
\AtEndDocument{
    \printbibliography[heading=bibintoc]

    \unitsthesis@list{lof}{\listoffigures}{\listfigurename}
    \unitsthesis@list{lot}{\listoftables}{\listtablename}
}