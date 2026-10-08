[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-053

`section-big-small`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1848)

다섯 위상에 해당하는 사상 조건을 정확히 대응시키고, 사이트의 크기·부분 우주·닫힘 성질·세분 조건을 논리적인 문장으로 복원한다. 잘못 분리된 제목과 종교적인 추기경이라는 오역도 고친다.

### 공식 원문

```tex
\section{Big and small sites of schemes}
\label{section-big-small}

\noindent
Let $S$ be a scheme.
Let $\tau$ be one of the topologies we will be discussing.
Thus $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
Of course if you are only interested in the \'etale topology, then
you can simply assume $\tau = \etale$ throughout. Moreover, we will
discuss \'etale morphisms, \'etale coverings, and \'etale sites
in more detail starting in Section \ref{section-etale-site}.
In order to proceed with the discussion of cohomology of
quasi-coherent sheaves it is convenient to introduce the
big $\tau$-site and in case $\tau \in \{\etale, Zariski\}$, the
small $\tau$-site of $S$. In order to do this we first introduce
the notion of a $\tau$-covering.

\begin{definition}
\label{definition-tau-covering}
(See
Topologies, Definitions
\ref{topologies-definition-fppf-covering},
\ref{topologies-definition-syntomic-covering},
\ref{topologies-definition-smooth-covering},
\ref{topologies-definition-etale-covering}, and
\ref{topologies-definition-zariski-covering}.)
Let $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
A family of morphisms of schemes $\{f_i : T_i \to T\}_{i \in I}$ with fixed
target is called a {\it $\tau$-covering} if and only if
each $f_i$ is flat of finite presentation, syntomic, smooth, \'etale,
resp.\ an open immersion, and we have $\bigcup f_i(T_i) = T$.
\end{definition}

\noindent
The class of all $\tau$-coverings satisfies the axioms
(1), (2) and (3) of
Definition \ref{definition-site} (our definition of a site), see
Topologies, Lemmas
\ref{topologies-lemma-fppf},
\ref{topologies-lemma-syntomic},
\ref{topologies-lemma-smooth},
\ref{topologies-lemma-etale}, and
\ref{topologies-lemma-zariski}.

\medskip\noindent
Let us introduce the sites we will be working with.
Contrary to what happens in
\cite{SGA4}, we do not want to choose a universe. Instead we pick a ``partial
universe'' (which is a suitably large set as in
Sets, Section \ref{sets-section-sets-hierarchy}), and consider all schemes
contained in this set. Of course we make sure that our favorite base scheme
$S$ is contained in the partial universe. Having picked the underlying category
we pick a suitably large set of $\tau$-coverings which turns this into a site.
The details are in the chapter on topologies on schemes; there is a lot of
freedom in the choices made, but in the end the actual choices made will not
affect the \'etale (or other) cohomology of $S$ (just as in \cite{SGA4} the
actual choice of universe doesn't matter at the end). Moreover, the way the
material is written the reader who is happy using strongly inaccessible
cardinals (i.e., universes) can do so as a substitute.

\begin{definition}
\label{definition-tau-site}
Let $S$ be a scheme.
Let $\tau \in \{fppf, syntomic, smooth, \etale, \linebreak[0] Zariski\}$.
\begin{enumerate}
\item A {\it big $\tau$-site of $S$} is any of the sites
$(\Sch/S)_\tau$ constructed as explained above and in more detail in
Topologies, Definitions
\ref{topologies-definition-big-small-fppf},
\ref{topologies-definition-big-small-syntomic},
\ref{topologies-definition-big-small-smooth},
\ref{topologies-definition-big-small-etale}, and
\ref{topologies-definition-big-small-Zariski}.
\item If $\tau \in \{\etale, Zariski\}$, then the
{\it small $\tau$-site of $S$}
is the full subcategory $S_\tau$ of $(\Sch/S)_\tau$ whose objects
are schemes $T$ over $S$ whose structure morphism $T \to S$ is \'etale,
resp.\ an open immersion. A covering in $S_\tau$ is a covering
$\{U_i \to U\}$ in $(\Sch/S)_\tau$
such that $U$ is an object of $S_\tau$.
\end{enumerate}
\end{definition}

\noindent
The underlying category of the site $(\Sch/S)_\tau$ has reasonable
``closure'' properties, i.e., given a scheme $T$ in it any locally closed
subscheme of $T$ is isomorphic to an object of $(\Sch/S)_\tau$.
Other such closure properties are: closed under fibre products of schemes,
taking countable disjoint unions,
taking finite type schemes over a given scheme, given an affine scheme
$\Spec(R)$ one can complete, localize, or take the quotient of $R$
by an ideal while staying inside the category, etc.
On the other hand, for example arbitrary disjoint unions
of schemes in $(\Sch/S)_\tau$ will take you outside of it.
Also note that, given an object $T$ of $(\Sch/S)_\tau$ there will exist
$\tau$-coverings $\{T_i \to T\}_{i \in I}$ (as in
Definition \ref{definition-tau-covering})
which are not coverings in $(\Sch/S)_\tau$ for example
because the schemes $T_i$ are not objects of the category
$(\Sch/S)_\tau$. But our choice of the sites $(\Sch/S)_\tau$
is such that there always does exist
a covering $\{U_j \to T\}_{j \in J}$ of $(\Sch/S)_\tau$ which refines
the covering $\{T_i \to T\}_{i \in I}$, see
Topologies, Lemmas
\ref{topologies-lemma-fppf-induced},
\ref{topologies-lemma-syntomic-induced},
\ref{topologies-lemma-smooth-induced},
\ref{topologies-lemma-etale-induced}, and
\ref{topologies-lemma-zariski-induced}.
We will mostly ignore these issues in this chapter.

\medskip\noindent
If $\mathcal{F}$ is a sheaf on $(\Sch/S)_\tau$ or $S_\tau$, then
we denote
$$
H^p_\tau(U, \mathcal{F}), \text{ in particular }
H^p_\tau(S, \mathcal{F})
$$
the cohomology groups of $\mathcal{F}$ over the object $U$ of the site, see
Section \ref{section-cohomology}. Thus we have
$H^p_{fppf}(S, \mathcal{F})$,
$H^p_{syntomic}(S, \mathcal{F})$,
$H^p_{smooth}(S, \mathcal{F})$,
$H^p_\etale(S, \mathcal{F})$, and
$H^p_{Zar}(S, \mathcal{F})$. The last two are potentially ambiguous since
they might refer to either the big or small \'etale or Zariski site. However,
this ambiguity is harmless by the following lemma.

\begin{lemma}
\label{lemma-compare-cohomology-big-small}
Let $\tau \in \{\etale, Zariski\}$.
If $\mathcal{F}$ is an abelian sheaf defined on
$(\Sch/S)_\tau$, then
the cohomology groups of $\mathcal{F}$ over $S$ agree with the cohomology
groups of $\mathcal{F}|_{S_\tau}$ over $S$.
\end{lemma}

\begin{proof}
By
Topologies, Lemmas \ref{topologies-lemma-at-the-bottom} and
\ref{topologies-lemma-at-the-bottom-etale}
the functors $S_\tau \to (\Sch/S)_\tau$
satisfy the hypotheses of
Sites, Lemma \ref{sites-lemma-bigger-site}.
Hence our lemma follows from
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-cohomology-bigger-site}.
\end{proof}

\noindent
The category of sheaves on the big or small \'etale site of $S$ depends only
on the full subcategory of $(\Sch/S)_\etale$ or $S_\etale$ consisting of
affines and one only needs to consider the standard \'etale coverings between
them (as defined below). This gives rise to sites
$(\textit{Aff}/S)_\etale$ and $S_{affine, \etale}$, see
Topologies, Definition \ref{topologies-definition-big-small-etale}.
The comparison results are proven in Topologies,
Lemmas \ref{topologies-lemma-affine-big-site-etale} and
\ref{topologies-lemma-alternative}. Here is our definition of
standard coverings in some of the topologies we will consider in this chapter.

\begin{definition}
\label{definition-standard-tau}
(See
Topologies, Definitions
\ref{topologies-definition-standard-fppf},
\ref{topologies-definition-standard-syntomic},
\ref{topologies-definition-standard-smooth},
\ref{topologies-definition-standard-etale}, and
\ref{topologies-definition-standard-Zariski}.)
Let $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
Let $T$ be an affine scheme.
A {\it standard $\tau$-covering} of $T$ is a family
$\{f_j : U_j \to T\}_{j = 1, \ldots, m}$ with each $U_j$ is affine,
and each $f_j$ flat and of finite presentation,
standard syntomic, standard smooth, \'etale, resp.\ the immersion of a
standard principal open in $T$ and $T = \bigcup f_j(U_j)$.
\end{definition}

\begin{lemma}
\label{lemma-tau-affine}
Let $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
Any $\tau$-covering of an affine scheme can be refined by a
standard $\tau$-covering.
\end{lemma}

\begin{proof}
See
Topologies, Lemmas
\ref{topologies-lemma-fppf-affine},
\ref{topologies-lemma-syntomic-affine},
\ref{topologies-lemma-smooth-affine},
\ref{topologies-lemma-etale-affine}, and
\ref{topologies-lemma-zariski-affine}.
\end{proof}

\noindent
For completeness we state and prove the invariance under choice of partial
universe of the cohomology groups we are considering. We will prove invariance
of the small \'etale topos in
Lemma \ref{lemma-etale-topos-independent-partial-universe} below.
For notation and terminology used in this lemma we refer to
Topologies, Section \ref{topologies-section-change-alpha}.

\begin{lemma}
\label{lemma-cohomology-enlarge-partial-universe}
Let $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
Let $S$ be a scheme.
Let $(\Sch/S)_\tau$ and $(\Sch'/S)_\tau$ be two
big $\tau$-sites of $S$, and assume that the first is contained in the second.
In this case
\begin{enumerate}
\item for any abelian sheaf $\mathcal{F}'$ defined on $(\Sch'/S)_\tau$ and
any object $U$ of $(\Sch/S)_\tau$ we have
$$
H^p_\tau(U, \mathcal{F}'|_{(\Sch/S)_\tau}) =
H^p_\tau(U, \mathcal{F}')
$$
In words: the cohomology of $\mathcal{F}'$ over $U$ computed in the bigger site
agrees with the cohomology of $\mathcal{F}'$ restricted to the smaller site
over $U$.
\item for any abelian sheaf $\mathcal{F}$ on $(\Sch/S)_\tau$ there is an
abelian sheaf $\mathcal{F}'$ on $(\Sch/S)_\tau'$ whose restriction to
$(\Sch/S)_\tau$ is isomorphic to $\mathcal{F}$.
\end{enumerate}
\end{lemma}

\begin{proof}
By Topologies, Lemma \ref{topologies-lemma-change-alpha} the inclusion functor
$(\Sch/S)_\tau \to (\Sch'/S)_\tau$ satisfies the assumptions of
Sites, Lemma \ref{sites-lemma-bigger-site}. This implies (2) and (1)
follows from
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-cohomology-bigger-site}.
\end{proof}





```

