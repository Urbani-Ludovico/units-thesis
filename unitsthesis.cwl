# unitsthesis class
# LaTeX class for UniTs theses (based on book)

#include:class-book

# Class options
#keyvals:\documentclass/unitsthesis
Course=%<text%>
Department=%<text%>
DepartmentCode=%<code%>
FontSize=%<size%>
Language=%<language%>
LineSpacing=%<factor%>
SecondTeacher=%<name%>
Side=#oneside,twoside
Student=%<name%>
StudentID=%<id%>
Teacher=%<name%>
Title=%<text%>
Subtitle=%<text%>
#endkeyvals

# Options
#include:kvoptions

# Page settings
#include:geometry
#include:parskip
#include:setspace
#include:fontspec
#include:xcolor
#include:hyperref
#include:enumitem

# Babel and \autoref names
#include:babel
#include:ifthen

# Fancy style
#include:fancyhdr

# Bibliography
#include:csquotes
#include:biblatex

# Math
#include:amsmath
#include:amssymb
#include:dsfont
#include:mathtools
#include:unicode-math
#include:array

\argmax#m
\argmin#m

# Figures and tables
#include:graphicx
#include:tabularray
#include:caption
