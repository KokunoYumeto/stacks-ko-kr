[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-054

`section-etale-topos`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2085)

집합의 층들의 범주라는 정의, 작은 토포스와 큰 토포스의 선택 의존성 차이, 아핀 부분범주 사이의 동치 및 준역함자에 의한 피복 보존을 복원한다.

### 공식 원문

```tex
\section{The \'etale topos}
\label{section-etale-topos}

\noindent
A {\it topos} is the category of sheaves of sets on a site, see
Sites, Definition \ref{sites-definition-topos}. Hence it is customary
to refer to the use the phrase ``\'etale topos of a scheme'' to refer to
the category of sheaves on the small \'etale site of a scheme.
Here is the formal definition.

\begin{definition}
\label{definition-etale-topos}
Let $S$ be a scheme.
\begin{enumerate}
\item The {\it \'etale topos}, or the {\it small \'etale topos}
of $S$ is the category $\Sh(S_\etale)$ of sheaves of sets on
the small \'etale site of $S$.
\item The {\it Zariski topos}, or the {\it small Zariski topos}
of $S$ is the category $\Sh(S_{Zar})$ of sheaves of sets on the
small Zariski site of $S$.
\item For $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$ a
{\it big $\tau$-topos} is the category of sheaves of set on a
big $\tau$-topos of $S$.
\end{enumerate}
\end{definition}

\noindent
Note that the small Zariski topos of $S$ is simply the category of sheaves
of sets on the underlying topological space of $S$, see
Topologies, Lemma \ref{topologies-lemma-Zariski-usual}.
Whereas the small \'etale topos does not depend on the choices made in the
construction of the small \'etale site, in general the big topoi do depend
on those choices.

\medskip\noindent
It turns out that the big or small \'etale topos only depends on the
full subcategory of $(\Sch/S)_\etale$ or $S_\etale$ consisting of
affines, see
Topologies, Lemmas \ref{topologies-lemma-affine-big-site-etale} and
\ref{topologies-lemma-alternative}.
We will use this for example in the proof of the following lemma.

\begin{lemma}
\label{lemma-etale-topos-independent-partial-universe}
Let $S$ be a scheme. The \'etale topos of $S$ is independent
(up to canonical equivalence) of the construction of the small
\'etale site in Definition \ref{definition-tau-site}.
\end{lemma}

\begin{proof}
We have to show, given two big \'etale sites
$\Sch_\etale$ and $\Sch_\etale'$ containing
$S$, then $\Sh(S_\etale) \cong \Sh(S_\etale')$
with obvious notation. By Topologies, Lemma \ref{topologies-lemma-contained-in}
we may assume $\Sch_\etale \subset \Sch_\etale'$.
By Sets, Lemma \ref{sets-lemma-what-is-in-it}
any affine scheme \'etale over $S$ is isomorphic to an object
of both $\Sch_\etale$ and $\Sch_\etale'$.
Thus the induced functor
$S_{affine, \etale} \to S_{affine, \etale}'$
is an equivalence. Moreover, it is clear that both this functor
and a quasi-inverse map transform standard \'etale coverings into
standard \'etale coverings.
Hence the result follows from
Topologies, Lemma \ref{topologies-lemma-alternative}.
\end{proof}






```

### 이전 번역

