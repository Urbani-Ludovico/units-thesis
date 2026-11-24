# unitsthesis class
# LaTeX class for theses at the University of Trieste (based on book)
# Options not listed below are passed to the book class

#include:class-book

# Class options
#keyvals:\documentclass/unitsthesis
AcademicYear=%<year%>
Course=%<text%>
Department=%<text%>
DepartmentCode=%<code%>
FontSize=%<size%>
Language=#italian,english
LineSpacing=%<factor%>
SecondTeacher=%<name%>
SecondTeacherLabel=%<text%>
Side=#oneside,twoside
Student=%<name%>
StudentID=%<id%>
StudentLabel=%<text%>
Teacher=%<name%>
TeacherLabel=%<text%>
Title=%<text%>
Subtitle=%<text%>
ThesisType=%<text%>
#endkeyvals

# Options
#include:kvoptions

# Page settings
#include:geometry
#include:parskip
#include:setspace
#include:fontspec
#include:xcolor
#include:enumitem

# Babel and \autoref names
#include:babel
#include:ifthen

# Fancy style
#include:fancyhdr

# Page styles defined by the class
#keyvals:\pagestyle,\thispagestyle
style
#endkeyvals

# Bibliography
#include:csquotes
#include:biblatex

# Math
#include:amsmath
#include:dsfont
#include:mathtools
#include:unicode-math
#include:array

\argmax#m
\argmin#m

# Epigraph (preamble only)
\Epigraph{text}#p
\Epigraph[author]{text}#p

# Figures and tables
#include:graphicx
#include:tabularray
#include:caption
#include:hyperref
