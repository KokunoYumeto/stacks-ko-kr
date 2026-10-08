[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-061

`section-stalks`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3185)

기하점, 근방과 줄기의 정의, 두 보조정리의 전체 증명, 줄기 사상의 방향을 복원한다. 이미 수정한 점을 주는 함자의 보조정리와 증명은 바이트 단위로 그대로 보존한다.

### 공식 원문

```tex
\section{Neighborhoods, stalks and points}
\label{section-stalks}

\noindent
We can associate to any geometric point of $S$ a stalk functor which is
exact. A map of sheaves on $S_\etale$ is an isomorphism if and only
if it
is an isomorphism on all these stalks. A complex of abelian sheaves is
exact if and only if the complex of stalks is exact at all geometric points.
Altogether this means that the small \'etale site of a scheme $S$
has enough points. It also turns out that any point of the small \'etale topos
of $S$ (an abstract notion) is given by a geometric point.
Thus in some sense the small \'etale topos of $S$ can be understood in
terms of geometric points and neighbourhoods.

\begin{definition}
\label{definition-geometric-point}
Let $S$ be a scheme.
\begin{enumerate}
\item A {\it geometric point} of $S$ is a morphism
$\Spec(k) \to S$ where $k$ is algebraically closed.
Such a point is usually denoted $\overline{s}$, i.e., by an overlined
small case letter. We often use $\overline{s}$ to denote the scheme
$\Spec(k)$ as well as the morphism, and we use $\kappa(\overline{s})$
to denote $k$.
\item We say $\overline{s}$ {\it lies over} $s$
to indicate that $s \in S$ is the image of $\overline{s}$.
\item An {\it \'etale neighborhood} of a geometric point $\overline{s}$
of $S$ is a commutative diagram
$$
\xymatrix{
& U \ar[d]^\varphi \\
{\overline{s}} \ar[r]^{\overline{s}} \ar[ur]^{\bar u} & S
}
$$
where $\varphi$ is an \'etale morphism of schemes.
We write $(U, \overline{u}) \to (S, \overline{s})$.
\item A {\it morphism of \'etale neighborhoods}
$(U, \overline{u}) \to (U', \overline{u}')$
is an $S$-morphism $h: U \to U'$
such that $\overline{u}' = h \circ \overline{u}$.
\end{enumerate}
\end{definition}

\begin{remark}
\label{remark-etale-between-etale}
Since $U$ and $U'$ are \'etale over $S$, any $S$-morphism
between them is also \'etale, see
Proposition \ref{proposition-etale-morphisms}.
In particular all morphisms of \'etale neighborhoods are \'etale.
\end{remark}

\begin{remark}
\label{remark-etale-neighbourhoods}
Let $S$ be a scheme and $s \in S$ a point. In
More on Morphisms,
Definition \ref{more-morphisms-definition-etale-neighbourhood}
we defined the notion of an \'etale neighbourhood $(U, u) \to (S, s)$
of $(S, s)$. If $\overline{s}$ is a geometric point of $S$ lying over
$s$, then any \'etale neighbourhood $(U, \overline{u}) \to (S, \overline{s})$
gives rise to an \'etale neighbourhood $(U, u)$ of $(S, s)$ by taking
$u \in U$ to be the unique point of $U$ such that $\overline{u}$
lies over $u$. Conversely, given an \'etale neighbourhood $(U, u)$
of $(S, s)$ the residue field extension $\kappa(u)/\kappa(s)$
is finite separable (see
Proposition \ref{proposition-etale-morphisms})
and hence we can find an embedding $\kappa(u) \subset \kappa(\overline{s})$
over $\kappa(s)$. In other words, we can find a geometric point
$\overline{u}$ of $U$ lying over $u$ such that $(U, \overline{u})$
is an \'etale neighbourhood of $(S, \overline{s})$.
We will use these observations to go between the two types of
\'etale neighbourhoods.
\end{remark}

\begin{lemma}
\label{lemma-cofinal-etale}
Let $S$ be a scheme, and let $\overline{s}$ be a geometric point of $S$.
The category of \'etale neighborhoods is cofiltered. More precisely:
\begin{enumerate}
\item Let $(U_i, \overline{u}_i)_{i = 1, 2}$ be two \'etale neighborhoods of
$\overline{s}$ in $S$. Then there exists a third \'etale neighborhood
$(U, \overline{u})$ and morphisms
$(U, \overline{u}) \to (U_i, \overline{u}_i)$, $i = 1, 2$.
\item Let $h_1, h_2: (U, \overline{u}) \to (U', \overline{u}')$ be two
morphisms between \'etale neighborhoods of $\overline{s}$. Then there exist an
\'etale neighborhood $(U'', \overline{u}'')$ and a morphism
$h : (U'', \overline{u}'') \to (U, \overline{u})$
which equalizes $h_1$ and $h_2$, i.e., such that
$h_1 \circ h = h_2 \circ h$.
\end{enumerate}
\end{lemma}

\begin{proof}
For part (1), consider the fibre product $U = U_1 \times_S U_2$.
It is \'etale over both $U_1$ and $U_2$ because \'etale morphisms are
preserved under base change, see
Proposition \ref{proposition-etale-morphisms}.
The map $\overline{s} \to U$ defined by $(\overline{u}_1, \overline{u}_2)$
gives it the structure of an \'etale neighborhood mapping to both
$U_1$ and $U_2$. For part (2), define $U''$ as the fibre product
$$
\xymatrix{
U'' \ar[r] \ar[d] & U \ar[d]^{(h_1, h_2)} \\
U' \ar[r]^-\Delta & U' \times_S U'.
}
$$
Since $\overline{u}$ and $\overline{u}'$ agree over $S$ with $\overline{s}$,
we see that $\overline{u}'' = (\overline{u}, \overline{u}')$ is a geometric
point of $U''$. In particular $U'' \not = \emptyset$.
Moreover, since $U'$ is \'etale over $S$, so is the fibre product
$U'\times_S U'$ (see
Proposition \ref{proposition-etale-morphisms}).
Hence the vertical arrow $(h_1, h_2)$ is \'etale by
Remark \ref{remark-etale-between-etale} above.
Therefore $U''$ is \'etale over $U'$ by base change, and hence also
\'etale over $S$ (because compositions of \'etale morphisms are \'etale).
Thus $(U'', \overline{u}'')$ is a solution to the problem.
\end{proof}

\begin{lemma}
\label{lemma-geometric-lift-to-cover}
Let $S$ be a scheme.
Let $\overline{s}$ be a geometric point of $S$.
Let $(U, \overline{u})$ be an \'etale neighborhood of $\overline{s}$.
Let $\mathcal{U} = \{\varphi_i : U_i \to U \}_{i\in I}$ be an \'etale covering.
Then there exist $i \in I$ and $\overline{u}_i : \overline{s} \to U_i$
such that $\varphi_i : (U_i, \overline{u}_i) \to (U, \overline{u})$
is a morphism of \'etale neighborhoods.
\end{lemma}

\begin{proof}
As $U = \bigcup_{i\in I} \varphi_i(U_i)$, the fibre product
$\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$ is not empty
for some $i$. Then look at the cartesian diagram
$$
\xymatrix{
\overline{s} \times_{\overline{u}, U, \varphi_i} U_i
\ar[d]^{\text{pr}_1} \ar[r]_-{\text{pr}_2} & U_i
\ar[d]^{\varphi_i} \\
\Spec(k) = \overline{s} \ar@/^1pc/[u]^\sigma
\ar[r]^-{\overline{u}} & U
}
$$
The projection $\text{pr}_1$ is the base change of an \'etale morphisms so it
is \'etale, see
Proposition \ref{proposition-etale-morphisms}.
Therefore, $\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$
is a disjoint union of finite separable extensions of $k$, by
Proposition \ref{proposition-etale-morphisms}. Here
$\overline{s} = \Spec(k)$. But $k$ is algebraically closed, so all
these extensions are trivial, and there exists a section $\sigma$ of
$\text{pr}_1$. The composition
$\text{pr}_2 \circ \sigma$ gives a map compatible with $\overline{u}$.
\end{proof}

\begin{definition}
\label{definition-stalk}
Let $S$ be a scheme.
Let $\mathcal{F}$ be a presheaf on $S_\etale$.
Let $\overline{s}$ be a geometric point of $S$.
The {\it stalk} of $\mathcal{F}$ at $\overline{s}$ is
$$
\mathcal{F}_{\overline{s}}
=
\colim_{(U, \overline{u})} \mathcal{F}(U)
$$
where $(U, \overline{u})$ runs over all \'etale
neighborhoods of $\overline{s}$ in $S$.
\end{definition}

\noindent
By Lemma \ref{lemma-cofinal-etale}, this colimit is over a filtered
index category, namely the opposite of the category of \'etale neighbourhoods.
In other words, an element of $\mathcal{F}_{\overline{s}}$ can be
thought of as a triple $(U, \overline{u}, \sigma)$ where
$\sigma \in \mathcal{F}(U)$. Two triples
$(U, \overline{u}, \sigma)$, $(U', \overline{u}', \sigma')$
define the same element of the stalk if there exists a third
\'etale neighbourhood $(U'', \overline{u}'')$ and morphisms of \'etale
neighbourhoods $h : (U'', \overline{u}'') \to (U, \overline{u})$,
$h' : (U'', \overline{u}'') \to (U', \overline{u}')$ such that
$h^*\sigma = (h')^*\sigma'$ in $\mathcal{F}(U'')$. See
Categories, Section \ref{categories-section-directed-colimits}.

\begin{lemma}
\label{lemma-stalk-gives-point}
Let $S$ be a scheme. Let $\overline{s}$ be a geometric point of $S$.
Consider the functor
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{ such that }(U, \overline{u})
\text{ is an \'etale neighbourhood of }\overline{s}\}.
\end{align*}
Here $|U_{\overline{s}}|$ denotes the underlying set of the geometric fibre.
Then $u$ defines a point $p$ of the site $S_\etale$
(Sites, Definition \ref{sites-definition-point})
and its associated stalk functor $\mathcal{F} \mapsto \mathcal{F}_p$
(Sites, Equation \ref{sites-equation-stalk})
is the functor $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
defined above.
\end{lemma}

\begin{proof}
In the proof of
Lemma \ref{lemma-geometric-lift-to-cover}
we have seen that the scheme $U_{\overline{s}}$ is a disjoint union of
schemes isomorphic to $\overline{s}$. Thus we can also think of
$|U_{\overline{s}}|$ as the set of geometric points of $U$ lying over
$\overline{s}$, i.e., as the collection of morphisms
$\overline{u} : \overline{s} \to U$ fitting into the diagram of
Definition \ref{definition-geometric-point}.
From this it follows that $u(S)$ is a singleton, and that
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$
whenever $U \to V$ and $W \to V$ are morphisms in $S_\etale$.
And, given a covering $\{U_i \to U\}_{i \in I}$ in $S_\etale$
we see that $\coprod u(U_i) \to u(U)$ is surjective by
Lemma \ref{lemma-geometric-lift-to-cover}.
Hence
Sites, Proposition \ref{sites-proposition-point-limits}
applies, so $p$ is a point of the site $S_\etale$.
Finally, our functor $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
is given by exactly the same colimit as the functor
$\mathcal{F} \mapsto \mathcal{F}_p$ associated to $p$ in
Sites, Equation \ref{sites-equation-stalk}
which proves the final assertion.
\end{proof}

\begin{remark}
\label{remark-map-stalks}
Let $S$ be a scheme and let $\overline{s} : \Spec(k) \to S$
and $\overline{s}' : \Spec(k') \to S$ be two geometric points of
$S$. A {\it morphism $a : \overline{s} \to \overline{s}'$ of geometric points}
is simply a morphism $a : \Spec(k) \to \Spec(k')$ such that
$\overline{s}' \circ a = \overline{s}$. Given such a morphism we obtain
a functor from the category of \'etale neighbourhoods of $\overline{s}'$
to the category of \'etale neighbourhoods of $\overline{s}$ by the rule
$(U, \overline{u}') \mapsto (U, \overline{u}' \circ a)$. Hence we obtain
a canonical map
$$
\mathcal{F}_{\overline{s}'}
=
\colim_{(U, \overline{u}')} \mathcal{F}(U)
\longrightarrow
\colim_{(U, \overline{u})} \mathcal{F}(U)
=
\mathcal{F}_{\overline{s}}
$$
from Categories, Lemma \ref{categories-lemma-functorial-colimit}. Using the
description of elements of stalks as triples this maps the element of
$\mathcal{F}_{\overline{s}'}$ represented by the triple
$(U, \overline{u}', \sigma)$ to the element of $\mathcal{F}_{\overline{s}}$
represented by the triple $(U, \overline{u}' \circ a, \sigma)$.
Since the functor above is clearly an equivalence we conclude that this
canonical map is an isomorphism of stalk functors.

\medskip\noindent
Let us make sure we have the map of stalks corresponding to $a$ pointing
in the correct direction. Note that the above means, according to
Sites, Definition \ref{sites-definition-morphism-points},
that $a$ defines a morphism $a : p \to p'$ between the points $p, p'$ of
the site $S_\etale$ associated to $\overline{s}, \overline{s}'$ by
Lemma \ref{lemma-stalk-gives-point}. There are more general morphisms of
points (corresponding to specializations of points of $S$) which we will
describe later, and which will not be isomorphisms, see Section
\ref{section-specialization}.
\end{remark}


```