```tex
\section{에탈 토포스} \label{etale-cohomology-section-etale-topos}

\noindent
 {\it 토포스}는 사이트에 있는 집합의 층의 범주이다.
사이트, 정의 \ref{sites-definition-topos}. 그러므로 그것은 관례이다
``에탈 토포스 의 스킴''라는 문구를 사용하여 참조
층의 범주는 스킴의 작은 에탈 사이트 위에 있다.
다음은 정식 정의이다.

\begin{definition}
\label{etale-cohomology-definition-etale-topos}
$S$를 스킴으로 설정한다.
\begin{enumerate}
\item {\it 에탈 토포스} 또는 {\it 작은 에탈 토포스}
의 $S$는 범주 $\Sh(S_\etale)$ 의 층 의 집합이다.
$S$의 작은 에탈 사이트.
\item {\it 자리스키 토포스} 또는 {\it 작은 자리스키 토포스}
의 $S$는 범주 $\Sh(S_{Zar})$ 의 층 의 집합이다.
$S$의 작은 자리스키 사이트.
\item $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$의 경우
{\it 큰 $\tau$-토포스}는 층의 집합의 범주이다.
큰 $\tau$-토포스 $S$.
\end{enumerate}
\end{definition}

\noindent $S$의 작은 Zariski 토포스는 단순히 $S$의 기본 위상 공간에 있는 집합의 층의 범주이다. 위상을 참조하라. 보조정리 \ref{topologies-lemma-Zariski-usual}. 작은 에탈 토포스는 작은 에탈 사이트의 구성에서 이루어진 선택에 의존하지 않는 반면, 일반적으로 큰 토포스는 그러한 선택에 의존한다.

\medskip\noindent 크고 작은 에탈 토포스는 아핀으로 구성된 $(\Sch/S)_\etale$ 또는 $S_\etale$의 전체 하위 범주에만 의존하는 것으로 나타났습니다. 위상, 기본 정리 \ref{topologies-lemma-affine-big-site-etale} 및 \ref{topologies-lemma-alternative}. 다음 보조정리의 증명에서 예에 이를 사용한다.

\begin{lemma} \label{etale-cohomology-lemma-etale-topos-independent-partial-universe} $S$를 스킴으로 둡니다. $S$의 에탈 토포스는 정의 \ref{etale-cohomology-definition-tau-site}의 작은 에탈 사이트의 구성과 독립적입니다(정준적 동등성까지). \end{lemma}

\begin{proof} 두 개의 큰 에탈 사이트 $\Sch_\etale$ 및 $\Sch_\etale'$가 $S$를 포함하는 경우, $\Sh(S_\etale) \cong \Sh(S_\etale')$를 명확한 표기법으로 표시해야 한다. 위상에 따라 보조정리 \ref{topologies-lemma-contained-in} $\Sch_\etale \subset \Sch_\etale'$라고 가정할 수 있다. 집합에 의해, 보조정리 \ref{sets-lemma-what-is-in-it} $S$에 대한 모든 아핀 스킴의 에탈은 $\Sch_\etale$ 및 $\Sch_\etale'$의 객체와 동형이다. 따라서 유도된 함자 $S_{affine, \etale} \to S_{affine, \etale}'$는 등가물이다. 더욱이, 이 함자와 준역전 맵 모두 표준 에탈 피복을 표준 에탈 피복으로 변환하는 것이 분명한다. 따라서 위상의 결과는 보조정리 \ref{topologies-lemma-alternative}이다. \end{proof}






```

### 수정 번역

