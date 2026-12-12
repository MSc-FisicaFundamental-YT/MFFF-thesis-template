% ============================================================================
% Yachay Tech University — MSc Thesis Class
% ============================================================================
% Adapted for the MSc in Physics (Fundamental Physics), following
% "Anexo 3. Formato de presentación" (posgrado), 2026.
%
% Author: Daniel Villarruel-Yánez <daniel.villarruel@yachaytech.edu.ec>
%
% Compilers: LuaLaTeX (recommended), pdfLaTeX
% ============================================================================

\NeedsTeXFormat{LaTeX2e}[2021-11-15]
\ProvidesClass{thesis}[2026/11/28 v1.0 Yachay Tech MSc thesis class]

% Detect compiler
\RequirePackage{iftex}

\ifPDFTeX
\else
    \ifLuaTeX
    \else
        \ClassError{thesis}
            {Unsupported LaTeX engine}
            {Compile with LuaLaTeX (recommended) or pdfLaTeX.}
    \fi
\fi

\LoadClass[a4paper,11pt,titlepage,twoside,openany,onecolumn]{report}

% Page layout
\RequirePackage[
    inner=1in,
    outer=1in,
    top=1in,
    bottom=1in,
    footskip=24pt
]{geometry}

\RequirePackage{setspace}
\RequirePackage[bottom]{footmisc}

\onehalfspacing
\pagestyle{plain}
\raggedbottom

% Character encoding
\ifPDFTeX
    \RequirePackage[utf8]{inputenc}
    \RequirePackage[T1]{fontenc}
\fi

% Languages
\RequirePackage[spanish,main=british]{babel}

% Typography
\RequirePackage{amsmath, amsthm}

\ifLuaTeX
    \RequirePackage{fontspec}
    \RequirePackage{unicode-math}

    \setmainfont{TeX Gyre Termes}
    \setmathfont{Latin Modern Math}
\else
    \RequirePackage{lmodern}
    \RequirePackage{tgtermes}
    \RequirePackage{amssymb}
\fi

\RequirePackage{microtype}

% Colours, figures and captions
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage[percent]{overpic}
\RequirePackage[outercaption]{sidecap}
\RequirePackage{caption}
\RequirePackage{subcaption}

\captionsetup{
    font = {small,singlespacing},
    labelfont = bf,
    labelsep = period,
    skip = 8pt
}

\captionsetup[figure]{position=bottom}
\captionsetup[table]{position=top}

% Tables
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{longtable}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{nicematrix}

% Multiple columns
\RequirePackage{multicol}

% Lists
\RequirePackage{enumitem}

% Physics and units
\RequirePackage{siunitx}
\RequirePackage[nopretend]{physics-patch}

\AtBeginDocument{\RenewCommandCopy\qty\SI}

\sisetup{per-mode = power, exponent-product = \times}

\DeclareSIUnit\parsec{pc}
\DeclareSIUnit\jansky{Jy}
\DeclareSIUnit\erg{erg}
\DeclareSIUnit\rydberg{Ryd}
\DeclareSIUnit\gauss{G}
\DeclareSIUnit\astroyear{yr}
\DeclareSIUnit\solarmass{M_{\odot}}
\DeclareSIUnit\solarradius{R_{\odot}}
\DeclareSIUnit\solarluminosity{L_{\odot}}

% Scientific graphics
\RequirePackage{tikz}

\usetikzlibrary{
    shapes,
    arrows.meta,
    fit,
    decorations.pathmorphing,
    backgrounds,
    positioning,
    petri
}

% scientific notation
\RequirePackage[version=4]{mhchem}
\RequirePackage{xfrac}

% Bibliography and citations
\RequirePackage[authoryear,sort]{natbib}
\bibpunct{(}{)}{;}{a}{}{,}

\setlength{\bibhang}{1em}
\setlength{\bibsep}{0.5em}

% Table of contents
\RequirePackage[nottoc,notindex]{tocbibind}

% Hyperlinks
\RequirePackage[
    plainpages=false,
    pdfpagelabels,
    pageanchor=false
]{hyperref}

\definecolor{cobalt}{rgb}{0.06,0.2,0.65}

\hypersetup{
    colorlinks = true,
    linkcolor  = black,
    citecolor  = cobalt,
    urlcolor   = cobalt
}

% Cross-referencing
\RequirePackage[capitalise,noabbrev]{cleveref}
\crefname{equation}{Eq.}{Eqs.}
\Crefname{equation}{Eq.}{Eqs.}

% Glossaries and abbreviations
\RequirePackage[lang-warn=false]{datatool-base}

\RequirePackage[
    abbreviations,
    toc,
    nonumberlist,
    nogroupskip
]{glossaries-extra}

\setabbreviationstyle{long-short}

