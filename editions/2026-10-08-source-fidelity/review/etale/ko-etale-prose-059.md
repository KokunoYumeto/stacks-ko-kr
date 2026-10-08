[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-059

`section-etale-covering`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2716)

평탄성·준콤팩트성 증명, 큰 사이트와 작은 사이트의 대상 조건, 제한 함자의 완전성과 단사 대상 보존을 정확히 연결한다.

### 공식 원문

```tex
\section{\'Etale coverings}
\label{section-etale-covering}

\noindent
We recall the definition.

\begin{definition}
\label{definition-etale-covering}
An {\it \'etale covering} of a scheme $U$ is a family of morphisms
of schemes
$\{\varphi_i : U_i \to U\}_{i \in I}$ such that
\begin{enumerate}
\item each $\varphi_i$ is an \'etale morphism,
\item the $U_i$ cover $U$, i.e., $U = \bigcup_{i\in I}\varphi_i(U_i)$.
\end{enumerate}
\end{definition}

\begin{lemma}
\label{lemma-etale-fpqc}
Any \'etale covering is an fpqc covering.
\end{lemma}

\begin{proof}
(See also
Topologies,
Lemma \ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf-fpqc}.)
Let $\{\varphi_i : U_i \to U\}_{i \in I}$ be an \'etale covering.
Since an \'etale morphism is flat, and the elements of the covering should
cover its target, the property fp (faithfully flat) is satisfied.
To check the property qc (quasi-compact), let $V \subset U$ be an affine
open, and write $\varphi_i^{-1}(V) = \bigcup_{j \in J_i} V_{ij}$
for some affine opens $V_{ij} \subset U_i$. Since $\varphi_i$ is open
(as \'etale morphisms are open), we see that
$V = \bigcup_{i\in I} \bigcup_{j \in J_i} \varphi_i(V_{ij})$
is an open covering of $V$.
Further, since $V$ is quasi-compact, this covering has a finite
refinement.
\end{proof}

\noindent
So any statement which is true for fpqc coverings
remains true {\it a fortiori} for \'etale coverings. For
instance, the \'etale site is subcanonical.

\begin{definition}
\label{definition-big-etale-site}
(For more details see Section \ref{section-big-small}, or
Topologies, Section \ref{topologies-section-etale}.)
Let $S$ be a scheme.
The {\it big \'etale site over $S$} is the site
$(\Sch/S)_\etale$, see
Definition \ref{definition-tau-site}.
The {\it small \'etale site over $S$} is the site $S_\etale$, see
Definition \ref{definition-tau-site}.
We define similarly the {\it big} and {\it small Zariski sites} on $S$,
denoted $(\Sch/S)_{Zar}$ and $S_{Zar}$.
\end{definition}

\noindent
Loosely speaking the big \'etale site of $S$ is made up out of schemes over $S$
and coverings the \'etale coverings. The small \'etale site of $S$ is made up
out of schemes \'etale over $S$ with coverings the \'etale coverings.
Actually any morphism between objects of $S_\etale$ is \'etale, in
virtue of
Proposition \ref{proposition-etale-morphisms},
hence to check that $\{U_i \to U\}_{i \in I}$ in $S_\etale$
is a covering it suffices to check that $\coprod U_i \to U$ is surjective.

\medskip\noindent
The small \'etale site has fewer objects than the big \'etale site, it
contains only the ``opens'' of the \'etale topology on $S$. It is a full
subcategory of the big \'etale site, and its topology is induced from the
topology on the big site. Hence it is true that the restriction functor
from the big \'etale site to the small one is exact and maps injectives to
injectives. This has the following consequence.

\begin{proposition}
\label{proposition-cohomology-restrict-small-site}
Let $S$ be a scheme and $\mathcal{F}$ an abelian sheaf on
$(\Sch/S)_\etale$.
Then $\mathcal{F}|_{S_\etale}$ is a sheaf on $S_\etale$ and
$$
H^p_\etale(S, \mathcal{F}|_{S_\etale}) =
H^p_\etale(S, \mathcal{F})
$$
for all $p \geq 0$.
\end{proposition}

\begin{proof}
This is a special case of Lemma \ref{lemma-compare-cohomology-big-small}.
\end{proof}

\noindent
In accordance with the general notation introduced in
Section \ref{section-big-small}
we write $H_\etale^p(S, \mathcal{F})$ for the above cohomology group.





%9.24.09

```