### 이전 번역

```tex
\section{이웃, 줄기 및 지점} \label{etale-cohomology-section-stalks}

\noindent $S$의 기하점과 줄기 함자의 정확한 항목을 연결할 수 있다. $S_\etale$에 있는 층의 지도는 모든 줄기에 있는 동형사상인 경우에만 동형사상이다. 아벨 층의 복합체는 정확합니다 필요충분조건은 복합체는 줄기의 기하점이다. 이는 전체적으로 스킴 $S$의 작은 에탈 사이트에 충분한 점수가 있음을 의미한다. 또한 $S$(추상적 개념)의 작은 에탈 토포스의 임의의 점은 기하점으로 주어지는 것으로 밝혀졌습니다. 따라서 어떤 의미에서 $S$의 작은 에탈 토포스는 기하점과 이웃이라는 관점에서 이해될 수 있다.

\begin{definition}
\label{etale-cohomology-definition-geometric-point}
$S$를 스킴으로 설정한다.
\begin{enumerate}
\item {\it 기하점} $S$는 사상이다.
$\Spec(k) \to S$ 여기서 $k$는 대수적으로 닫혀 있다.
이러한 점은 일반적으로 $\overline{s}$로 표시된다.
작은 케이스 편지. 우리는 스킴을 나타내기 위해 종종 $\overline{s}$를 사용한다.
$\Spec(k)$ 뿐만 아니라 사상도 사용하며 $\kappa(\overline{s})$를 사용한다.
$k$을 나타냅니다.
\item $\overline{s}$가 $s$의 {\it 위에 있다}고 함은
$s \in S$이 $\overline{s}$의 이미지임을 나타냅니다.
\item {\it 에탈 이웃} 의 기하점 $\overline{s}$
$S$는 가환 도식이다.
$$
\xymatrix{
& U \ar[d]^\varphi \\
{\overline{s}} \ar[r]^{\overline{s}} \ar[ur]^{\bar u} & S
}
$$
여기서 $\varphi$는 스킴의 에탈 사상이다.
$(U, \overline{u}) \to (S, \overline{s})$라고 씁니다.
\item {\it 에탈 근방의 사상}
$(U, \overline{u}) \to (U', \overline{u}')$
$S$-사상 $h: U \to U'$이다.
$\overline{u}' = h \circ \overline{u}$와 같습니다.
\end{enumerate}
\end{definition}

\begin{remark} \label{etale-cohomology-remark-etale-between-etale} $U$와 $U'$는 $S$에 대해 에탈이므로, 이들 사이의 모든 $S$-사상도 에탈이다. 명제를 참조하라. \ref{etale-cohomology-proposition-etale-morphisms}. 특히 에탈 동네의 모든 사상은 에탈이다. \end{remark}

\begin{remark}
\label{etale-cohomology-remark-etale-neighbourhoods}
$S$를 스킴으로 하고 $s \in S$를 점으로 둡니다. ~ 안에
사상에 대해 자세히 알아보세요.
정의 \ref{more-morphisms-definition-etale-neighbourhood}
우리는 에탈 이웃 $(U, u) \to (S, s)$의 개념을 정의했다.
$(S, s)$. $\overline{s}$가 $S$의 기하점인 경우
$s$, 그러면 임의의 에탈 이웃 $(U, \overline{u}) \to (S, \overline{s})$
에탈 동네가 생긴다$(U, u)$~의$(S, s)$복용함으로써
$u \in U$는 $U$의 고유 지점이 된다. 즉, $\overline{u}$이다.
$u$ 위에 있다. 반대로, 에탈 이웃이 주어지면 $(U, u)$
$(S, s)$ 잔기 체 확장자 $\kappa(u)/\kappa(s)$
유한 분리 가능합니다(참조
명제 \ref{etale-cohomology-proposition-etale-morphisms})
따라서 우리는 임베딩 $\kappa(u) \subset \kappa(\overline{s})$을 찾을 수 있다.
$\kappa(s)$ 이상. 즉, 기하점을 찾을 수 있다.
$\overline{u}$ 중 $U$가 $u$ 위에 놓여 있어 $(U, \overline{u})$
은 $(S, \overline{s})$의 에탈 동네이다.
우리는 이러한 관찰을 사용하여 두 가지 유형의 유형 사이를 이동한다.
에탈 동네.
\end{remark}

\begin{lemma}
\label{etale-cohomology-lemma-cofinal-etale}
$S$를 스킴으로 두고, $\overline{s}$를 $S$의 기하점으로 둡니다.
에탈 동네의 범주가 공동 필터링된다. 더 정확하게는:
\begin{enumerate}
\item $(U_i, \overline{u}_i)_{i = 1, 2}$를 두 개의 에탈 이웃이라고 하자.
$\overline{s}$~에$S$. 그러면 세 번째 에탈 동네가 존재한다.
$(U, \overline{u})$ 및 사상
$(U, \overline{u}) \to (U_i, \overline{u}_i)$, $i = 1, 2$.
\item $h_1, h_2: (U, \overline{u}) \to (U', \overline{u}')$를 2개라고 하자.
사상 $\overline{s}$의 에탈 동네 사이. 그런 다음 존재한다.
에탈 동네 $(U'', \overline{u}'')$ 및 사상
$h : (U'', \overline{u}'') \to (U, \overline{u})$
이는 $h_1$와 $h_2$를 동일화한다. 즉,
$h_1 \circ h = h_2 \circ h$.
\end{enumerate}
\end{lemma}

\begin{proof}
부품(1)의 경우 올곱 $U = U_1 \times_S U_2$을 고려한다.
에탈 사상이므로 $U_1$과 $U_2$ 모두에 대해 에탈이다.
기본 변경 시 보존된다. 참조
명제 \ref{etale-cohomology-proposition-etale-morphisms}.
지도$\overline{s} \to U$에 의해 정의됨$(\overline{u}_1, \overline{u}_2)$
두 가지 모두에 매핑되는 에탈 이웃의 구조를 제공한다.
$U_1$ 및 $U_2$. 부품(2)에 대해 $U''$를 올곱으로 정의한다.
$$
\xymatrix{
U'' \ar[r] \ar[d] & U \ar[d]^{(h_1, h_2)} \\
U' \ar[r]^-\Delta & U' \times_S U'.
}
$$
$\overline{u}$와 $\overline{u}'$는 $S$와 $\overline{s}$에 동의하므로,
$\overline{u}'' = (\overline{u}, \overline{u}')$는 기하학적이라는 것을 알 수 있습니다
$U''$ 지점. 특히 $U'' \not = \emptyset$.
게다가 $U'$는 $S$에 대해 에탈이므로 올곱도 마찬가지이다.
$U'\times_S U'$ (참조
명제 \ref{etale-cohomology-proposition-etale-morphisms}).
따라서 수직 화살표 $(h_1, h_2)$는 에탈이다.
비고 \ref{etale-cohomology-remark-etale-between-etale} 위.
그러므로 $U''$은 염기 변화에 의해 $U'$에 대해 에탈이고, 따라서
에탈은 $S$에 걸쳐 있습니다(에탈 사상의 구성은 에탈이기 때문입니다).
따라서 $(U'', \overline{u}'')$은 문제에 대한 해결책이다.
\end{proof}

\begin{lemma} \label{etale-cohomology-lemma-geometric-lift-to-cover} $S$를 스킴으로 둡니다. $\overline{s}$를 $S$의 기하점으로 설정한다. $(U, \overline{u})$를 $\overline{s}$의 에탈 동네라 하자. $\mathcal{U} = \{\varphi_i : U_i \to U \}_{i\in I}$를 에탈 피복라고 하자. 그러면 $i \in I$와 $\overline{u}_i : \overline{s} \to U_i$가 존재하므로 $\varphi_i : (U_i, \overline{u}_i) \to (U, \overline{u})$는 에탈 동네의 사상이다. \end{lemma}

\begin{proof}
$U = \bigcup_{i\in I} \varphi_i(U_i)$로서 올곱
$\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$이(가) 비어 있지 않습니다.
일부 $i$의 경우. 그런 다음 데카르트 다이어그램을 살펴보세요.
$$
\xymatrix{
\overline{s} \times_{\overline{u}, U, \varphi_i} U_i
\ar[d]^{\text{pr}_1} \ar[r]_-{\text{pr}_2} & U_i
\ar[d]^{\varphi_i} \\
\Spec(k) = \overline{s} \ar@/^1pc/[u]^\sigma
\ar[r]^-{\overline{u}} & U
}
$$
투영 $\text{pr}_1$은 에탈 사상의 기본 변경이므로
에탈이야, 봐
명제 \ref{etale-cohomology-proposition-etale-morphisms}.
따라서 $\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$
는 $k$의 유한 분리 가능한 확장의 분리된 결합이다.
명제 \ref{etale-cohomology-proposition-etale-morphisms}. 여기
$\overline{s} = \Spec(k)$. 그러나 $k$은 대수적으로 닫혀 있으므로 모두
이러한 확장은 사소하며 절 $\sigma$
$\text{pr}_1$. 구성
$\text{pr}_2 \circ \sigma$는 $\overline{u}$과 호환되는 지도를 제공한다.
\end{proof}

\begin{definition}
\label{etale-cohomology-definition-stalk}
$S$를 스킴으로 설정한다.
$\mathcal{F}$를 $S_\etale$에서 전층으로 설정한다.
$\overline{s}$를 $S$의 기하점으로 설정한다.
그만큼{\it 줄기}~의$\mathcal{F}$~에$\overline{s}$~이다
$$
\mathcal{F}_{\overline{s}}
=
\colim_{(U, \overline{u})} \mathcal{F}(U)
$$
여기서 $(U, \overline{u})$는 에탈 전체에 걸쳐 실행된다.
인근 지역$\overline{s}$~에$S$.
\end{definition}

\noindent
보조정리 \ref{etale-cohomology-lemma-cofinal-etale}에 의해 이 여극한은 필터링되었다.
지수 범주, 즉 에탈 지역의 범주와 반대이다.
즉, $\mathcal{F}_{\overline{s}}$의 요소는 다음과 같습니다.
트리플 $(U, \overline{u}, \sigma)$로 생각된다.
$\sigma \in \mathcal{F}(U)$. 트리플 2개
$(U, \overline{u}, \sigma)$, $(U', \overline{u}', \sigma')$
세 번째 요소가 있는 경우 줄기의 동일한 요소를 정의한다.
에탈의 에탈 동네 $(U'', \overline{u}'')$와 사상
동네 $h : (U'', \overline{u}'') \to (U, \overline{u})$,
$h' : (U'', \overline{u}'') \to (U', \overline{u}')$ 이렇게
$h^*\sigma = (h')^*\sigma'$~에$\mathcal{F}(U'')$. 보다
범주론, 절 \ref{categories-section-directed-colimits}.

\begin{lemma}
\label{etale-cohomology-lemma-stalk-gives-point}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
다음 함자를 생각하자.
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{이고 }(U, \overline{u})
\text{가 }\overline{s}\text{의 에탈 근방인 것}\}.
\end{align*}
여기서 $|U_{\overline{s}}|$는 기하적 올의 바탕 집합을 나타낸다.
그러면 $u$는 사이트 $S_\etale$의 점 $p$를 정의한다
(사이트 장의 정의 \ref{sites-definition-point}).
또한 이에 대응하는 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$
(사이트 장의 식 \ref{sites-equation-stalk})는 위에서 정의한 함자
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$와 같다.
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}의 증명에서,
스킴 $U_{\overline{s}}$가 $\overline{s}$와 동형인 스킴들의 서로소 합임을 보았다.
따라서 $|U_{\overline{s}}|$를 $\overline{s}$ 위에 놓인 $U$의 기하점들의
집합, 즉 정의 \ref{etale-cohomology-definition-geometric-point}의 도식에 들어가는 사상
$\overline{u} : \overline{s} \to U$들의 모음으로 생각할 수도 있다.
이로부터 $u(S)$가 한 원소 집합이고, $U \to V$와 $W \to V$가
$S_\etale$의 사상이면
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$임을 알 수 있다.
또한 $S_\etale$의 피복 $\{U_i \to U\}_{i \in I}$가 주어지면,
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}에 의해
$\coprod u(U_i) \to u(U)$는 전사이다.
따라서 사이트 장의 명제 \ref{sites-proposition-point-limits}를 적용할 수 있고,
$p$는 사이트 $S_\etale$의 점이다.
마지막으로, 함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$는
사이트 장의 식 \ref{sites-equation-stalk}에서 $p$에 대응시킨 함자
$\mathcal{F} \mapsto \mathcal{F}_p$와 정확히 같은 여극한으로 주어진다.
이로써 마지막 주장도 증명된다.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-map-stalks}
$S$를 스킴으로 두고 $\overline{s} : \Spec(k) \to S$로 설정한다.
그리고 $\overline{s}' : \Spec(k') \to S$는 2개의 기하점이어야 한다.
$S$. {\it 사상 $a : \overline{s} \to \overline{s}'$ 의 기하점}
단순히 사상 $a : \Spec(k) \to \Spec(k')$이다.
$\overline{s}' \circ a = \overline{s}$. 이러한 사상이 주어지면 우리는 다음을 얻습니다.
$\overline{s}'$의 에탈 동네의 범주에서 함자
규칙에 따라 $\overline{s}$의 에탈 동네의 범주에
$(U, \overline{u}') \mapsto (U, \overline{u}' \circ a)$. 그러므로 우리는 얻는다
표준 지도
$$
\mathcal{F}_{\overline{s}'}
=
\colim_{(U, \overline{u}')} \mathcal{F}(U)
\longrightarrow
\colim_{(U, \overline{u})} \mathcal{F}(U)
=
\mathcal{F}_{\overline{s}}
$$
범주, 보조정리 \ref{categories-lemma-functorial-colimit}에서. 사용하여
줄기 요소에 대한 설명을 삼중으로 표현하면 다음 요소가 매핑된다.
$\mathcal{F}_{\overline{s}'}$ 트리플로 표현
$(U, \overline{u}', \sigma)$를 $\mathcal{F}_{\overline{s}}$의 요소로
트리플 $(U, \overline{u}' \circ a, \sigma)$로 표현된다.
위의 함자는 분명히 동등하므로 우리는 다음과 같이 결론을 내립니다.
표준 맵은 줄기 함자의 동형사상이다.

\medskip\noindent
$a$에 해당하는 줄기의 맵이 있는지 확인하겠습니다.
올바른 방향으로. 위의 의미는 다음과 같습니다.
사이트, 정의 \ref{sites-definition-morphism-points},
저것$a$정의하다사상 $a : p \to p'$포인트 사이$p, p'$~의
그만큼사이트 $S_\etale$관련된$\overline{s}, \overline{s}'$~에 의해
보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}. 보다 일반적인 사상
포인트 ($S$ 포인트의 특수화에 해당)
나중에 설명하고 동형사상이 아닌 내용은 절을 참조하라.
\ref{etale-cohomology-section-specialization}.
\end{remark}


```

