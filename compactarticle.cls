\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{compactarticle}[2026/02/27 Compact article class]

% Font size options (default 11pt)
\newcommand{\ca@fontsize}{11pt}
\DeclareOption{10pt}{\renewcommand{\ca@fontsize}{10pt}}
\DeclareOption{11pt}{\renewcommand{\ca@fontsize}{11pt}}
\DeclareOption{12pt}{\renewcommand{\ca@fontsize}{12pt}}

% Adding showdate option for showing the date in the title
\newif\if@showdate
\@showdatefalse
\DeclareOption{showdate}{\@showdatetrue}

% Adding usebib option for including a bibliography at the end
\newif\if@usebib
\@usebibfalse
\DeclareOption{usebib}{\@usebibtrue}

\ProcessOptions\relax

\LoadClass[\ca@fontsize]{article}

% Page Layout and Spacing
\RequirePackage[a4paper,margin=1in,heightrounded]{geometry}

% Proper encoding in input and output
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}

% Make \maketitle more compact
\RequirePackage{titling}

% Make \title optional
\newif\if@hastitle
\@hastitlefalse
\let\ca@origtitle\title
\renewcommand\title[1]{%
  \@hastitletrue
  \ca@origtitle{#1}%
}

% Make \author optional
\newif\if@hasauthor
\@hasauthorfalse
\let\ca@origauthor\author
\renewcommand\author[1]{%
  \@hasauthortrue
  \ca@origauthor{#1}%
}

% Suppress date when showdate is off or \date{} is empty
\newif\if@suppressdate
\if@showdate\@suppressdatefalse\else\@suppressdatetrue\fi
\let\ca@origdate\date
\renewcommand\date[1]{%
  \def\ca@tempdate{#1}%
  \ifx\ca@tempdate\@empty\@suppressdatetrue\fi
  \ca@origdate{#1}%
}

\newcommand{\subtitle}[1]{%
  \posttitle{%
    \par\end{center}
    \begin{center}\normalsize\textit{#1}\end{center}}%
}
\setlength{\droptitle}{-5em}
\posttitle{\par\end{center}}


% No paragraph indentation
\usepackage{parskip}

% Add a minimal bibliography (optional via class option usebib)
\if@usebib
  \usepackage[style=numeric-comp,uniquename=init, maxcitenames=1, minbibnames=5, maxbibnames=5, giveninits=true,doi=true]{biblatex}
  \nocite{*}
  \let\oldciteauthor\citeauthor
  \renewcommand{\citeauthor}[1]{\oldciteauthor{#1}\xspace\cite{#1}}
  \AtEndDocument{\printbibliography}
  \addbibresource{literature.bib}
\fi

% Set up PDF metadata
\RequirePackage[pdfusetitle,hidelinks]{hyperref}

% Fonts and Typography
\RequirePackage[lighttt]{lmodern}
\RequirePackage[nott,light]{kpfonts}
\renewcommand{\ttdefault}{lmtt}

% Better text flow and spacing
\RequirePackage[final]{microtype}

% Use proper quotation marks where possible
\PassOptionsToPackage{shorthands=off}{babel}
\RequirePackage[autostyle=true]{csquotes}
\MakeOuterQuote{"} % Standard double quotes

% Make headers more compact
\RequirePackage[compact,small]{titlesec}
\titlespacing*{\section}{0pt}{*1.5}{*0.75}
\titlespacing*{\subsection}{0pt}{*1}{*0.5}

% Make lists and enumerations more compact
\RequirePackage{enumitem}
\setlist{nosep, topsep=-0.5em}
\setlist[itemize]{label=--}

% Intelligent spacing
\RequirePackage{xspace}

% Enable colors
\RequirePackage{xcolor}

% Add a very simple command for TODO
\newcommand{\todo}[1]{\textbf{\textcolor{orange}{TODO:~#1}}\xspace}

% Provide a nice euro symbol
\RequirePackage{eurosym}
\DeclareUnicodeCharacter{20AC}{\euro}

% The document starts with a title
% Uses begindocument/end so babel (loaded after class) can redefine \today first
\AddToHook{begindocument/end}{%
    \if@hastitle\else%
      \ca@origtitle{}\pretitle{}\posttitle{}%
    \fi%
    \if@hasauthor\else%
      \author{}\preauthor{}\postauthor{}%
    \fi%
    \if@suppressdate%
      \predate{}\ca@origdate{}\postdate{\vspace{0.5em}}%
    \fi%
    \maketitle%
    \vspace*{-\parskip}%
}