### 이전 번역

```tex
\section{에탈 피복}
\label{etale-cohomology-section-etale-covering}

\noindent 정의를 기억한다.

\begin{definition} \label{etale-cohomology-definition-etale-covering} 스킴 $U$의 {\it 에탈 피복}이란 다음 조건을 만족하는 스킴 사상족 $\{\varphi_i : U_i \to U\}_{i \in I}$를 말한다. \begin{enumerate} \item 각 $\varphi_i$는 에탈 사상이다. \item $U_i$들은 $U$를 덮는다. 즉, $U = \bigcup_{i\in I}\varphi_i(U_i)$이다. \end{enumerate} \end{definition}

\begin{lemma} \label{etale-cohomology-lemma-etale-fpqc} 모든 에탈 피복은 fpqc 피복이다. \end{lemma}

\begin{proof}
(또한 참조
위상,
보조정리 \ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf-fpqc}.)
$\{\varphi_i : U_i \to U\}_{i \in I}$를 에탈 피복라고 하자.
에탈 사상은 평면적이므로 피복의 요소는
목표를 커버하면 성질 fp (충실히 평탄)가 충족된다.
성질 qc(준 컴팩트)를 확인하려면 $V \subset U$를 아핀으로 둡니다.
열고 $\varphi_i^{-1}(V) = \bigcup_{j \in J_i} V_{ij}$라고 씁니다.
일부 아핀의 경우 $V_{ij} \subset U_i$이 열립니다. $\varphi_i$가 열려 있으므로
(에탈 사상이 열려 있으므로), 우리는
$V = \bigcup_{i\in I} \bigcup_{j \in J_i} \varphi_i(V_{ij})$
$V$의 열린 피복이다.
또한, $V$은 준컴팩트하므로 이 피복은 유한한
정제.
\end{proof}

\noindent 따라서 fpqc 피복에 대해 참인 모든 진술은 에탈 피복에 대해 참이다. {\it 더욱이}. 예를 들어, 에탈 사이트는 준정규적이다.

\begin{definition} \label{etale-cohomology-definition-big-etale-site} (자세한 내용은 절 \ref{etale-cohomology-section-big-small} 또는 위상, 절 \ref{topologies-section-etale}를 참조하라.) $S$를 스킴으로 둡니다. {\it 큰 에탈 사이트 위의 $S$}는 사이트 $(\Sch/S)_\etale$이다. 정의를 참조하라. \ref{etale-cohomology-definition-tau-site}. {\it 작은 에탈 사이트 위의 $S$}는 사이트 $S_\etale$이다. 정의를 참조하라. \ref{etale-cohomology-definition-tau-site}. 유사하게 {\it 큰} 및 {\it 작은 Zariski 사이트}를 $S$에 정의한다. $(\Sch/S)_{Zar}$ 및 $S_{Zar}$. \end{definition}

\noindent
대략적으로 말하면 $S$의 큰 에탈 사이트는 $S$에 대한 스킴으로 구성된다.
그리고 피복 에탈 피복. $S$의 작은 에탈 사이트를 구성한다.
밖으로스킴에탈 오버$S$~와 함께피복에탈피복.
실제로 $S_\etale$의 개체 사이에 있는 모든 사상은 에탈이다.
미덕
명제 \ref{etale-cohomology-proposition-etale-morphisms},
그러므로 그것을 확인하기 위해$\{U_i \to U\}_{i \in I}$~에$S_\etale$
피복이다. $\coprod U_i \to U$이 전사인지 확인하는 것으로 충분한다.

\medskip\noindent 작은 에탈 사이트는 큰 에탈 사이트보다 개체 수가 적으며, $S$에 있는 에탈 위상의 ``열림''만 포함한다. 큰 에탈 사이트의 전체 하위 범주이고, 그 위상은 큰 사이트의 위상에서 유도된다. 따라서 큰 에탈 사이트에서 작은 것까지의 제한 함자가 정확하고 단사를 단사로 매핑하는 것이 사실이다. 이는 다음과 같은 결과를 가져옵니다.

\begin{proposition}
\label{etale-cohomology-proposition-cohomology-restrict-small-site}
$S$를 스킴으로 하고 $\mathcal{F}$를 아벨 층으로 설정한다.
$(\Sch/S)_\etale$.
그런 다음 $\mathcal{F}|_{S_\etale}$는 $S_\etale$의 층이고
$$
H^p_\etale(S, \mathcal{F}|_{S_\etale}) =
H^p_\etale(S, \mathcal{F})
$$
모든 $p \geq 0$에 대해.
\end{proposition}

\begin{proof} 이는 보조정리 \ref{etale-cohomology-lemma-compare-cohomology-big-small}의 특별한 경우이다. \end{proof}

\noindent 절 \ref{etale-cohomology-section-big-small}에 도입된 일반 표기법에 따라 위의 코호몰로지 군에 대해 $H_\etale^p(S, \mathcal{F})$를 씁니다.





%9.24.09

```