### 이전 번역

```tex
\section{스킴} \label{etale-cohomology-section-big-small}의 크고 작은 사이트

\noindent $S$를 스킴으로 둡니다. $\tau$를 우리가 논의할 위상 중 하나로 가정하겠습니다. 따라서 $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$. 물론 에탈 위상에만 관심이 있다면 전체적으로 $\tau = \etale$를 간단히 가정할 수 있다. 또한, 에탈 사상, 에탈 피복, 에탈 사이트에 대해서는 절 \ref{etale-cohomology-section-etale-site}부터 좀 더 자세히 다루겠습니다. 준연접층의 코호몰로지에 대한 논의를 진행하기 위해서는 큰 $\tau$-사이트를 도입하는 것이 편리하고, $\tau \in \{\etale, Zariski\}$의 경우에는 작은 $\tau$-사이트를 도입하는 것이 편리한다. $S$. 이를 위해 먼저 $\tau$-피복 개념을 도입한다.

\begin{definition} \label{etale-cohomology-definition-tau-covering} (위상, 정의 \ref{topologies-definition-fppf-covering}, \ref{topologies-definition-syntomic-covering}, \ref{topologies-definition-smooth-covering}, \ref{topologies-definition-etale-covering} 및 \ref{topologies-definition-zariski-covering}를 참조하라.) \hfil\break $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$로 둡니다. 고정 대상이 있는 스킴 $\{f_i : T_i \to T\}_{i \in I}$의 사상 계열을 {\it $\tau$-피복}라고 한다. 필요충분조건은 각 $f_i$는 유한 표현, 구문론적, 부드러움, 에탈, 각각.\ 및 열린 몰입의 플랫이며 $\bigcup f_i(T_i) = T$가 있다. \end{definition}

\noindent 모든 $\tau$-피복의 클래스는 정의의 공리 (1), (2) 및 (3)를 충족한다. \ref{etale-cohomology-definition-site} (정의의 사이트), 위상, 기본정리 \ref{topologies-lemma-fppf}, \ref{topologies-lemma-syntomic}, \ref{topologies-lemma-smooth}, \ref{topologies-lemma-etale} 및 \ref{topologies-lemma-zariski}를 참조하라.

\medskip\noindent 우리가 작업하게 될 사이트를 소개하겠습니다. \cite{SGA4}에서 일어나는 일과는 반대로, 우리는 우주를 선택하고 싶지 않습니다. 대신에 우리는 ``부분 우주''(집합, 절 \ref{sets-section-sets-hierarchy}에서와 같이 적당히 큰 집합)를 선택하고 이 집합에 포함된 모든 스킴을 고려한다. 물론 우리는 우리가 가장 좋아하는 기지 스킴 $S$가 부분 우주에 포함되어 있는지 확인한다. 기본 범주를 선택한 후 $\tau$-피복 중 적절하게 큰 집합을 선택하여 이를 사이트로 바꿉니다. 자세한 내용은 스킴의 위상에 관한 장에 나와 있다. 선택에는 많은 자유가 있지만 결국 실제 선택은 $S$의 에탈(또는 기타) 코호몰로지에 영향을 미치지 않습니다(\cite{SGA4}에서 우주의 실제 선택은 결국 중요하지 않습니다). 더욱이, 접근하기 어려운 추기경(즉, 우주)을 사용하는 것을 좋아하는 독자는 자료가 작성되는 방식을 대신하여 그렇게 할 수 있다.

\begin{definition}
\label{etale-cohomology-definition-tau-site}
$S$를 스킴으로 설정한다.
$\tau \in \{fppf, syntomic, smooth, \etale, \linebreak[0] Zariski\}$로 놔두세요.
\begin{enumerate}
\item {\it 큰 $\tau$-사이트 의 $S$}는 사이트 중 하나이다.
$(\Sch/S)_\tau$ 위에서 설명한 대로 구성되었으며 자세한 내용은
위상, 정의
\ref{topologies-definition-big-small-fppf},
\ref{topologies-definition-big-small-syntomic},
\ref{topologies-definition-big-small-smooth},
\ref{topologies-definition-big-small-etale} 그리고
\ref{topologies-definition-big-small-Zariski}.
\item $\tau \in \{\etale, Zariski\}$인 경우
{\it 작은 $\tau$-사이트 $S$}
전체 하위 카테고리입니다$S_\tau$~의$(\Sch/S)_\tau$누구의 물건인가
~이다스킴 $T$~ 위에$S$누구의 구조사상 $T \to S$에탈이다,
각각.\ 열린 몰입. $S_\tau$의 피복은 피복이다.
$\{U_i \to U\}$ 의 $(\Sch/S)_\tau$
$U$은 $S_\tau$의 객체이다.
\end{enumerate}
\end{definition}

\noindent
사이트 $(\Sch/S)_\tau$의 기본 범주에는 합리적인
``클로저'' 성질, 즉 스킴 $T$가 주어지면 로컬로 닫힙니다.
$T$의 하위 구성표는 $(\Sch/S)_\tau$의 객체와 동형이다.
다른 폐쇄 성질은 다음과 같습니다: 스킴의 올곱 아래에서 폐쇄되었다.
셀 수 있는 분리된 결합을 취하고,
아핀 스킴이 주어지면 주어진 스킴에 대해 유한 유형 스킴을 취한다.
$\Spec(R)$ $R$의 몫을 완성하거나 현지화하거나 취할 수 있다.
범주 안에 머물면서 아이디얼에 의해
반면에, 예 임의의 분리된 결합의 경우
$(\Sch/S)_\tau$의 스킴이 당신을 그것 밖으로 데려갈 것이다.
또한 객체가 주어지면$T$~의$(\Sch/S)_\tau$존재할 것이다
$\tau$-피복 $\{T_i \to T\}_{i \in I}$ (다음과 같음)
정의 \ref{etale-cohomology-definition-tau-covering})
예에 대해 $(\Sch/S)_\tau$에서 피복이 아닌 것
스킴 $T_i$는 범주의 객체가 아니기 때문이다.
$(\Sch/S)_\tau$. 하지만 우리가 선택한 것은 사이트 $(\Sch/S)_\tau$
항상 존재하는 그런 존재야
 피복 $\{U_j \to T\}_{j \in J}$ 의 $(\Sch/S)_\tau$
피복 $\{T_i \to T\}_{i \in I}$, 참조
위상, 기본정리
\ref{topologies-lemma-fppf-induced},
\ref{topologies-lemma-syntomic-induced},
\ref{topologies-lemma-smooth-induced},
\ref{topologies-lemma-etale-induced} 그리고
\ref{topologies-lemma-zariski-induced}.
이 장에서는 이러한 문제를 대부분 무시할 것이다.

\medskip\noindent $\mathcal{F}$가 $(\Sch/S)_\tau$ 또는 $S_\tau$의 층인 경우, $$ 
H^p_\tau(U, \mathcal{F}), \text{ 특히 }
H^p_\tau(S, \mathcal{F})
$$ 코호몰로지 군을 나타냅니다. $\mathcal{F}$ 사이트의 객체 $U$에 대한 자세한 내용은 절 \ref{etale-cohomology-section-cohomology}를 참조하라. 따라서 $H^p_{fppf}(S, \mathcal{F})$, $H^p_{syntomic}(S, \mathcal{F})$, $H^p_{smooth}(S, \mathcal{F})$, $H^p_\etale(S, \mathcal{F})$ 및 $H^p_{Zar}(S, \mathcal{F})$가 있다. 마지막 두 개는 크거나 작은 에탈 또는 Zariski 사이트를 참조할 수 있으므로 잠재적으로 모호한다. 그러나 이러한 모호함은 다음 보조정리에 의해 무해한다.

\begin{lemma}
\label{etale-cohomology-lemma-compare-cohomology-big-small}
$\tau \in \{\etale, Zariski\}$로 놔두세요.
$\mathcal{F}$가 다음에 정의된 아벨 층인 경우
$(\Sch/S)_\tau$, 그런 다음
그만큼코호몰로지그룹$\mathcal{F}$~ 위에$S$에 동의하다코호몰로지
그룹$\mathcal{F}|_{S_\tau}$~ 위에$S$.
\end{lemma}

\begin{proof} 위상에 따라 정리 \ref{topologies-lemma-at-the-bottom} 및 \ref{topologies-lemma-at-the-bottom-etale}는 함자 $S_\tau \to (\Sch/S)_\tau$는 사이트, 보조정리 \ref{sites-lemma-bigger-site}의 가설을 만족한다. 따라서 보조정리는 사이트, 보조정리 \ref{sites-cohomology-lemma-cohomology-bigger-site}의 코호몰로지를 따릅니다. \end{proof}

\noindent 크고 작은 에탈에 대한 층의 범주는 $S$의 사이트 아핀으로 구성된 $(\Sch/S)_\etale$ 또는 $S_\etale$의 전체 하위 범주에만 의존하며 하나만 고려하면 된다. 그들 사이의 표준 에탈 피복 (아래에 정의됨). 이로 인해 사이트 $(\textit{Aff}/S)_\etale$ 및 $S_{affine, \etale}$가 발생한다. 위상, 정의 \ref{topologies-definition-big-small-etale}를 참조하라. 비교 결과는 위상, 보조정리 \ref{topologies-lemma-affine-big-site-etale} 및 \ref{topologies-lemma-alternative}에서 입증되었다. 다음은 이 장에서 고려할 일부 위상의 표준 피복의 정의이다.

\begin{definition}
\label{etale-cohomology-definition-standard-tau}
(보다
위상, 정의
\ref{topologies-definition-standard-fppf},
\ref{topologies-definition-standard-syntomic},
\ref{topologies-definition-standard-smooth},
\ref{topologies-definition-standard-etale} 그리고
\ref{topologies-definition-standard-Zariski}.)
\hfil\break $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$로 놔두세요.
$T$를 아핀 스킴으로 설정한다.
{\it 표준 $\tau$-피복}은 $T$를 향하는 다음 사상족이다.
$\{f_j : U_j \to T\}_{j = 1, \ldots, m}$ 각각의 $U_j$은 유사하며,
그리고 각 $f_j$는 평평하고 유한하게 표현된다.
표준 신토믹, 표준 부드러움, 에탈, 각각.\ 하나의 몰입
표준 주체는 $T$ 및 $T = \bigcup f_j(U_j)$에서 열립니다.
\end{definition}

\begin{lemma} \label{etale-cohomology-lemma-tau-affine} $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$로 둡니다. 아핀 스킴의 모든 $\tau$-피복은 표준 $\tau$-피복에 의해 구체화될 수 있다. \end{lemma}

\begin{proof} 위상, 기본정리 \ref{topologies-lemma-fppf-affine}, \ref{topologies-lemma-syntomic-affine}, \ref{topologies-lemma-smooth-affine}, \ref{topologies-lemma-etale-affine} 및 \ref{topologies-lemma-zariski-affine}를 참조하라. \end{proof}

\noindent 완전성을 위해 우리는 우리가 고려하고 있는 코호몰로지 군의 부분 우주 선택에 따른 불변성을 진술하고 증명한다. 아래의 보조정리 \ref{etale-cohomology-lemma-etale-topos-independent-partial-universe}에서 작은 에탈 토포스의 불변성을 증명하겠습니다. 이 보조정리에 사용된 표기법과 용어는 위상, 절 \ref{topologies-section-change-alpha}를 참조한다.

\begin{lemma}
\label{etale-cohomology-lemma-cohomology-enlarge-partial-universe}
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$로 놔두세요.
$S$를 스킴으로 설정한다.
$(\Sch/S)_\tau$와 $(\Sch'/S)_\tau$를 2개로 설정한다.
큰$\tau$-사이트~의$S$, 첫 번째가 두 번째에 포함되어 있다고 가정한다.
이 경우
\begin{enumerate}
\item 임의의 아벨 층 $\mathcal{F}'$ 중 $(\Sch'/S)_\tau$ 위에 정의된 것과
어떤 물건이라도$U$~의$(\Sch/S)_\tau$우리는
$$
H^p_\tau(U, \mathcal{F}'|_{(\Sch/S)_\tau}) =
H^p_\tau(U, \mathcal{F}')
$$
즉,코호몰로지~의$\mathcal{F}'$~ 위에$U$더 큰 것으로 계산사이트
더 작은 사이트로 제한된 $\mathcal{F}'$의 코호몰로지에 동의한다.
$U$ 이상.
\item 임의의 아벨 층 $\mathcal{F}$ 중 $(\Sch/S)_\tau$ 위의 것에 대하여
아벨 층 $\mathcal{F}'$ $(\Sch/S)_\tau'$에 대한 제한이 있다.
$(\Sch/S)_\tau$는 $\mathcal{F}$와 동형이다.
\end{enumerate}
\end{lemma}

\begin{proof} 위상에 따르면 보조정리 \ref{topologies-lemma-change-alpha} 포함 함자 $(\Sch/S)_\tau \to (\Sch'/S)_\tau$는 사이트, 보조정리 \ref{sites-lemma-bigger-site}의 가정을 충족한다. 이는 (2) 및 (1)가 사이트, 보조정리 \ref{sites-cohomology-lemma-cohomology-bigger-site}의 코호몰로지에서 따른다는 것을 의미한다. \end{proof}





```