### 수정 번역

```tex
\section{근방, 줄기와 점}
\label{etale-cohomology-section-stalks}

\noindent
$S$의 임의의 기하점에 완전한 줄기 함자를 대응시킬 수 있다.
$S_\etale$ 위의 층 사상이 동형사상일 필요충분조건은 이 모든 줄기에서 동형사상을 유도하는 것이다.
아벨 층의 복합체가 완전할 필요충분조건은 모든 기하점에서 줄기들의 복합체가 완전한 것이다.
이를 종합하면 스킴 $S$의 작은 에탈 사이트가 충분한 점을 갖는다는 뜻이다.
또한 $S$의 작은 에탈 토포스의 임의의 점(이는 추상적인 개념이다)은 기하점으로 주어진다는 사실도 성립한다.
따라서 어떤 의미에서는 $S$의 작은 에탈 토포스를 기하점과 근방으로 이해할 수 있다.

\begin{definition}
\label{etale-cohomology-definition-geometric-point}
$S$를 스킴이라 하자.
\begin{enumerate}
\item $S$의 {\it 기하점}이란 대수적으로 닫힌 체 $k$에 대한 사상 $\Spec(k) \to S$이다.
이러한 점은 보통 $\overline{s}$처럼 소문자 위에 윗줄을 그어 나타낸다.
흔히 $\overline{s}$는 그 사상뿐 아니라 스킴 $\Spec(k)$도 나타내며,
$\kappa(\overline{s})$는 $k$를 나타낸다.
\item $\overline{s}$가 $s$ {\it 위에 놓인다}는 것은 $s \in S$가 $\overline{s}$의 상이라는 뜻이다.
\item $S$의 기하점 $\overline{s}$의 {\it 에탈 근방}이란 다음과 같은 가환그림이다.
$$
\xymatrix{
& U \ar[d]^\varphi \\
{\overline{s}} \ar[r]^{\overline{s}} \ar[ur]^{\bar u} & S
}
$$
여기서 $\varphi$는 스킴의 에탈 사상이다.
이를 $(U, \overline{u}) \to (S, \overline{s})$로 쓴다.
\item {\it 에탈 근방의 사상} $(U, \overline{u}) \to (U', \overline{u}')$이란
$\overline{u}' = h \circ \overline{u}$를 만족하는 $S$-사상 $h: U \to U'$이다.
\end{enumerate}
\end{definition}

\begin{remark}
\label{etale-cohomology-remark-etale-between-etale}
$U$와 $U'$가 $S$ 위에서 에탈이므로, 그 사이의 모든 $S$-사상도 에탈이다.
명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라.
특히 에탈 근방 사이의 모든 사상은 에탈이다.
\end{remark}

\begin{remark}
\label{etale-cohomology-remark-etale-neighbourhoods}
$S$를 스킴이라 하고 $s \in S$를 점이라 하자.
사상에 관한 추가 결과 장의 정의 \ref{more-morphisms-definition-etale-neighbourhood}에서
$(S, s)$의 에탈 근방 $(U, u) \to (S, s)$을 정의했다.
$\overline{s}$가 $s$ 위에 놓인 $S$의 기하점이면,
임의의 에탈 근방 $(U, \overline{u}) \to (S, \overline{s})$으로부터
$(S, s)$의 에탈 근방 $(U, u)$를 얻는다.
이를 위해 $u \in U$를 $\overline{u}$가 그 위에 놓이는 $U$의 유일한 점 $u$로 잡으면 된다.
반대로 $(S, s)$의 에탈 근방 $(U, u)$가 주어지면,
잉여체 확대 $\kappa(u)/\kappa(s)$는 유한 분리 확대이다
(명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라).
따라서 $\kappa(s)$ 위의 매장 $\kappa(u) \subset \kappa(\overline{s})$을 찾을 수 있다.
다시 말해, $u$ 위에 놓인 $U$의 기하점 $\overline{u}$를 골라
$(U, \overline{u})$가 $(S, \overline{s})$의 에탈 근방이 되게 할 수 있다.
이 관찰을 이용하여 두 종류의 에탈 근방 사이를 오갈 것이다.
\end{remark}

\begin{lemma}
\label{etale-cohomology-lemma-cofinal-etale}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
에탈 근방들의 범주는 쌍대 필터 범주이다. 더 정확히는 다음이 성립한다.
\begin{enumerate}
\item $(U_i, \overline{u}_i)_{i = 1, 2}$가 $S$ 안의 $\overline{s}$의 두 에탈 근방이면,
세 번째 에탈 근방 $(U, \overline{u})$와 사상
$(U, \overline{u}) \to (U_i, \overline{u}_i)$, $i = 1, 2$가 존재한다.
\item $h_1, h_2: (U, \overline{u}) \to (U', \overline{u}')$가
$\overline{s}$의 에탈 근방 사이의 두 사상이면, 에탈 근방 $(U'', \overline{u}'')$와 사상
$h : (U'', \overline{u}'') \to (U, \overline{u})$가 존재하여 $h_1$과 $h_2$를 같게 만든다.
즉, $h_1 \circ h = h_2 \circ h$이다.
\end{enumerate}
\end{lemma}

\begin{proof}
(1)을 위해 올곱 $U = U_1 \times_S U_2$를 생각하자.
에탈 사상은 밑변환으로 보존되므로 이 올곱은 $U_1$과 $U_2$ 양쪽 위에서 에탈이다.
명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라.
$(\overline{u}_1, \overline{u}_2)$로 정의되는 사상 $\overline{s} \to U$는
이 올곱에 $U_1$과 $U_2$ 양쪽으로 가는 에탈 근방의 구조를 준다.
(2)를 위해 $U''$를 다음 올곱으로 정의하자.
$$
\xymatrix{
U'' \ar[r] \ar[d] & U \ar[d]^{(h_1, h_2)} \\
U' \ar[r]^-\Delta & U' \times_S U'.
}
$$
$\overline{u}$와 $\overline{u}'$는 $S$ 위에서 $\overline{s}$와 일치하므로,
$\overline{u}'' = (\overline{u}, \overline{u}')$는 $U''$의 기하점이다.
특히 $U'' \not = \emptyset$이다.
또한 $U'$가 $S$ 위에서 에탈이므로 올곱 $U'\times_S U'$도 에탈이다
(명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라).
따라서 위의 비고 \ref{etale-cohomology-remark-etale-between-etale}에 의해 수직 화살표 $(h_1, h_2)$는 에탈이다.
밑변환에 의해 $U''$는 $U'$ 위에서 에탈이며,
에탈 사상의 합성은 에탈이므로 $S$ 위에서도 에탈이다.
따라서 $(U'', \overline{u}'')$가 원하는 근방이다.
\end{proof}

\begin{lemma}
\label{etale-cohomology-lemma-geometric-lift-to-cover}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
$(U, \overline{u})$를 $\overline{s}$의 에탈 근방이라 하고,
$\mathcal{U} = \{\varphi_i : U_i \to U \}_{i\in I}$를 에탈 피복이라 하자.
그러면 $i \in I$와 $\overline{u}_i : \overline{s} \to U_i$가 존재하여
$\varphi_i : (U_i, \overline{u}_i) \to (U, \overline{u})$가 에탈 근방의 사상이 된다.
\end{lemma}

\begin{proof}
$U = \bigcup_{i\in I} \varphi_i(U_i)$이므로 어떤 $i$에 대해 올곱
$\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$가 비어 있지 않다.
다음 데카르트 그림을 보자.
$$
\xymatrix{
\overline{s} \times_{\overline{u}, U, \varphi_i} U_i
\ar[d]^{\text{pr}_1} \ar[r]_-{\text{pr}_2} & U_i
\ar[d]^{\varphi_i} \\
\Spec(k) = \overline{s} \ar@/^1pc/[u]^\sigma
\ar[r]^-{\overline{u}} & U
}
$$
사영 $\text{pr}_1$은 에탈 사상의 밑변환이므로 에탈이다.
명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라.
따라서 명제 \ref{etale-cohomology-proposition-etale-morphisms}에 의해
$\overline{s} \times_{\overline{u}, U, \varphi_i} U_i$는 $k$의 유한 분리 확대들의 서로소 합이다.
여기서 $\overline{s} = \Spec(k)$이다.
그런데 $k$가 대수적으로 닫혀 있으므로 이 확대들은 모두 자명하며,
$\text{pr}_1$의 절단 $\sigma$가 존재한다.
합성 $\text{pr}_2 \circ \sigma$는 $\overline{u}$와 호환되는 사상을 준다.
\end{proof}

\begin{definition}
\label{etale-cohomology-definition-stalk}
$S$를 스킴이라 하고 $\mathcal{F}$를 $S_\etale$ 위의 전층이라 하자.
$\overline{s}$를 $S$의 기하점이라 하자.
$\overline{s}$에서의 $\mathcal{F}$의 {\it 줄기}를 다음과 같이 정의한다.
$$
\mathcal{F}_{\overline{s}}
=
\colim_{(U, \overline{u})} \mathcal{F}(U)
$$
여기서 $(U, \overline{u})$는 $S$ 안의 $\overline{s}$의 모든 에탈 근방을 돈다.
\end{definition}

\noindent
보조정리 \ref{etale-cohomology-lemma-cofinal-etale}에 의해 이 여극한의 첨자 범주는 필터 범주이며,
구체적으로 에탈 근방들의 범주의 반대 범주이다.
즉, $\mathcal{F}_{\overline{s}}$의 원소는 $\sigma \in \mathcal{F}(U)$인
세쌍 $(U, \overline{u}, \sigma)$로 생각할 수 있다.
두 세쌍 $(U, \overline{u}, \sigma)$, $(U', \overline{u}', \sigma')$는
세 번째 에탈 근방 $(U'', \overline{u}'')$와 에탈 근방의 사상
$h : (U'', \overline{u}'') \to (U, \overline{u})$,
$h' : (U'', \overline{u}'') \to (U', \overline{u}')$가 존재하여
$\mathcal{F}(U'')$에서 $h^*\sigma = (h')^*\sigma'$이면 줄기의 같은 원소를 정의한다.
범주론 장의 절 \ref{categories-section-directed-colimits}를 보라.

\begin{lemma}
\label{etale-cohomology-lemma-stalk-gives-point}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
다음 함자를 생각하자.
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{이고 }(U, \overline{u})
\text{가 }\overline{s}\text{의 에탈 근방인 것}\}.
\end{align*}
여기서 $|U_{\overline{s}}|$는 기하적 올의 바탕 집합을 나타낸다.
그러면 $u$는 사이트 $S_\etale$의 점 $p$를 정의한다
(사이트 장의 정의 \ref{sites-definition-point}).
또한 이에 대응하는 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$
(사이트 장의 식 \ref{sites-equation-stalk})는 위에서 정의한 함자
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$와 같다.
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}의 증명에서,
스킴 $U_{\overline{s}}$가 $\overline{s}$와 동형인 스킴들의 서로소 합임을 보았다.
따라서 $|U_{\overline{s}}|$를 $\overline{s}$ 위에 놓인 $U$의 기하점들의
집합, 즉 정의 \ref{etale-cohomology-definition-geometric-point}의 도식에 들어가는 사상
$\overline{u} : \overline{s} \to U$들의 모음으로 생각할 수도 있다.
이로부터 $u(S)$가 한 원소 집합이고, $U \to V$와 $W \to V$가
$S_\etale$의 사상이면
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$임을 알 수 있다.
또한 $S_\etale$의 피복 $\{U_i \to U\}_{i \in I}$가 주어지면,
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}에 의해
$\coprod u(U_i) \to u(U)$는 전사이다.
따라서 사이트 장의 명제 \ref{sites-proposition-point-limits}를 적용할 수 있고,
$p$는 사이트 $S_\etale$의 점이다.
마지막으로, 함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$는
사이트 장의 식 \ref{sites-equation-stalk}에서 $p$에 대응시킨 함자
$\mathcal{F} \mapsto \mathcal{F}_p$와 정확히 같은 여극한으로 주어진다.
이로써 마지막 주장도 증명된다.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-map-stalks}
$S$를 스킴이라 하고 $\overline{s} : \Spec(k) \to S$와
$\overline{s}' : \Spec(k') \to S$를 $S$의 두 기하점이라 하자.
{\it 기하점의 사상 $a : \overline{s} \to \overline{s}'$}이란
$\overline{s}' \circ a = \overline{s}$를 만족하는 사상 $a : \Spec(k) \to \Spec(k')$이다.
이러한 사상이 주어지면, 규칙 $(U, \overline{u}') \mapsto (U, \overline{u}' \circ a)$에 따라
$\overline{s}'$의 에탈 근방들의 범주에서 $\overline{s}$의 에탈 근방들의 범주로 가는 함자를 얻는다.
따라서 범주론 장의 보조정리 \ref{categories-lemma-functorial-colimit}로부터 다음 표준 사상을 얻는다.
$$
\mathcal{F}_{\overline{s}'}
=
\colim_{(U, \overline{u}')} \mathcal{F}(U)
\longrightarrow
\colim_{(U, \overline{u})} \mathcal{F}(U)
=
\mathcal{F}_{\overline{s}}
$$
줄기의 원소를 세쌍으로 나타내는 설명에 따르면, 이 사상은 세쌍 $(U, \overline{u}', \sigma)$로 표현되는
$\mathcal{F}_{\overline{s}'}$의 원소를 세쌍 $(U, \overline{u}' \circ a, \sigma)$로 표현되는
$\mathcal{F}_{\overline{s}}$의 원소로 보낸다.
위의 함자는 명백히 범주의 동치이므로, 이 표준 사상은 줄기 함자들의 동형사상이다.

\medskip\noindent
$a$에 대응하는 줄기 사상의 방향을 확인하자.
사이트 장의 정의 \ref{sites-definition-morphism-points}에 따르면, 위의 설명은
$a$가 보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}에 의해 $\overline{s}, \overline{s}'$에 대응하는
사이트 $S_\etale$의 점 $p, p'$ 사이의 사상 $a : p \to p'$를 정의한다는 뜻이다.
점들 사이에는 더 일반적인 사상도 있다. 이는 $S$의 점들의 특수화에 대응하며 동형사상이 아니다.
이러한 사상은 뒤에서 설명한다. 절 \ref{etale-cohomology-section-specialization}을 보라.
\end{remark}



```