% Astronomy journals abbreviations
\newcommand{\apj}{ApJ}
\newcommand{\apjl}{ApJL}
\newcommand{\apjs}{ApJS}
\newcommand{\aap}{A\&A}
\newcommand{\araa}{ARA\&A}
\newcommand{\mnras}{MNRAS}
\newcommand{\aj}{AJ}
\newcommand{\nat}{Nature}
\newcommand{\bain}{Bull.~Astron.~Inst.~Netherlands}
\newcommand{\icarus}{Icarus}
\newcommand{\rmxaa}{RMXAA}
\newcommand{\pasp}{PASP}
\newcommand{\pasj}{PASJ}
\newcommand{\physrep}{Phys.~Rep.}

% Thesis metadata
\ExplSyntaxOn

\keys_define:nn { thesis }
{
    title          .tl_gset:N = \thesis@title,
    author         .tl_gset:N = \thesis@author,
    id             .tl_gset:N = \thesis@id,
    school         .tl_gset:N = \thesis@school,
    degree         .tl_gset:N = \thesis@degree,
    supervisor     .tl_gset:N = \thesis@supervisor,
    month          .tl_gset:N = \thesis@month,
    year           .tl_gset:N = \thesis@year,
    logo           .tl_gset:N = \thesis@logo,
    logo           .initial:n = {images/logos/yachay_logo.pdf},
    title-language .tl_gset:N = \thesis@titlelanguage,
    title-language .initial:n = {british}
}