```tex
\section{에탈 토포스}
\label{etale-cohomology-section-etale-topos}

\noindent
{\it 토포스}란 사이트 위의 집합의 층들의 범주이다.
사이트 장의 정의 \ref{sites-definition-topos}를 보라.
따라서 ``스킴의 에탈 토포스''라는 말은 보통 그 스킴의 작은 에탈 사이트 위의 층들의 범주를 뜻한다.
정확한 정의는 다음과 같다.

\begin{definition}
\label{etale-cohomology-definition-etale-topos}
$S$를 스킴이라 하자.
\begin{enumerate}
\item $S$의 {\it 에탈 토포스}, 또는 {\it 작은 에탈 토포스}란
$S$의 작은 에탈 사이트 위의 집합의 층들의 범주 $\Sh(S_\etale)$이다.
\item $S$의 {\it 자리스키 토포스}, 또는 {\it 작은 자리스키 토포스}란
$S$의 작은 자리스키 사이트 위의 집합의 층들의 범주 $\Sh(S_{Zar})$이다.
\item $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$에 대해,
{\it 큰 $\tau$-토포스}란 $S$의 큰 $\tau$-토포스 위의 집합의 층들의 범주이다.
\end{enumerate}
\end{definition}

\noindent
$S$의 작은 자리스키 토포스는 단순히 $S$의 기저 위상공간 위의 집합의 층들의 범주이다.
위상 장의 보조정리 \ref{topologies-lemma-Zariski-usual}을 보라.
작은 에탈 토포스는 작은 에탈 사이트를 구성할 때의 선택에 의존하지 않지만,
큰 토포스는 일반적으로 그 선택에 의존한다.

\medskip\noindent
큰 에탈 토포스와 작은 에탈 토포스는 각각
아핀 스킴들로 이루어진 $(\Sch/S)_\etale$ 또는 $S_\etale$의 충만 부분범주에만 의존한다.
위상 장의 보조정리 \ref{topologies-lemma-affine-big-site-etale}와 \ref{topologies-lemma-alternative}를 보라.
이를 예를 들어 다음 보조정리의 증명에서 사용할 것이다.

\begin{lemma}
\label{etale-cohomology-lemma-etale-topos-independent-partial-universe}
$S$를 스킴이라 하자. $S$의 에탈 토포스는 표준 동치까지,
정의 \ref{etale-cohomology-definition-tau-site}에서 작은 에탈 사이트를 어떻게 구성하는지에 무관하다.
\end{lemma}

\begin{proof}
$S$를 포함하는 두 큰 에탈 사이트 $\Sch_\etale$와 $\Sch_\etale'$가 주어졌을 때,
자연스러운 표기 아래 $\Sh(S_\etale) \cong \Sh(S_\etale')$임을 보이면 된다.
위상 장의 보조정리 \ref{topologies-lemma-contained-in}에 의해
$\Sch_\etale \subset \Sch_\etale'$라고 가정할 수 있다.
집합 장의 보조정리 \ref{sets-lemma-what-is-in-it}에 의해,
$S$ 위에서 에탈인 모든 아핀 스킴은 $\Sch_\etale$와 $\Sch_\etale'$ 양쪽 모두의 어떤 대상과 동형이다.
따라서 유도되는 함자 $S_{affine, \etale} \to S_{affine, \etale}'$는 동치이다.
또한 이 함자와 그 준역함자는 모두 표준 에탈 피복을 표준 에탈 피복으로 보낸다.
그러므로 위상 장의 보조정리 \ref{topologies-lemma-alternative}로부터 결론이 따른다.
\end{proof}


```

### 원문의 표기와 구별할 사항

- 정의 (3)은 큰 tau-토포스를 다시 큰 tau-토포스 위의 층들로 설명한다. site로 바꾸면 공식 원문을 수정하게 되므로 기준 번역에서는 토포스를 그대로 두고 순환 표현을 별도 기록한다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-245

원문 표현: `topos / sheaves of sets`

선택한 번역: `토포스 / 집합의 층들의 범주`

층이라는 집합을 뜻하지 않는다. 대상이 집합 값 층인 범주임을 정의 문장으로 복원한다.

#### KO-ETALE-CHOICE-246

원문 표현: `literal circular source reading`

선택한 번역: `원문의 순환적인 토포스 표기를 보존`

정의 (3)의 두 번째 토포스는 site의 오기로 보이지만, 기준 번역은 원문대로 유지한다. 제안은 별도 기록으로 남기고 번역에 몰래 적용하지 않는다.

#### KO-ETALE-CHOICE-247

원문 표현: `small independence but big dependence`

선택한 번역: `작은 토포스의 독립성과 큰 토포스의 의존성`

코호몰로지 군의 독립성과 토포스 자체의 독립성을 혼동하지 않는다. 큰 토포스는 선택에 의존할 수 있다는 단서를 유지한다.

#### KO-ETALE-CHOICE-248

원문 표현: `up to canonical equivalence`

선택한 번역: `표준 동치까지`

동등성이나 동형사상과 무차별하게 섞지 않는다. 원문이 요구하는 것은 토포스 범주의 표준적인 동치이다.

#### KO-ETALE-CHOICE-249

원문 표현: `affine equivalence and quasi-inverse`

선택한 번역: `아핀 부분범주의 동치와 준역함자`

에탈인 것은 S 위의 아핀 스킴이라는 수식 관계를 복원한다. 양쪽 범주에 대상이 있다는 이유, 함자의 동치, 두 방향의 표준 피복 보존을 모두 남긴다.