### 수정 번역

```tex
\section{스킴의 큰 사이트와 작은 사이트}
\label{etale-cohomology-section-big-small}

\noindent
$S$를 스킴이라 하자. $\tau$를 앞으로 논의할 위상 중 하나라 하자.
즉, $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$이다.
물론 에탈 위상에만 관심이 있다면 계속 $\tau = \etale$라고 가정해도 된다.
또한 절 \ref{etale-cohomology-section-etale-site}부터는 에탈 사상, 에탈 피복, 에탈 사이트를 더 자세히 다룬다.
준연접층의 코호몰로지를 계속 논의하기 위해서는 $S$의 큰 $\tau$-사이트를,
그리고 $\tau \in \{\etale, Zariski\}$인 경우에는 작은 $\tau$-사이트를 도입하는 것이 편리하다.
이를 위해 먼저 $\tau$-피복의 개념을 도입한다.

\begin{definition}
\label{etale-cohomology-definition-tau-covering}
(위상 장의 정의 \ref{topologies-definition-fppf-covering},
\ref{topologies-definition-syntomic-covering}, \ref{topologies-definition-smooth-covering},
\ref{topologies-definition-etale-covering}, \ref{topologies-definition-zariski-covering}를 보라.)
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$라 하자.
공역이 같은 스킴 사상들의 모임 $\{f_i : T_i \to T\}_{i \in I}$가
{\it $\tau$-피복}일 필요충분조건은, 각 $f_i$가 위상의 순서에 따라 각각
유한표현의 평탄 사상, 신토믹 사상, 매끄러운 사상, 에탈 사상, 열린 몰입이고
$\bigcup f_i(T_i) = T$인 것이다.
\end{definition}

\noindent
모든 $\tau$-피복의 클래스는 사이트의 정의인 정의 \ref{etale-cohomology-definition-site}의
공리 (1), (2), (3)을 만족한다. 위상 장의 보조정리
\ref{topologies-lemma-fppf}, \ref{topologies-lemma-syntomic},
\ref{topologies-lemma-smooth}, \ref{topologies-lemma-etale}, \ref{topologies-lemma-zariski}를 보라.

\medskip\noindent
이제 사용할 사이트들을 도입하자.
\cite{SGA4}와 달리 여기서는 우주를 선택하지 않는다.
대신 ``부분 우주'', 즉 집합 장의 절 \ref{sets-section-sets-hierarchy}에서와 같이 충분히 큰 집합을 고르고,
그 집합 안에 포함된 모든 스킴을 생각한다.
물론 우리가 관심을 갖는 기저 스킴 $S$도 이 부분 우주에 들어가도록 한다.
기저 범주를 고른 다음에는, 이를 사이트로 만드는 충분히 큰 $\tau$-피복들의 집합을 고른다.
자세한 내용은 스킴의 위상에 관한 장에 있다.
이러한 선택에는 상당한 자유가 있지만, 결국 구체적인 선택은 $S$의 에탈 코호몰로지나 다른 코호몰로지에 영향을 주지 않는다.
이는 \cite{SGA4}에서도 결국 우주의 구체적인 선택이 중요하지 않은 것과 같다.
또한 이 책의 서술 방식은 강하게 도달 불가능한 기수, 즉 우주를 사용하고자 하는 독자가
그것을 대신 사용해도 되도록 되어 있다.

\begin{definition}
\label{etale-cohomology-definition-tau-site}
$S$를 스킴이라 하고 $\tau \in \{fppf, syntomic, smooth, \etale, \linebreak[0] Zariski\}$라 하자.
\begin{enumerate}
\item {\it $S$의 큰 $\tau$-사이트}란 위에서 설명한 방식으로 구성한 사이트
$(\Sch/S)_\tau$ 중 하나이다. 더 자세한 구성은 위상 장의 정의
\ref{topologies-definition-big-small-fppf}, \ref{topologies-definition-big-small-syntomic},
\ref{topologies-definition-big-small-smooth}, \ref{topologies-definition-big-small-etale},
\ref{topologies-definition-big-small-Zariski}에 있다.
\item $\tau \in \{\etale, Zariski\}$이면, {\it $S$의 작은 $\tau$-사이트}란
$(\Sch/S)_\tau$의 충만 부분범주 $S_\tau$로서, 그 대상이 $S$ 위의 스킴 $T$ 중
구조사상 $T \to S$가 각각 에탈 사상 또는 열린 몰입인 것들로 이루어진 사이트이다.
$S_\tau$의 피복은 $(\Sch/S)_\tau$의 피복 $\{U_i \to U\}$ 중
$U$가 $S_\tau$의 대상인 것이다.
\end{enumerate}
\end{definition}

\noindent
사이트 $(\Sch/S)_\tau$의 기저 범주는 적절한 ``닫힘'' 성질을 갖는다.
즉, 그 안의 스킴 $T$가 주어지면 $T$의 모든 국소 닫힌 부분스킴은
$(\Sch/S)_\tau$의 어떤 대상과 동형이다.
그 밖에도 스킴의 올곱, 가산 서로소 합, 주어진 스킴 위의 유한형 스킴을 취하는 연산에 대해 닫혀 있다.
아핀 스킴 $\Spec(R)$가 주어졌을 때 $R$의 완비화, 국소화 또는 아이디얼에 의한 몫을 취해도
여전히 이 범주 안에 머무르는 등의 성질이 있다.
반면, 예를 들어 $(\Sch/S)_\tau$ 안의 스킴들의 임의의 서로소 합을 취하면 이 범주를 벗어날 수 있다.
또한 $(\Sch/S)_\tau$의 대상 $T$가 주어지면,
정의 \ref{etale-cohomology-definition-tau-covering}에서와 같은 $\tau$-피복 $\{T_i \to T\}_{i \in I}$ 중에는
$(\Sch/S)_\tau$의 피복이 아닌 것도 있다는 점을 유의하자.
예를 들어 스킴 $T_i$들이 범주 $(\Sch/S)_\tau$의 대상이 아닐 수 있다.
하지만 사이트 $(\Sch/S)_\tau$는 언제나 피복 $\{T_i \to T\}_{i \in I}$를 세분하는
$(\Sch/S)_\tau$의 피복 $\{U_j \to T\}_{j \in J}$가 존재하도록 선택한다.
위상 장의 보조정리 \ref{topologies-lemma-fppf-induced},
\ref{topologies-lemma-syntomic-induced}, \ref{topologies-lemma-smooth-induced},
\ref{topologies-lemma-etale-induced}, \ref{topologies-lemma-zariski-induced}를 보라.
이 장에서는 이러한 문제를 대부분 따로 다루지 않을 것이다.

\medskip\noindent
$\mathcal{F}$가 $(\Sch/S)_\tau$ 또는 $S_\tau$ 위의 층이면,
사이트의 대상 $U$ 위에서의 $\mathcal{F}$의 코호몰로지 군을
$$ 
H^p_\tau(U, \mathcal{F}), \text{ 특히 }
H^p_\tau(S, \mathcal{F})
$$
로 나타낸다. 절 \ref{etale-cohomology-section-cohomology}를 보라.
따라서 $H^p_{fppf}(S, \mathcal{F})$, $H^p_{syntomic}(S, \mathcal{F})$,
$H^p_{smooth}(S, \mathcal{F})$, $H^p_\etale(S, \mathcal{F})$,
$H^p_{Zar}(S, \mathcal{F})$라는 표기를 갖는다.
마지막 두 표기는 큰 사이트와 작은 에탈 사이트, 또는 큰 사이트와 작은 자리스키 사이트 중
어느 것을 뜻하는지 모호할 수 있다. 그러나 다음 보조정리에 의해 이 모호성은 문제가 되지 않는다.

\begin{lemma}
\label{etale-cohomology-lemma-compare-cohomology-big-small}
$\tau \in \{\etale, Zariski\}$라 하자.
$\mathcal{F}$가 $(\Sch/S)_\tau$ 위에 정의된 아벨 층이면,
$S$ 위에서의 $\mathcal{F}$의 코호몰로지 군들은
$S$ 위에서의 $\mathcal{F}|_{S_\tau}$의 코호몰로지 군들과 일치한다.
\end{lemma}

\begin{proof}
위상 장의 보조정리 \ref{topologies-lemma-at-the-bottom}과
\ref{topologies-lemma-at-the-bottom-etale}에 의해 함자들 $S_\tau \to (\Sch/S)_\tau$는
사이트 장의 보조정리 \ref{sites-lemma-bigger-site}의 가정을 만족한다.
따라서 이 보조정리는 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-cohomology-bigger-site}로부터 따른다.
\end{proof}

\noindent
$S$의 큰 에탈 사이트 또는 작은 에탈 사이트 위의 층들의 범주는
아핀 스킴들로 이루어진 $(\Sch/S)_\etale$ 또는 $S_\etale$의 충만 부분범주에만 의존하며,
그 사이의 표준 에탈 피복들만 고려하면 된다. 표준 에탈 피복은 아래에서 정의한다.
이로부터 사이트 $(\textit{Aff}/S)_\etale$와 $S_{affine, \etale}$를 얻는다.
위상 장의 정의 \ref{topologies-definition-big-small-etale}를 보라.
비교 결과들은 위상 장의 보조정리 \ref{topologies-lemma-affine-big-site-etale}와
\ref{topologies-lemma-alternative}에서 증명한다.
이제 이 장에서 고려할 위상들 중 일부에 대해 표준 피복을 정의하자.

\begin{definition}
\label{etale-cohomology-definition-standard-tau}
(위상 장의 정의 \ref{topologies-definition-standard-fppf},
\ref{topologies-definition-standard-syntomic}, \ref{topologies-definition-standard-smooth},
\ref{topologies-definition-standard-etale}, \ref{topologies-definition-standard-Zariski}를 보라.)
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$라 하고 $T$를 아핀 스킴이라 하자.
$T$의 {\it 표준 $\tau$-피복}이란 사상들의 모임 $\{f_j : U_j \to T\}_{j = 1, \ldots, m}$으로서,
각 $U_j$가 아핀이고, 각 $f_j$가 위상의 순서에 따라 각각
평탄하고 유한표현인 사상, 표준 신토믹 사상, 표준 매끄러운 사상, 에탈 사상,
또는 $T$의 표준 주 열린 부분집합의 몰입이며, $T = \bigcup f_j(U_j)$인 것이다.
\end{definition}

\begin{lemma}
\label{etale-cohomology-lemma-tau-affine}
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$라 하자.
아핀 스킴의 모든 $\tau$-피복은 표준 $\tau$-피복으로 세분할 수 있다.
\end{lemma}

\begin{proof}
위상 장의 보조정리 \ref{topologies-lemma-fppf-affine},
\ref{topologies-lemma-syntomic-affine}, \ref{topologies-lemma-smooth-affine},
\ref{topologies-lemma-etale-affine}, \ref{topologies-lemma-zariski-affine}를 보라.
\end{proof}

\noindent
논의를 완결하기 위해, 여기서 다루는 코호몰로지 군들이 부분 우주의 선택에 무관함을 서술하고 증명한다.
작은 에탈 토포스의 불변성은 아래의 보조정리
\ref{etale-cohomology-lemma-etale-topos-independent-partial-universe}에서 증명한다.
이 보조정리에 쓰이는 표기와 용어는 위상 장의 절 \ref{topologies-section-change-alpha}를 참조하라.

\begin{lemma}
\label{etale-cohomology-lemma-cohomology-enlarge-partial-universe}
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$라 하고 $S$를 스킴이라 하자.
$(\Sch/S)_\tau$와 $(\Sch'/S)_\tau$를 $S$의 두 큰 $\tau$-사이트라 하고,
첫 번째가 두 번째에 포함된다고 가정하자. 그러면 다음이 성립한다.
\begin{enumerate}
\item $(\Sch'/S)_\tau$ 위에 정의된 임의의 아벨 층 $\mathcal{F}'$와
$(\Sch/S)_\tau$의 임의의 대상 $U$에 대해 다음이 성립한다.
$$
H^p_\tau(U, \mathcal{F}'|_{(\Sch/S)_\tau}) =
H^p_\tau(U, \mathcal{F}')
$$
말로 풀어 쓰면, 큰 사이트에서 계산한 $U$ 위의 $\mathcal{F}'$의 코호몰로지는
$\mathcal{F}'$를 작은 사이트에 제한하여 계산한 $U$ 위의 코호몰로지와 일치한다.
\item $(\Sch/S)_\tau$ 위의 임의의 아벨 층 $\mathcal{F}$에 대해,
$(\Sch/S)_\tau'$ 위의 아벨 층 $\mathcal{F}'$가 존재하여
그것을 $(\Sch/S)_\tau$에 제한한 것이 $\mathcal{F}$와 동형이다.
\end{enumerate}
\end{lemma}

\begin{proof}
위상 장의 보조정리 \ref{topologies-lemma-change-alpha}에 의해 포함 함자
$(\Sch/S)_\tau \to (\Sch'/S)_\tau$는 사이트 장의 보조정리 \ref{sites-lemma-bigger-site}의 가정을 만족한다.
이로부터 (2)가 따른다. (1)은 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-cohomology-bigger-site}로부터 따른다.
\end{proof}


```