### 원문의 표기와 구별할 사항

- 유한 분리 체 확대들의 서로소 합이라고 표현한 원문의 축약을 유지한다. 체의 스펙트럼이라는 말을 원문 보정인 것처럼 삽입하지 않는다.
- 두 종류의 에탈 근방을 연결하는 원문을 그대로 옮긴다. 참조한 다른 정의에 관한 수학적 평가를 이유로 해당 문장을 바꾸지 않는다.
- 기하점의 사상에서 얻은 근방 함자가 명백히 동치라는 원문의 주장은 그대로 두며 새로운 증명을 덧붙이지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-325

원문 표현: `stalk functor which is exact`

선택한 번역: `완전한 줄기 함자`

정확한 항목이라는 오역을 제거한다. 함자의 완전성과 모든 기하점에서의 완전성 판정을 별개 문장으로 보존한다.

이전 표현과의 비교: `정확한 항목`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 줄기라는 전문어의 외부 학술적 입증은 이번 검색에서 확보하지 못했다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-326

원문 표현: `has enough points`

선택한 번역: `충분한 점을 갖는다는 뜻이다`

점수를 센다는 뜻이 아니다. 층의 동형성과 아벨 층 복합체의 완전성을 줄기에서 판정한다는 앞선 두 조건에 연결한다.