\NewDocumentCommand{\thesissetup}{m}
{
    \keys_set:nn { thesis } {#1}
}

\cs_new_protected:Npn \thesis@checkmetadata #1
  {
    \clist_map_inline:nn {#1}
      {
        \exp_args:Nc \tl_if_blank:VT {thesis@##1}
          {
            \ClassError{thesis}
              {Missing~metadata:~##1}
              {Set~the~##1~key~in~\string\thesissetup.}
          }
      }
  }

\cs_new_protected:Npn \thesis@checktitle
  {
    \thesis@checkmetadata
      {title,author,school,degree,supervisor,month,year,logo}
  }

\cs_new_protected:Npn \thesis@checkdeclaration
  {
    \thesis@checkmetadata
      {author,id,month,year}
  }

\ExplSyntaxOff

% PDF metadata
\AtBeginDocument{%
    \hypersetup{
        pdftitle  = {\thesis@title},
        pdfauthor = {\thesis@author}
    }%
}

% Title page

\RenewDocumentCommand{\maketitle}{}{%
    \thesis@checktitle

    \begin{titlepage}
        \begin{otherlanguage}{spanish}

        \centering
        \singlespacing
        \vspace*{1cm}

        \setlength{\parskip}{0pt}
        \includegraphics[width=7cm,height=3cm,keepaspectratio]{\thesis@logo}\par

        \vspace{0.6cm}

        {\LARGE\bfseries
            \textls[25]{UNIVERSIDAD DE INVESTIGACI\'ON DE}\par
            \textls[25]{TECNOLOG\'IA EXPERIMENTAL YACHAY}\par
        }

        \vspace{0.8cm}

        {\Large\bfseries
            \thesis@school\par
        }

        \vfill

        {\huge\bfseries
            T\'itulo:  \foreignlanguage{\thesis@titlelanguage}
                {\thesis@title}\par
        }

        \vfill

        {\LARGE
            Trabajo de titulaci\'on presentado como requisito
            para la obtenci\'on del t\'itulo de \thesis@degree\par
        }

        \vspace{1.6cm}

        {\Large\bfseries Autor:\par}
        \vspace{0.4cm}
        {\Large \thesis@author\par}

        \vspace{1.2cm}

        {\Large\bfseries Tutor:\par}
        \vspace{0.4cm}
        {\Large \thesis@supervisor\par}

        \vspace{1cm}
        \vfill

        {\Large
            Urcuqu\'i, \thesis@month\ de \thesis@year\par
        }

        \vspace{1cm}
        \end{otherlanguage}
    \end{titlepage}
}

% Signature block
\newcommand{\thesis@signature}{%
    \noindent
    \begin{minipage}{\linewidth}
        \centering
        \rule{60mm}{0.1mm}\par
        \thesis@author\par
        CI. \thesis@id\par
    \end{minipage}\par
}

% Declaration page
\newcommand{\thesis@declaration}[3][1.5cm]{%
    \thesis@checkdeclaration
    \clearpage
    \thispagestyle{empty}

    \begin{otherlanguage}{spanish}

        \setlength{\parindent}{0pt}
        \setlength{\parskip}{0pt}

         \vspace*{2cm}

        {\centering\LARGE\bfseries
            #2\par
        }

        \vspace{1.5cm}

        #3\par

        \vspace{#1}

        San Miguel de Urcuquí, \thesis@month\ de \thesis@year\par

        \vspace{3cm}

        \thesis@signature

    \end{otherlanguage}

    \clearpage
}

% Authorship
\NewDocumentCommand{\authorshippage}{}{%
    \thesis@declaration{Autoría}{%
        Yo, \textbf{\thesis@author}, con cédula de identidad \thesis@id,
        declaro que las ideas, juicios, valoraciones, interpretaciones,
        consultas bibliográficas, definiciones y conceptualizaciones
        expuestas en el presente trabajo, así como los procedimientos
        y/o herramientas utilizadas en la investigación, son de absoluta
        responsabilidad de el/la autor/a del trabajo de titulación.
        Así mismo, me acojo a los reglamentos internos de la Universidad
        de Investigación de Tecnología Experimental Yachay.
    }%
}

% Publication authorisation
\NewDocumentCommand{\publicationpage}{}{%
    \thesis@declaration{Autorización de Publicación}{%
        Yo, \textbf{\thesis@author}, con cédula de identidad \thesis@id,
        cedo a la Universidad de Investigación de Tecnología Experimental
        Yachay los derechos de publicación de la presente obra, sin que
        deba existir un reconocimiento económico por este concepto.
        Declaro además que el texto del presente trabajo de titulación
        no podrá ser cedido a ninguna empresa editorial para su publicación
        u otros fines sin contar previamente con la autorización escrita
        de la Universidad.

        \vspace{.5cm}

        Asimismo, autorizo a la Universidad que realice la digitalización
        y publicación de este trabajo de titulación en el repositorio
        virtual, de conformidad a lo dispuesto en el Art. 144 de la Ley
        Orgánica de Educación Superior; así como también al Artículo 114
        del Código Orgánico de la Economía Social de los Conocimientos,
        Creatividad e Innovación.
    }%
}

% Preliminary pages
\newcommand{\thesis@prepage}[3]{%
    \clearpage
    \pagestyle{empty}
    \thispagestyle{empty}

    \begin{otherlanguage}{#1}

        \normalfont\normalsize

        \vspace*{#2}

        {\centering\LARGE\bfseries
            #3\par
        }

        \vspace{1cm}
}

\newcommand{\thesis@endprepage}{%
        \par
        \clearpage
    \end{otherlanguage}
}

% Dedication
\NewDocumentEnvironment{dedication}{O{british}}{%
    \clearpage
    \thispagestyle{empty}

    \begin{otherlanguage}{#1}
    \vbox to \textheight\bgroup
        \vfil
        \hbox to \textwidth\bgroup
            \begin{minipage}{\textwidth}
                \centering
                \normalfont\normalsize
                {\LARGE\bfseries
                    \foreignlanguage{spanish}{Dedicatoria}\par
                }
                \vspace{1cm}
                \itshape
}{%
                \par
            \end{minipage}%
        \egroup

        \vfil
        \kern 4cm
    \egroup

    \clearpage
    \end{otherlanguage}
}

% Acknowledgements
\NewDocumentEnvironment{acknowledgements}{O{british}}{%
    \thesis@prepage{#1}{2cm}
        {\foreignlanguage{spanish}{Agradecimiento}}
}{%
    \thesis@endprepage
}

% Spanish abstract
\NewDocumentEnvironment{resumen}{}{%
    \thesis@prepage{spanish}{2cm}{Resumen}
}{%
    \thesis@endprepage
}

% English abstract
\RenewDocumentEnvironment{abstract}{}{%
    \thesis@prepage{british}{2cm}{Abstract}
}{%
    \thesis@endprepage
}

% Publication disclaimer
\newlist{publications}{enumerate}{1}

\setlist[publications]{
    label={[\arabic*]},
    ref=\arabic*,
    leftmargin=*
}

\crefname{publicationsi}{article}{articles}
\Crefname{publicationsi}{Article}{Articles}
\creflabelformat{publicationsi}{#2[#1]#3}

\NewDocumentEnvironment{disclaimer}{}{%
    \chapter*{Disclaimer}
    \addcontentsline{toc}{chapter}{Disclaimer}

    Parts of the work presented in this thesis have been
    published, submitted for publication, or made available
    as preprints in the following articles:\par
}{%
    \par
    \clearpage
}

% Keywords
\newcommand{\thesis@keywordsname}{Key words}

\addto\captionsbritish{%
    \renewcommand{\thesis@keywordsname}{Key words}%
}

\addto\captionsspanish{%
    \renewcommand{\thesis@keywordsname}{Palabras clave}%
}

\NewDocumentCommand{\keywords}{m}{%
    \par
    \vspace{1cm}
    \noindent
    \textbf{\thesis@keywordsname:} #1\par
}

% Document divisions
\newcommand{\frontmatter}{%
    \clearpage
    \pagenumbering{roman}
    \hypersetup{pageanchor=true}
    \pagestyle{plain}
}

\newcommand{\mainmatter}{%
    \clearpage
    \pagenumbering{arabic}
    \hypersetup{pageanchor=true}
    \pagestyle{plain}
    \glsresetall[abbreviations]
}

\endinput