### 원문의 표기와 구별할 사항

- 부분 우주를 확대하는 보조정리 (2)의 (Sch/S)_tau-prime은 공식 원문의 위치가 다른 프라임 표기를 그대로 둔다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-233

원문 표현: `big and small sites`

선택한 번역: `스킴의 큰 사이트와 작은 사이트`

스킴만 남고 나머지가 제목 밖으로 빠진 공개판 제목을 한 제목으로 복원한다. 작은 사이트는 에탈·자리스키인 경우에만 도입한다는 범위를 보존한다.

#### KO-ETALE-CHOICE-234

원문 표현: `five corresponding covering conditions`

선택한 번역: `다섯 위상과 다섯 사상 조건의 각각의 대응`

fppf는 유한표현의 평탄, syntomic은 신토믹, smooth는 매끄러움, etale은 에탈, Zariski는 열린 몰입이다. 다섯 조건을 모두 동시에 요구한다는 식으로 옮기지 않는다.

#### KO-ETALE-CHOICE-235

원문 표현: `syntomic / smooth`

선택한 번역: `신토믹 / 매끄러운`

구문론·일반적인 부드러움으로 문장을 깨뜨리지 않는다. 이 정의에서 쓰이는 스킴 사상의 성질임을 분명히 한다. 새 한국어 학술 전거를 주장하지 않는다.