이전 표현과의 비교: `충분한 점수`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 원문 자체의 다음 두 문장이 의미와 범위를 규정한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-327

원문 표현: `an abstract notion`

선택한 번역: `이는 추상적인 개념이다`

토포스의 점이라는 추상적 개념을 스킴의 통상적인 점과 구별한다.

이전 표현과의 비교: `의미가 분리된 괄호`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 기하점에서 얻어지는 점과 추상적 점의 구별을 보존했다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-328

원문 표현: `by an overlined small case letter`

선택한 번역: `소문자 위에 윗줄을 그어`

작은 케이스 편지는 소문자라는 표기 설명을 잃은 오역이다. 기하점이 스킴과 사상 둘 다를 나타내는 관례도 모두 남긴다.

이전 표현과의 비교: `작은 케이스 편지`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 직접적인 문장 의미와 표시된 수학 기호에 근거한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-329

원문 표현: `lies over`

선택한 번역: `위에 놓인다`

상으로 가는 점이라는 정의를 보존한다. 대소관계로 읽히지 않게 바로 뒤의 정의와 연결한다.

이전 표현과의 비교: `일상어 위에 있다만 단독 사용`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 정의가 있으므로 방향은 원문에서 확정된다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-330

원문 표현: `An {\it \'etale neighborhood}`