### 수정 번역

```tex
\section{에탈 피복}
\label{etale-cohomology-section-etale-covering}

\noindent
정의를 다시 상기하자.

\begin{definition}
\label{etale-cohomology-definition-etale-covering}
스킴 $U$의 {\it 에탈 피복}이란 다음 조건을 만족하는 스킴 사상들의 모임
$\{\varphi_i : U_i \to U\}_{i \in I}$이다.
\begin{enumerate}
\item 각 $\varphi_i$는 에탈 사상이다.
\item $U_i$들이 $U$를 덮는다. 즉, $U = \bigcup_{i\in I}\varphi_i(U_i)$이다.
\end{enumerate}
\end{definition}

\begin{lemma}
\label{etale-cohomology-lemma-etale-fpqc}
모든 에탈 피복은 fpqc 피복이다.
\end{lemma}

\begin{proof}
위상 장의 보조정리 \ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf-fpqc}도 보라.
$\{\varphi_i : U_i \to U\}_{i \in I}$를 에탈 피복이라 하자.
에탈 사상은 평탄하고 피복의 각 사상의 상들이 공역을 덮으므로 fp, 즉 충실 평탄 조건을 만족한다.
qc, 즉 준콤팩트 조건을 확인하기 위해 아핀 열린 부분 $V \subset U$를 잡고,
적당한 아핀 열린 부분들 $V_{ij} \subset U_i$에 대해
$\varphi_i^{-1}(V) = \bigcup_{j \in J_i} V_{ij}$라 쓰자.
에탈 사상은 열린 사상이므로 $\varphi_i$는 열린 사상이다.
따라서 $V = \bigcup_{i\in I} \bigcup_{j \in J_i} \varphi_i(V_{ij})$는 $V$의 열린 피복이다.
또한 $V$가 준콤팩트이므로 이 피복은 유한 세분을 갖는다.
\end{proof}

\noindent
따라서 fpqc 피복에 대해 참인 모든 명제는 에탈 피복에 대해서도 {\it 당연히} 참이다.
예를 들어 에탈 사이트는 준정준적이다.

\begin{definition}
\label{etale-cohomology-definition-big-etale-site}
더 자세한 내용은 절 \ref{etale-cohomology-section-big-small} 또는 위상 장의 절 \ref{topologies-section-etale}를 보라.
$S$를 스킴이라 하자.
{\it $S$ 위의 큰 에탈 사이트}는 사이트 $(\Sch/S)_\etale$이다. 정의 \ref{etale-cohomology-definition-tau-site}를 보라.
{\it $S$ 위의 작은 에탈 사이트}는 사이트 $S_\etale$이다. 정의 \ref{etale-cohomology-definition-tau-site}를 보라.
마찬가지로 $S$의 {\it 큰} 자리스키 사이트와 {\it 작은 자리스키 사이트}를 정의하며,
각각 $(\Sch/S)_{Zar}$와 $S_{Zar}$로 나타낸다.
\end{definition}

\noindent
대략적으로 말하면, $S$의 큰 에탈 사이트는 $S$ 위의 스킴들을 대상으로 하고 에탈 피복들을 피복으로 한다.
$S$의 작은 에탈 사이트는 $S$ 위에서 에탈인 스킴들을 대상으로 하고 에탈 피복들을 피복으로 한다.
실제로 명제 \ref{etale-cohomology-proposition-etale-morphisms}에 의해 $S_\etale$의 대상들 사이의 모든 사상은 에탈이다.
따라서 $S_\etale$ 안의 $\{U_i \to U\}_{i \in I}$가 피복인지 확인하려면
$\coprod U_i \to U$가 전사적임을 확인하면 충분하다.

\medskip\noindent
작은 에탈 사이트는 큰 에탈 사이트보다 대상이 적으며, $S$ 위의 에탈 위상에서의 ``열린 부분''만 포함한다.
이는 큰 에탈 사이트의 충만 부분범주이고, 그 위상은 큰 사이트의 위상으로부터 유도된다.
따라서 큰 에탈 사이트에서 작은 에탈 사이트로 가는 제한 함자는 완전하며 단사 대상을 단사 대상으로 보낸다.
그 결과 다음이 성립한다.

\begin{proposition}
\label{etale-cohomology-proposition-cohomology-restrict-small-site}
$S$를 스킴, $\mathcal{F}$를 $(\Sch/S)_\etale$ 위의 아벨 층이라 하자.
그러면 $\mathcal{F}|_{S_\etale}$는 $S_\etale$ 위의 층이고, 모든 $p \geq 0$에 대해
$$
H^p_\etale(S, \mathcal{F}|_{S_\etale}) =
H^p_\etale(S, \mathcal{F})
$$
이다.
\end{proposition}

\begin{proof}
이는 보조정리 \ref{etale-cohomology-lemma-compare-cohomology-big-small}의 특별한 경우이다.
\end{proof}

\noindent
절 \ref{etale-cohomology-section-big-small}에서 도입한 일반적인 표기에 따라, 위 코호몰로지 군을 $H_\etale^p(S, \mathcal{F})$로 나타낸다.

%9.24.09

```