#### KO-ETALE-CHOICE-236

원문 표현: `partial universe and cardinal`

선택한 번역: `부분 우주와 기수`

추기경이라는 종교적 의미를 제거한다. strongly inaccessible의 강한 조건을 생략하지 않는다. 부분 우주가 충분히 큰 집합이라는 원문의 설명과 S를 포함한다는 조건을 유지한다.

#### KO-ETALE-CHOICE-237

원문 표현: `choice independence versus universes`

선택한 번역: `선택에 무관함과 우주의 대체 사용`

실제 집합의 선택이 코호몰로지를 바꾸지 않는다는 주장과 우주를 써도 된다는 별개 설명을 전부 보존한다. 집합론적 차이를 새 이론으로 대체하지 않는다.

#### KO-ETALE-CHOICE-238

원문 표현: `full subcategory and structural morphism`

선택한 번역: `충만 부분범주와 구조사상`

작은 사이트의 대상 조건을 그 스킴의 구조사상에 붙인다. 물건의 소유자가 누구인지 묻는 문장이 아니며, 피복의 대상 U라는 조건도 유지한다.

#### KO-ETALE-CHOICE-239

원문 표현: `closure properties`

선택한 번역: `연산에 대한 닫힘 성질`

국소 닫힌 부분스킴, 올곱, 가산 서로소 합, 유한형 스킴, 완비화·국소화·몫을 각각 보존한다. 가산 합과 임의의 합을 혼동하지 않는다.