선택한 번역: `에탈 근방`

KMS neighborhood 항목은 근방을 제시한다. 동네와 이웃의 혼용을 제거한다. 에탈이라는 한정과 가환그림을 함께 보존한다.

이전 표현과의 비교: `동네 / 이웃`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: KMS는 근방의 어휘 전거이며 에탈 근방 전체 정의의 한국어 전거는 아니다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-331

원문 표현: `residue field extension`

선택한 번역: `잉여체 확대`

잔기 체 확장자는 파일 확장자처럼 읽힌다. 유한 분리 확대와 밑체 위 매장의 관계를 완전한 문장으로 복원한다.

이전 표현과의 비교: `잔기 체 확장자`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: KMS residue field 검색은 빈 결과였다. 잉여체는 문맥상 선택이며 이번 단계의 독립적인 한국어 용례 입증은 미완료이다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-332

원문 표현: `is cofiltered`

선택한 번역: `쌍대 필터 범주이다`

바로 뒤 두 조건은 두 대상에 들어가는 공통 대상과 평행 사상을 전합성으로 같게 하는 조건이다. 여극한을 취할 때에는 반대 범주가 필터 범주라는 후속 문장과 구별한다.

이전 표현과의 비교: `공동 필터링된다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: KMS cofiltered 검색은 빈 결과였다. 의미를 드러내는 쌍대 필터라는 provisional 용어와 두 명시적 조건을 함께 쓴다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-333

원문 표현: `preserved under base change`

선택한 번역: `밑변환으로 보존되므로`

염기 변화는 화학적 일반어이다. 사상에 대한 밑변환과 이어지는 합성을 수학적 연산으로 명확히 옮긴다.

이전 표현과의 비교: `염기 변화`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 외부 한국어 전문 문장 입증은 미완료이나 올곱 그림과 원문 명제가 연산을 고정한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-334

원문 표현: `which equalizes`

선택한 번역: `같게 만든다`

두 사상 자체가 같은 것이 아니라 주어진 사상과 전합성한 뒤 같아진다는 조건을 수식과 함께 남긴다.

이전 표현과의 비교: `동일화한다만 단독 사용`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 바로 뒤 합성 등식이 방향을 입증한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-335

원문 표현: `there exists a section`

선택한 번역: `절단`

문서의 절이 아니다. 사영의 절단을 고른 뒤 둘째 사영과 합성하는 논증을 복원한다.

이전 표현과의 비교: `절`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 기존에 실제 읽은 KMS global section의 절단 용례는 제한된 어휘 근거이고 여기서는 사상의 오른쪽 역이라는 문맥으로 결정한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-336

원문 표현: `over a filtered index category`

선택한 번역: `첨자 범주는 필터 범주이며`

지수 범주가 아니라 여극한의 첨자 범주이다. 근방 범주와 그 반대 범주의 방향을 혼동하지 않는다.

이전 표현과의 비교: `필터링되었다 / 지수 범주`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 반대 범주라는 원문의 설명을 그대로 포함한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-337

원문 표현: `Two triples`

선택한 번역: `두 세쌍`

공통 세분 근방 위에서 두 절단이 같아지면 같은 줄기 원소를 정의한다는 조건을 복원한다. 임의의 두 세쌍이 같다고 말하지 않는다.

이전 표현과의 비교: `세 번째 요소가 있는 경우`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 표시된 h와 h-prime의 방향 및 당김 등식으로 의미를 고정한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-338

원문 표현: `a canonical map`

선택한 번역: `표준 사상을 얻는다`

지도라는 일상어를 사상으로 바꾼다. 프라임이 있는 줄기에서 없는 줄기로 가는 방향을 유지한다.

이전 표현과의 비교: `표준 지도`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 도표의 화살표 방향과 세쌍에 대한 작용을 함께 확인했다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-339

원문 표현: `clearly an equivalence`

선택한 번역: `명백히 범주의 동치이므로`

기하점에서 유도한 근방 범주의 함자는 동치라는 주장이다. 단순한 동등함이나 줄기 집합의 동일성으로 바꾸지 않는다.

이전 표현과의 비교: `분명히 동등`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 원문의 명백하다는 주장 이상으로 증명 완료를 주장하지 않는다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-340

원문 표현: `pointing in the correct direction`

선택한 번역: `줄기 사상의 방향을 확인하자`

기하점의 사상, 줄기 함자 사이의 반대 방향 자연사상, 사이트 점 사이의 사상을 구별한다.

이전 표현과의 비교: `올바른 방향으로라는 끊긴 문장`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: 세 방향을 설명하는 원문의 전체 두 단락을 보존한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-341

원문 표현: `specializations of points`

선택한 번역: `점들의 특수화`

보다 일반적인 점의 사상을 기하점의 사상과 동일시하지 않는다. 후자의 줄기 사상은 동형이지만 여기서 말하는 전자는 동형이 아니라는 원문의 대비를 남긴다.

이전 표현과의 비교: `포인트의 특수화라는 문장 조각`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH18_CONSULTED_CANON.json)

근거의 한계: KMS specialization 검색은 빈 결과였다. 후속 절에 정의될 전문어로 잠정 보존한다.

원문 의미와 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.