### 원문의 표기와 구별할 사항

- 원문은 유한 부분피복이 아니라 유한 세분이라고 쓰므로 그대로 세분으로 유지한다.
- 작은 사이트의 열린 부분이라는 따옴표 표현과 제한 함자에 대한 원문의 논증 수준을 유지한다. 새 가정이나 새 증명을 삽입하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-298

원문 표현: `fpqc covering argument`

선택한 번역: `충실 평탄·준콤팩트 피복 논증`

개별 사상의 평탄성과 상들의 피복 성질을 결합한다. 각 사상이 개별적으로 충실 평탄하다는 과도한 주장을 하지 않는다.

#### KO-ETALE-CHOICE-299

원문 표현: `quasi-compact and open image`

선택한 번역: `준콤팩트성과 열린 상`

아핀 열린 부분의 역상에서 아핀 피복을 취하고 그 상들이 열린 피복을 준다는 과정을 복원한다. 원문의 유한 세분을 임의의 다른 피복 개념으로 바꾸지 않는다.

#### KO-ETALE-CHOICE-300

원문 표현: `subcanonical`

선택한 번역: `준정준적`

준정규적은 정칙성 또는 정규성과 혼동된다. 앞선 표현 가능한 전층의 층 조건에 관한 문맥에 따라 준정준적으로 옮긴다. 독립적인 한국어 학술 전거가 완비되었다고 주장하지 않는다.

#### KO-ETALE-CHOICE-301

원문 표현: `big/small etale sites`

선택한 번역: `큰/작은 에탈 사이트`

S 위 스킴 일반과 S 위에서 에탈인 스킴을 구별한다. 작은 사이트의 사상은 자동으로 에탈이므로 피복에는 합의 전사성만 확인한다는 추론을 복원한다.

#### KO-ETALE-CHOICE-302

원문 표현: `full subcategory / exact / injectives`

선택한 번역: `충만 부분범주 / 완전 / 단사 대상`

단사를 보존한다가 사상의 단사성을 보존한다는 말로 오해되지 않도록 단사 대상을 명시한다. KMS의 단사·완전열 어휘와 앞선 증명 문맥을 함께 사용한다.

#### KO-ETALE-CHOICE-303

원문 표현: `restriction cohomology comparison`

선택한 번역: `제한한 층의 코호몰로지 비교`

큰 사이트의 아벨 층을 작은 사이트에 제한하고 모든 비음수 차수에서 비교한다는 범위를 보존한다. 사이트 두 개가 같은 범주라고 바꾸지 않는다.