#### KO-ETALE-CHOICE-240

원문 표현: `refinement of a covering outside the site`

선택한 번역: `사이트 밖 피복을 세분하는 사이트 안의 피복`

공개판에서 빠진 세분 관계가 핵심이다. T_i가 대상이 아니어도 사이트 안의 U_j로 세분할 수 있다는 방향을 되살린다.

#### KO-ETALE-CHOICE-241

원문 표현: `same cohomology big/small`

선택한 번역: `큰 사이트와 작은 사이트에서의 코호몰로지 일치`

동의한다는 의사 표현이 아니다. F의 제한을 취하고 같은 S 위에서 비교한다는 두 기저를 보존한다.

#### KO-ETALE-CHOICE-242

원문 표현: `affines and standard coverings`

선택한 번역: `아핀 부분범주와 표준 피복`

표준 피복 하나만 고려한다는 뜻이 아니라, 표준 피복이라는 종류만 고려하면 된다는 뜻이다. fully faithful 범주 조건과 표준 피복의 정리를 구별한다.

#### KO-ETALE-CHOICE-243

원문 표현: `standard principal open`

선택한 번역: `표준 주 열린 부분집합`

주체가 열린다는 오역을 제거한다. 함수 하나로 정해지는 principal open의 관용적인 설명으로 옮기며, 새 공식은 넣지 않는다. 외부 한국어 전거는 아직 제한되어 있다.

#### KO-ETALE-CHOICE-244

원문 표현: `enlargement lemma two conclusions`

선택한 번역: `확대 보조정리의 두 결론`

첫째는 더 큰 사이트와 제한된 층의 코호몰로지 일치이고, 둘째는 작은 사이트의 층을 연장할 수 있다는 존재 진술이다. 두 결론을 같은 정리 하나의 직접 결과라고 합치지 않는다.


