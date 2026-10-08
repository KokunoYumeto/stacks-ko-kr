[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-062

`lemma-stalk-exact`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3455)

줄기 함자의 완전성, 줄기에 의한 단사·전사·완전성 판정, 큰 사이트의 점, 모든 작은 에탈 토포스의 점을 기하점으로 표현하는 전체 증명을 복원한다.

### 공식 원문

```tex
\begin{lemma}
\label{lemma-stalk-exact}
Let $S$ be a scheme. Let $\overline{s}$ be a geometric point of $S$.
\begin{enumerate}
\item The stalk functor
$\textit{PAb}(S_\etale) \to \textit{Ab}$,
$\mathcal{F}  \mapsto  \mathcal{F}_{\overline{s}}$
is exact.
\item We have $(\mathcal{F}^\#)_{\overline{s}} = \mathcal{F}_{\overline{s}}$
for any presheaf of sets $\mathcal{F}$ on $S_\etale$.
\item The functor
$\textit{Ab}(S_\etale) \to \textit{Ab}$,
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$ is exact.
\item Similarly the functors
$\textit{PSh}(S_\etale) \to \textit{Sets}$ and
$\Sh(S_\etale) \to \textit{Sets}$ given by the stalk functor
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$ are exact (see
Categories, Definition \ref{categories-definition-exact})
and commute with arbitrary colimits.
\end{enumerate}
\end{lemma}

\begin{proof}
Before we indicate how to prove this by direct arguments
we note that the result follows from the general material in
Modules on Sites, Section \ref{sites-modules-section-stalks}.
This is true because $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
comes from a point of the small \'etale site of $S$, see
Lemma \ref{lemma-stalk-gives-point}.
We will only give a direct proof of (1), (2) and (3), and omit
a direct proof of (4).

\medskip\noindent
Exactness as a functor on $\textit{PAb}(S_\etale)$ is formal from the
fact that directed colimits commute with all colimits and with finite
limits. The identification of the stalks in (2) is via the map
$$
\kappa :
\mathcal{F}_{\overline{s}}
\longrightarrow
(\mathcal{F}^\#)_{\overline{s}}
$$
induced by the natural morphism $\mathcal{F}\to \mathcal{F}^\#$, see
Theorem \ref{theorem-sheafification}.
We claim that this map is an isomorphism of abelian groups. We will show
injectivity and omit the proof of surjectivity.

\medskip\noindent
Let $\sigma\in \mathcal{F}_{\overline{s}}$.
There exists an \'etale neighborhood
$(U, \overline{u})\to (S, \overline{s})$ such that $\sigma$ is the image of some
section $s \in \mathcal{F}(U)$. If $\kappa(\sigma) = 0$ in
$(\mathcal{F}^\#)_{\overline{s}}$ then there exists a morphism of \'etale
neighborhoods $(U', \overline{u}')\to (U, \overline{u})$ such that
$s|_{U'}$ is zero in $\mathcal{F}^\#(U')$. It follows there
exists an \'etale covering
$\{U_i'\to U'\}_{i\in I}$ such that $s|_{U_i'}=0$ in
$\mathcal{F}(U_i')$ for all $i$. By Lemma \ref{lemma-geometric-lift-to-cover}
there exist $i \in I$ and a morphism
$\overline{u}_i': \overline{s} \to U_i'$ such that
$(U_i', \overline{u}_i') \to (U', \overline{u}')\to (U, \overline{u})$
are morphisms of \'etale neighborhoods. Hence $\sigma = 0$
since $(U_i', \overline{u}_i') \to (U, \overline{u})$
is a morphism of \'etale neighbourhoods such that
we have $s|_{U'_i}=0$. This proves $\kappa$ is injective.

\medskip\noindent
To show that the functor $\textit{Ab}(S_\etale) \to \textit{Ab}$ is
exact, consider any short exact sequence in $\textit{Ab}(S_\etale)$:
$
0\to \mathcal{F}\to \mathcal{G}\to \mathcal H \to 0.
$
This gives us the exact sequence of presheaves
$$
0 \to \mathcal{F} \to \mathcal{G} \to \mathcal H \to
\mathcal H/^p\mathcal{G} \to 0,
$$
where $/^p$ denotes the quotient in $\textit{PAb}(S_\etale)$.
Taking stalks at
$\overline{s}$, we see that $(\mathcal H /^p\mathcal{G})_{\bar{s}} =
(\mathcal H /\mathcal{G})_{\bar{s}} = 0$, since the sheafification of
$\mathcal H/^p\mathcal{G}$ is $0$.
Therefore,
$$
0\to \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}} \to
\mathcal{H}_{\overline{s}} \to 0 = (\mathcal H/^p\mathcal{G})_{\overline{s}}
$$
is exact, since taking stalks is exact as a functor from presheaves.
\end{proof}

\begin{theorem}
\label{theorem-exactness-stalks}
Let $S$ be a scheme.
A map $a : \mathcal{F} \to \mathcal{G}$ of sheaves of sets is injective
(resp.\ surjective) if and only if the map on stalks
$a_{\overline{s}} : \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$
is injective (resp.\ surjective) for all geometric points of $S$.
A sequence of abelian sheaves on $S_\etale$ is exact
if and only if it is exact on all stalks at geometric points of $S$.
\end{theorem}

\begin{proof}
The necessity of exactness on stalks follows from
Lemma \ref{lemma-stalk-exact}.
For the converse, it suffices to show that a map of sheaves is surjective
(respectively injective) if and only if it is surjective (respectively
injective) on all stalks. We prove this in the case of surjectivity, and omit
the proof in the case of injectivity.

\medskip\noindent
Let $\alpha : \mathcal{F} \to \mathcal{G}$ be a map of sheaves such
that $\mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$
is surjective for all geometric points. Fix
$U \in \Ob(S_\etale)$
and $s \in \mathcal{G}(U)$. For every $u \in U$ choose some
$\overline{u} \to U$ lying over $u$ and an \'etale neighborhood
$(V_u , \overline{v}_u) \to (U, \overline{u})$ such that
$s|_{V_u} = \alpha(s_{V_u})$ for some
$s_{V_u} \in \mathcal{F}(V_u)$.
This is possible since $\alpha$ is surjective on
stalks. Then $\{V_u \to U\}_{u \in U}$
is an \'etale covering on which the restrictions of $s$
are in the image of the map $\alpha$.
Thus, $\alpha$ is surjective, see
Sites, Section \ref{sites-section-sheaves-injective}.
\end{proof}

\begin{remarks}
\label{remarks-enough-points}
On points of the geometric sites.
\begin{enumerate}
\item Theorem \ref{theorem-exactness-stalks} says that the family of points
of $S_\etale$ given by the geometric points of $S$
(Lemma \ref{lemma-stalk-gives-point}) is conservative, see
Sites, Definition \ref{sites-definition-enough-points}.
In particular $S_\etale$ has enough points.
\item Suppose $\mathcal{F}$ is a sheaf on the big \'etale site
\label{item-stalks-big}
of $S$. Let $T \to S$ be an object of the big \'etale site of $S$,
and let $\overline{t}$ be a geometric point of $T$. Then we define
$\mathcal{F}_{\overline{t}}$ as the stalk
of the restriction $\mathcal{F}|_{T_\etale}$ of $\mathcal{F}$
to the small \'etale site of $T$. In other words, we can define
the stalk of $\mathcal{F}$ at any geometric point of any
scheme $T/S \in \Ob((\Sch/S)_\etale)$.
\item The big \'etale site of $S$ also has enough points, by
considering all geometric points of all objects of this site, see
(\ref{item-stalks-big}).
\end{enumerate}
\end{remarks}

\noindent
The following lemma should be skipped on a first reading.

\begin{lemma}
\label{lemma-points-small-etale-site}
Let $S$ be a scheme.
\begin{enumerate}
\item Let $p$ be a point of the small \'etale site
$S_\etale$ of $S$ given by a functor
$u : S_\etale \to \textit{Sets}$.
Then there exists a geometric point $\overline{s}$ of $S$ such that
$p$ is isomorphic to the point of $S_\etale$ associated to
$\overline{s}$ in
Lemma \ref{lemma-stalk-gives-point}.
\item Let $p : \Sh(pt) \to \Sh(S_\etale)$ be a point
of the small \'etale topos of $S$. Then $p$ comes from a geometric point
of $S$, i.e., the stalk functor $\mathcal{F} \mapsto \mathcal{F}_p$
is isomorphic to a stalk functor as defined in
Definition \ref{definition-stalk}.
\end{enumerate}
\end{lemma}

\begin{proof}
By
Sites, Lemma \ref{sites-lemma-point-site-topos}
there is a one to one correspondence between points of the site and points
of the associated topos, hence it suffices to prove (1).
By
Sites, Proposition \ref{sites-proposition-point-limits}
the functor $u$ has the following properties:
(a) $u(S) = \{*\}$, (b) $u(U \times_V W) = u(U) \times_{u(V)} u(W)$, and
(c) if $\{U_i \to U\}$ is an \'etale covering, then
$\coprod u(U_i) \to u(U)$ is surjective.
In particular, if $U' \subset U$ is an open subscheme,
then $u(U') \subset u(U)$. Moreover, by
Sites, Lemma \ref{sites-lemma-point-site-topos}
we can write $u(U) = p^{-1}(h_U^\#)$, in other words $u(U)$ is the
stalk of the representable sheaf $h_U$. If
$U = V \amalg W$, then we see that $h_U = (h_V \amalg h_W)^\#$ and we get
$u(U) = u(V) \amalg u(W)$ since $p^{-1}$ is exact.

\medskip\noindent
Consider the restriction of $u$ to $S_{Zar}$. By
Sites, Examples \ref{sites-example-point-topological} and
\ref{sites-example-point-topology}
there exists a unique point $s \in S$ such that for $S' \subset S$ open we
have $u(S') = \{*\}$ if $s \in S'$ and $u(S') = \emptyset$ if $s \not \in S'$.
Note that if $\varphi : U \to S$ is an object of $S_\etale$ then
$\varphi(U) \subset S$ is open (see
Proposition \ref{proposition-etale-morphisms})
and $\{U \to \varphi(U)\}$ is an \'etale covering. Hence we conclude that
$u(U) = \emptyset \Leftrightarrow s \not \in \varphi(U)$.

\medskip\noindent
Pick a geometric point $\overline{s} : \overline{s} \to S$ lying over $s$, see
Definition \ref{definition-geometric-point}
for customary abuse of notation. Suppose that $\varphi : U \to S$ is an object
of $S_\etale$ with $U$ affine. Note that $\varphi$ is separated, and
that the fibre $U_s$ of $\varphi$ over $s$ is an affine scheme over
$\Spec(\kappa(s))$ which is the spectrum of a finite product of
finite separable extensions $k_i$ of $\kappa(s)$. Hence we may apply
\'Etale Morphisms, Lemma \ref{etale-lemma-etale-etale-local-technical}
to get an \'etale neighbourhood $(V, \overline{v})$ of $(S, \overline{s})$
such that
$$
U \times_S V = U_1 \amalg \ldots \amalg U_n \amalg W
$$
with $U_i \to V$ an isomorphism and $W$ having no point lying over
$\overline{v}$. Thus we conclude that
$$
u(U) \times u(V) =
u(U \times_S V) =
u(U_1) \amalg \ldots \amalg u(U_n) \amalg u(W)
$$
and of course also $u(U_i) = u(V)$. After shrinking $V$ a bit we can
assume that $V$ has exactly one point lying over $s$, and hence $W$ has no
point lying over $s$. By the above this then gives $u(W) = \emptyset$.
Hence we obtain
$$
u(U) \times u(V) =
u(U_1) \amalg \ldots \amalg u(U_n) =
\coprod\nolimits_{i = 1, \ldots, n} u(V)
$$
where the equality signs are compatible with the maps to the set $u(V)$.
Note that $u(V) \not = \emptyset$ as $s$ is in the image of $V \to S$.
In particular, we see that in this situation $u(U)$ is a finite
set with $n$ element, namely the left hand side has fibre $u(U)$ over
any element of $u(V)$ and the right hand side has fibre of cardinality $n$.

\medskip\noindent
Consider the limit
$$
\lim_{(V, \overline{v})} u(V)
$$
over the category of \'etale neighbourhoods $(V, \overline{v})$ of
$\overline{s}$. It is clear that we get the same value when taking
the limit over the subcategory of $(V, \overline{v})$ with $V$ affine.
By the previous paragraph (applied with the roles of $V$ and $U$ switched)
we see that in this case $u(V)$ is always a finite nonempty set.
Moreover, the limit is cofiltered, see
Lemma \ref{lemma-cofinal-etale}.
Hence by
Categories, Section \ref{categories-section-codirected-limits}
the limit is nonempty. Pick an element $x$ from this limit.
This means we obtain a $x_{V, \overline{v}} \in u(V)$ for
every \'etale neighbourhood $(V, \overline{v})$ of $(S, \overline{s})$
such that for every morphism of \'etale neighbourhoods
$\varphi : (V', \overline{v}') \to (V, \overline{v})$ we have
$u(\varphi)(x_{V', \overline{v}'}) = x_{V, \overline{v}}$.

\medskip\noindent
We will use the choice of $x$ to construct a functorial bijective map
$$
c : |U_{\overline{s}}| \longrightarrow u(U)
$$
for $U \in \Ob(S_\etale)$ which will conclude the proof. See
Lemma \ref{lemma-stalk-gives-point}
and its proof for a description of $|U_{\overline{s}}|$.
First we claim that it suffices to construct the map for $U$ affine.
We omit the proof of this claim.
Assume $U \to S$ in $S_\etale$ with $U$ affine, and let
$\overline{u} : \overline{s} \to U$ be an element of $|U_{\overline{s}}|$.
Choose a $(V, \overline{v})$ such that $U \times_S V$ decomposes
as in the third paragraph of the proof.
Then the pair $(\overline{u}, \overline{v})$ gives a geometric point of
$U \times_S V$ lying over $\overline{v}$ and determines one of the
components $U_i$ of $U \times_S V$. More precisely, there exists
a section $\sigma : V \to U \times_S V$ of the projection $\text{pr}_U$
such that $(\overline{u}, \overline{v}) = \sigma \circ \overline{v}$. Set
$c(\overline{u}) = u(\text{pr}_U)(u(\sigma)(x_{V, \overline{v}})) \in u(U)$.
We have to check this is independent of the choice of $(V, \overline{v})$. By
Lemma \ref{lemma-cofinal-etale}
the category of \'etale neighbourhoods is cofiltered.
Hence it suffice to show
that given a morphism of \'etale neighbourhood
$\varphi : (V', \overline{v}') \to (V, \overline{v})$ and a choice of a
section $\sigma' : V' \to U \times_S V'$ of the projection such that
$(\overline{u}, \overline{v'}) = \sigma' \circ \overline{v}'$
we have $u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$.
Consider the diagram
$$
\xymatrix{
V' \ar[d]^{\sigma'} \ar[r]_\varphi & V \ar[d]^\sigma \\
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
Now, it may not be the case that this diagram commutes. The reason is
that the schemes $V'$ and $V$ may not be connected, and hence
the decompositions used to construct $\sigma'$ and $\sigma$ above may
not be unique. But we do know that
$\sigma \circ \varphi \circ \overline{v}' =
(1 \times \varphi) \circ \sigma' \circ \overline{v}'$
by construction. Hence, since $U \times_S V$ is \'etale over $S$,
there exists an open neighbourhood
$V'' \subset V'$ of $\overline{v'}$ such that the diagram does
commute when restricted to $V''$, see
Morphisms, Lemma \ref{morphisms-lemma-value-at-one-point}.
This means we may extend the diagram above to
$$
\xymatrix{
V'' \ar[r] \ar[d]^{\sigma'|_{V''}} &
V' \ar[d]^{\sigma'} \ar[r]_\varphi &
V \ar[d]^\sigma \\
U \times_S V'' \ar[r] &
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
such that the left square and the outer rectangle commute.
Since $u$ is a functor this implies that
$x_{V'', \overline{v}'}$ maps to the same element in
$u(U \times_S V)$ no matter which route we take through the
diagram. On the other hand, it maps to the elements
$x_{V', \overline{v}'}$ and $x_{V, \overline{v}}$ in
$u(V')$ and $u(V)$. This implies the desired equality
$u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$.

\medskip\noindent
In a similar manner one proves that the construction
$c : |U_{\overline{s}}| \to u(U)$ is functorial in $U$;
details omitted. And finally, by the results of the
third paragraph it is clear that the map $c$ is bijective
which ends the proof of the lemma.
\end{proof}








```

### 이전 번역

```tex
\begin{lemma}
\label{etale-cohomology-lemma-stalk-exact}
$S$를 스킴으로 설정한다. $\overline{s}$를 $S$의 기하점으로 설정한다.
\begin{enumerate}
\item 줄기 함자
$\textit{PAb}(S_\etale) \to \textit{Ab}$,
$\mathcal{F}  \mapsto  \mathcal{F}_{\overline{s}}$
정확한다.
\item $(\mathcal{F}^\#)_{\overline{s}} = \mathcal{F}_{\overline{s}}$
누구에게나전층~의집합 $\mathcal{F}$~에$S_\etale$.
\item 함자
$\textit{Ab}(S_\etale) \to \textit{Ab}$,
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$이 정확한다.
\item 마찬가지로 함자
$\textit{PSh}(S_\etale) \to \textit{Sets}$ 그리고
$\Sh(S_\etale) \to \textit{Sets}$ 줄기 함자에 의해 주어진다.
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$ 정확합니다(참조
범주론, 정의 \ref{categories-definition-exact})
임의의 여극한으로 출퇴근한다.
\end{enumerate}
\end{lemma}

\begin{proof} 직접적인 논증으로 이를 증명하는 방법을 나타내기 전에 사이트, 절 \ref{sites-modules-section-stalks}에 대한 가군의 일반 자료에서 결과가 나온다는 점에 유의하세요. 이는 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$가 $S$의 작은 에탈 사이트 지점에서 오기 때문에 사실이다. 보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}를 참조하라. (1), (2) 및 (3)의 직접 증명만 제공하고 (4)의 직접 증명은 생략한다.

\medskip\noindent
완전성은 $\textit{PAb}(S_\etale)$의 함자로서 형식적이다.
여극한 모든 여극한 및 유한으로 통근하도록 지시한 사실
극한. (2)에 있는 줄기의 식별은 지도를 통해 이루어집니다.
$$
\kappa :
\mathcal{F}_{\overline{s}}
\longrightarrow
(\mathcal{F}^\#)_{\overline{s}}
$$
자연적인 사상 $\mathcal{F}\to \mathcal{F}^\#$에 의해 유도된다. 참조
정리 \ref{etale-cohomology-theorem-sheafification}.
우리는 주장 이 지도가 동형사상 아벨 군임을 확인한다. 우리는 보여줄 것이다
주입성을 나타내고 전사성의 증명을 생략한다.

\medskip\noindent
$\sigma\in \mathcal{F}_{\overline{s}}$로 놔두세요.
에탈 동네가 있어요
$(U, \overline{u})\to (S, \overline{s})$ $\sigma$는 일부 이미지이다.
절 $s \in \mathcal{F}(U)$. $\kappa(\sigma) = 0$인 경우
$(\mathcal{F}^\#)_{\overline{s}}$ 그러면 에탈의 사상이 존재한다.
이웃 $(U', \overline{u}')\to (U, \overline{u})$
$s|_{U'}$는 $\mathcal{F}^\#(U')$에서 0이다. 거기에 이어
에탈이 존재합니다 피복
$\{U_i'\to U'\}_{i\in I}$ 즉, $s|_{U_i'}=0$
$\mathcal{F}(U_i')$모두를 위해$i$. 에 의해보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}
$i \in I$ 및 사상이 존재한다.
$\overline{u}_i': \overline{s} \to U_i'$ 이렇게
$(U_i', \overline{u}_i') \to (U', \overline{u}')\to (U, \overline{u})$
에탈 동네는 사상이다. 그러므로 $\sigma = 0$
이후 $(U_i', \overline{u}_i') \to (U, \overline{u})$
는 에탈 동네의 사상이다.
$s|_{U'_i}=0$이 있다. 이는 $\kappa$가 분사형이라는 것을 증명한다.

\medskip\noindent 함자 $\textit{Ab}(S_\etale) \to \textit{Ab}$가 정확하다는 것을 보여주기 위해 $\textit{Ab}(S_\etale)$의 짧은 완전열을 고려하라. $
0\to \mathcal{F}\to \mathcal{G}\to \mathcal H \to 0.
$ 이것은 우리에게 완전열을 제공합니다 전층 $$
0 \to \mathcal{F} \to \mathcal{G} \to \mathcal H \to
\mathcal H/^p\mathcal{G} \to 0,
$$ 여기서 $/^p$는 $\textit{PAb}(S_\etale)$의 몫을 나타냅니다. $\overline{s}$에서 줄기를 취하면 $(\mathcal H /^p\mathcal{G})_{\bar{s}} =
(\mathcal H /\mathcal{G})_{\bar{s}} = 0$를 알 수 있다. $\mathcal H/^p\mathcal{G}$의 층화가 $0$이기 때문이다. 따라서 줄기를 취하는 것은 전층에서 함자와 동일하므로 $$
0\to \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}} \to
\mathcal{H}_{\overline{s}} \to 0 = (\mathcal H/^p\mathcal{G})_{\overline{s}}
$$는 정확한다. \end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-exactness-stalks}
$S$를 스킴으로 설정한다.
집합의 층의 지도 $a : \mathcal{F} \to \mathcal{G}$는 단사적이다.
(각각.\ 전사) 필요충분조건은 줄기의 지도
$a_{\overline{s}} : \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$
주사형이다(각각.\ 전사) 모두를 위해기하점~의$S$.
$S_\etale$의 아벨 층 시퀀스는 정확한다.
필요충분조건은 $S$의 기하점에 있는 모든 줄기에 대해 정확한다.
\end{theorem}

\begin{proof} 줄기에서 완전성의 필요성은 보조정리 \ref{etale-cohomology-lemma-stalk-exact}에서 따릅니다. 반대로, 층의 맵이 전사(각각 단사) 필요충분조건은 모든 줄기에 대해 전사(각각 단사)임을 보여주는 것으로 충분한다. 전사의 경우 이를 증명하고, 주입의 경우 증명을 생략한다.

\medskip\noindent
$\alpha : \mathcal{F} \to \mathcal{G}$를 층의 맵으로 설정한다.
그 $\mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$
모든 기하점에 대해 전사이다. 고치다
$U \in \Ob(S_\etale)$
및 $s \in \mathcal{G}(U)$. 모든 $u \in U$에 대해 일부를 선택하세요.
$\overline{u} \to U$는 $u$와 에탈 동네 위에 누워있다.
$(V_u , \overline{v}_u) \to (U, \overline{u})$ 이렇게
$s|_{V_u} = \alpha(s_{V_u})$ 일부에게는
$s_{V_u} \in \mathcal{F}(V_u)$.
이는 $\alpha$가 전사이기 때문에 가능한다.
줄기. 그런 다음 $\{V_u \to U\}_{u \in U}$
는 $s$의 제한이 있는 에탈 피복이다.
지도 $\alpha$의 이미지에 있다.
따라서 $\alpha$는 전사이다.
사이트, 절 \ref{sites-section-sheaves-injective}.
\end{proof}

\begin{remarks}
\label{etale-cohomology-remarks-enough-points}
기하학적인 점 사이트.
\begin{enumerate}
\item 정리 \ref{etale-cohomology-theorem-exactness-stalks}는 포인트 계열이
~의$S_\etale$에 의해 주어진기하점~의$S$
(보조정리 \ref{etale-cohomology-lemma-stalk-gives-point})는 보수적이다.
사이트, 정의 \ref{sites-definition-enough-points}.
특히 $S_\etale$에는 충분한 점수가 있다.
\item $\mathcal{F}$가 큰 에탈 사이트에서 층라고 가정한다.
\label{etale-cohomology-item-stalks-big}
$S$. $T \to S$를 $S$의 큰 에탈 사이트의 객체로 두고,
$\overline{t}$를 $T$의 기하점으로 설정한다. 그런 다음 우리는 정의합니다
$\mathcal{F}_{\overline{t}}$를 줄기로
$\mathcal{F}|_{T_\etale}$ 제한 $\mathcal{F}$
$T$의 작은 에탈 사이트로. 즉, 우리는 다음과 같이 정의할 수 있다.
임의의 기하점에서 $\mathcal{F}$의 줄기
스킴 $T/S \in \Ob((\Sch/S)_\etale)$.
\item $S$의 큰 에탈 사이트도 점수가 충분한다.
이 사이트의 모든 개체 중 모든 기하점을 고려하면 다음을 참조하라.
(\ref{etale-cohomology-item-stalks-big}).
\end{enumerate}
\end{remarks}

\noindent 다음 보조정리는 첫 독해에서 건너뛰어야 한다.

\begin{lemma}
\label{etale-cohomology-lemma-points-small-etale-site}
$S$를 스킴으로 설정한다.
\begin{enumerate}
\item $p$를 작은 에탈 사이트의 점으로 하자.
$S_\etale$~의$S$에 의해 주어진함자
$u : S_\etale \to \textit{Sets}$.
그런 다음 존재한다.기하점 $\overline{s}$~의$S$그렇게
$p$는 다음과 연관된 $S_\etale$ 지점과 동형이다.
$\overline{s}$ 에
보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}.
\item $p : \Sh(pt) \to \Sh(S_\etale)$를 점으로 둡니다.
$S$의 작은 에탈 토포스. 그러면 $p$는 기하점에서 나옵니다.
$S$, 즉 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$
에 정의된 대로 줄기 함자와 동형이다.
정의 \ref{etale-cohomology-definition-stalk}.
\end{enumerate}
\end{lemma}

\begin{proof}
에 의해
사이트, 보조정리 \ref{sites-lemma-point-site-topos}
사이트의 점과 점 사이에는 일대일 대응이 있다.
연관된 토포스이므로 (1)를 증명하는 것으로 충분한다.
에 의해
사이트, 명제 \ref{sites-proposition-point-limits}
함자 $u$에는 다음과 같은 성질이 있다.
() $u(S) = \{*\}$, (b) $u(U \times_V W) = u(U) \times_{u(V)} u(W)$ 및
(c) $\{U_i \to U\}$가 에탈 피복인 경우
$\coprod u(U_i) \to u(U)$는 전사이다.
특히, $U' \subset U$가 개방형 하위 구성표인 경우,
그런 다음 $u(U') \subset u(U)$. 게다가,
사이트, 보조정리 \ref{sites-lemma-point-site-topos}
$u(U) = p^{-1}(h_U^\#)$라고 쓸 수 있다. 즉, $u(U)$는
표현 가능한 층 $h_U$의 줄기. 만약에
$U = V \amalg W$, 그러면 $h_U = (h_V \amalg h_W)^\#$를 확인하고 다음을 얻습니다.
$u(U) = u(V) \amalg u(W)$ $p^{-1}$이 정확하기 때문이다.

\medskip\noindent $u$를 $S_{Zar}$로 제한하는 것을 고려하세요. 사이트, 예 \ref{sites-example-point-topological} 및 \ref{sites-example-point-topology}에 의해 고유한 포인트 $s \in S$가 존재하므로 $S' \subset S$ 열기에 대해 $u(S') = \{*\}$ 만약 $s \in S'$ 및 $u(S') = \emptyset$가 있다. $s \not \in S'$. $\varphi : U \to S$가 $S_\etale$의 객체인 경우 $\varphi(U) \subset S$는 열려 있고(명제 \ref{etale-cohomology-proposition-etale-morphisms} 참조) $\{U \to \varphi(U)\}$는 에탈 피복이다. 따라서 우리는 $u(U) = \emptyset \Leftrightarrow s \not \in \varphi(U)$라고 결론을 내립니다.

\medskip\noindent
고르다기하점 $\overline{s} : \overline{s} \to S$누워있다$s$, 보다
정의 \ref{etale-cohomology-definition-geometric-point}
표기법의 관례적인 남용. $\varphi : U \to S$가 객체라고 가정한다.
$S_\etale$와 $U$ 관계. $\varphi$는 분리되어 있다.
그올 $U_s$~의$\varphi$~ 위에$s$은아핀 스킴~ 위에
$\Spec(\kappa(s))$ 이는 유한 곱의 스펙트럼이다.
유한 분리 가능한 확장$k_i$~의$\kappa(s)$. 그러므로 우리는 신청할 수 있습니다
에탈 사상, 보조정리 \ref{etale-lemma-etale-etale-local-technical}
에탈 동네를 얻으려면$(V, \overline{v})$~의$(S, \overline{s})$
그렇게
$$
U \times_S V = U_1 \amalg \ldots \amalg U_n \amalg W
$$
$U_i \to V$, 동형사상 및 $W$에는 아무런 의미가 없다.
$\overline{v}$. 따라서 우리는 다음과 같이 결론을 내립니다.
$$
u(U) \times u(V) =
u(U \times_S V) =
u(U_1) \amalg \ldots \amalg u(U_n) \amalg u(W)
$$
물론 $u(U_i) = u(V)$도 있다. $V$를 조금 줄인 후에는
$V$에는 $s$ 위에 정확히 하나의 점이 있다고 가정한다. 따라서 $W$에는
$s$ 위에 있는 지점이다. 위와 같이 하면 $u(W) = \emptyset$가 된다.
그러므로 우리는 얻는다
$$
u(U) \times u(V) =
u(U_1) \amalg \ldots \amalg u(U_n) =
\coprod\nolimits_{i = 1, \ldots, n} u(V)
$$
여기서 등호는 집합 $u(V)$에 대한 맵과 호환된다.
참고하세요$u(V) \not = \emptyset$~처럼$s$의 이미지에 있습니다$V \to S$.
특히, 이 상황에서 $u(U)$는 유한하다는 것을 알 수 있다.
집합 $n$ 요소가 있는 경우, 즉 왼쪽에는 올 $u(U)$가 있다.
$u(V)$의 모든 요소와 오른쪽에는 올 카디널리티 $n$가 있다.

\medskip\noindent
극한을 고려해보세요.
$$
\lim_{(V, \overline{v})} u(V)
$$
에탈 동네 $(V, \overline{v})$의 범주에 대해
$\overline{s}$. 우리가 취할 때 동일한 가치를 얻는 것이 분명한다.
$(V, \overline{v})$의 하위 범주에 대한 극한은 $V$ 아핀을 사용한다.
이전 단락에 따라 ($V$ 역할과 $U$ 역할이 전환되어 적용됨)
이 경우 $u(V)$는 항상 비어 있지 않은 유한 집합임을 알 수 있다.
또한 극한은 공동 필터링된다.
보조정리 \ref{etale-cohomology-lemma-cofinal-etale}.
따라서
범주론, 절 \ref{categories-section-codirected-limits}
극한은 비어 있지 않습니다. 이 극한에서 요소 $x$를 선택한다.
이는 우리가 $x_{V, \overline{v}} \in u(V)$를 얻는다는 것을 의미한다.
에탈 동네마다$(V, \overline{v})$~의$(S, \overline{s})$
에탈 동네의 모든 사상에 대해
$\varphi : (V', \overline{v}') \to (V, \overline{v})$ 우리는
$u(\varphi)(x_{V', \overline{v}'}) = x_{V, \overline{v}}$.

\medskip\noindent
우리는 기능적 전단사 맵을 구성하기 위해 $x$의 선택을 사용할 것입니다
$$
c : |U_{\overline{s}}| \longrightarrow u(U)
$$
$U \in \Ob(S_\etale)$에 대해 증명을 마무리한다. 보다
보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}
$|U_{\overline{s}}|$에 대한 설명은 증명이다.
먼저 주장 $U$ 아핀에 대한 맵을 구성하는 것으로 충분하다는 것을 확인했다.
이 주장의 증명을 생략한다.
추정하다$U \to S$~에$S_\etale$~와 함께$U$아핀하고하자
$\overline{u} : \overline{s} \to U$는 $|U_{\overline{s}}|$의 요소이다.
선택하세요$(V, \overline{v})$그렇게$U \times_S V$분해하다
증명의 세 번째 단락과 같습니다.
그런 다음 $(\overline{u}, \overline{v})$ 쌍은 다음의 기하점을 제공한다.
$U \times_S V$는 $\overline{v}$ 위에 놓여 있으며 다음 중 하나를 결정한다.
구성 요소$U_i$~의$U \times_S V$. 더 정확하게는 존재한다.
에이절 $\sigma : V \to U \times_S V$투영의$\text{pr}_U$
$(\overline{u}, \overline{v}) = \sigma \circ \overline{v}$와 같습니다. 집합
$c(\overline{u}) = u(\text{pr}_U)(u(\sigma)(x_{V, \overline{v}})) \in u(U)$.
이것이 $(V, \overline{v})$ 선택과 무관한지 확인해야 한다. 에 의해
보조정리 \ref{etale-cohomology-lemma-cofinal-etale}
에탈 동네의 범주가 공동 필터링된다.
그러므로 보여주기에 충분하다
에탈 동네의 사상이 주어진 것이다.
$\varphi : (V', \overline{v}') \to (V, \overline{v})$ 및 다음 중 하나를 선택한다.
절 $\sigma' : V' \to U \times_S V'$ 다음과 같은 투영
$(\overline{u}, \overline{v'}) = \sigma' \circ \overline{v}'$
$u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$이 있다.
다이어그램을 고려하십시오
$$
\xymatrix{
V' \ar[d]^{\sigma'} \ar[r]_\varphi & V \ar[d]^\sigma \\
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
이제 이 다이어그램은 통근하는 경우가 아닐 수도 있다. 그 이유는
스킴 $V'$ 및 $V$는 연결이 아닐 수 있으므로
위의 $\sigma'$ 및 $\sigma$을 구성하는 데 사용된 분해는 다음과 같습니다.
독특하지 마십시오. 하지만 우리는 그걸 알고 있어요
$\sigma \circ \varphi \circ \overline{v}' =
(1 \times \varphi) \circ \sigma' \circ \overline{v}'$
건설로. 따라서 $U \times_S V$는 $S$에 대해 에탈이므로,
열린 동네가 있어요
$V'' \subset V'$ 의 $\overline{v'}$ 다이어그램은 다음과 같습니다.
$V''$로 제한된 경우 통근, 참조
사상, 보조정리 \ref{morphisms-lemma-value-at-one-point}.
이는 위의 다이어그램을 다음과 같이 확장할 수 있음을 의미한다.
$$
\xymatrix{
V'' \ar[r] \ar[d]^{\sigma'|_{V''}} &
V' \ar[d]^{\sigma'} \ar[r]_\varphi &
V \ar[d]^\sigma \\
U \times_S V'' \ar[r] &
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
왼쪽 정사각형과 외부 직사각형이 통근하도록 한다.
$u$는 함자이므로 이는 다음을 의미한다.
$x_{V'', \overline{v}'}$는 다음의 동일한 요소에 매핑된다.
$u(U \times_S V)$ 어떤 경로를 택하더라도
도표. 반면에 요소에 매핑된다.
$x_{V', \overline{v}'}$ 및 $x_{V, \overline{v}}$
$u(V')$ 및 $u(V)$. 이는 원하는 평등을 의미한다.
$u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$.

\medskip\noindent 비슷한 방식으로 $c : |U_{\overline{s}}| \to u(U)$ 구성이 $U$에서 기능적임을 증명한다. 자세한 내용은 생략했다. 그리고 마지막으로 세 번째 문단의 결과를 통해 $c$ 맵은 보조정리의 증명으로 끝나는 전단사임을 알 수 있다. \end{proof}








```

### 수정 번역

```tex
\begin{lemma}
\label{etale-cohomology-lemma-stalk-exact}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
\begin{enumerate}
\item 줄기 함자 $\textit{PAb}(S_\etale) \to \textit{Ab}$,
$\mathcal{F}  \mapsto  \mathcal{F}_{\overline{s}}$는 완전하다.
\item $S_\etale$ 위의 임의의 집합값 전층 $\mathcal{F}$에 대해
$(\mathcal{F}^\#)_{\overline{s}} = \mathcal{F}_{\overline{s}}$이다.
\item 함자 $\textit{Ab}(S_\etale) \to \textit{Ab}$,
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$는 완전하다.
\item 마찬가지로 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$로 주어지는 함자
$\textit{PSh}(S_\etale) \to \textit{Sets}$와 $\Sh(S_\etale) \to \textit{Sets}$는 완전하며
(범주론 장의 정의 \ref{categories-definition-exact}를 보라), 임의의 여극한과 가환한다.
\end{enumerate}
\end{lemma}

\begin{proof}
직접적인 증명 방법을 설명하기 전에, 이 결과가 사이트 위의 가군 장의 절
\ref{sites-modules-section-stalks}에서 다룬 일반적인 내용으로부터 따른다는 점을 지적하자.
이는 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$가 $S$의 작은 에탈 사이트의 점에서 오는 함자이기 때문이다.
보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}를 보라.
여기서는 (1), (2), (3)만 직접 증명하고, (4)의 직접 증명은 생략한다.

\medskip\noindent
$\textit{PAb}(S_\etale)$ 위의 함자로서의 완전성은 유향 여극한이 모든 여극한 및 유한 극한과 가환한다는 사실에서 형식적으로 따른다.
(2)의 줄기 사이의 동일시는 자연스러운 사상 $\mathcal{F}\to \mathcal{F}^\#$가 유도하는 다음 사상으로 주어진다.
$$
\kappa :
\mathcal{F}_{\overline{s}}
\longrightarrow
(\mathcal{F}^\#)_{\overline{s}}
$$
정리 \ref{etale-cohomology-theorem-sheafification}를 보라.
이 사상이 아벨 군의 동형사상임을 주장한다. 단사성은 보이고 전사성의 증명은 생략한다.

\medskip\noindent
$\sigma\in \mathcal{F}_{\overline{s}}$라 하자.
어떤 에탈 근방 $(U, \overline{u})\to (S, \overline{s})$과 절단 $s \in \mathcal{F}(U)$가 존재하여
$\sigma$는 이 절단의 상이다.
$(\mathcal{F}^\#)_{\overline{s}}$에서 $\kappa(\sigma) = 0$이면,
에탈 근방의 사상 $(U', \overline{u}')\to (U, \overline{u})$가 존재하여
$s|_{U'}$가 $\mathcal{F}^\#(U')$에서 영이 된다.
따라서 에탈 피복 $\{U_i'\to U'\}_{i\in I}$가 존재하여 모든 $i$에 대해
$\mathcal{F}(U_i')$에서 $s|_{U_i'}=0$이다.
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}에 의해 $i \in I$와 사상
$\overline{u}_i': \overline{s} \to U_i'$가 존재하여
$ (U_i', \overline{u}_i') \to (U', \overline{u}')\to (U, \overline{u})$가 에탈 근방의 사상들이 된다.
따라서 $\sigma = 0$이다. 실제로 $(U_i', \overline{u}_i') \to (U, \overline{u})$는
$s|_{U'_i}=0$을 만족하는 에탈 근방의 사상이기 때문이다.
이로써 $\kappa$가 단사임을 보였다.

\medskip\noindent
함자 $\textit{Ab}(S_\etale) \to \textit{Ab}$가 완전함을 보이기 위해
$\textit{Ab}(S_\etale)$의 임의의 짧은 완전열
$
0\to \mathcal{F}\to \mathcal{G}\to \mathcal H \to 0.
$
을 생각하자. 이로부터 전층의 완전열
$$
0 \to \mathcal{F} \to \mathcal{G} \to \mathcal H \to
\mathcal H/^p\mathcal{G} \to 0,
$$
을 얻는다. 여기서 $/^p$는 $\textit{PAb}(S_\etale)$에서의 몫을 나타낸다.
$\overline{s}$에서 줄기를 취하면
$(\mathcal H /^p\mathcal{G})_{\bar{s}} = (\mathcal H /\mathcal{G})_{\bar{s}} = 0$임을 알 수 있다.
이는 $\mathcal H/^p\mathcal{G}$의 층화가 $0$이기 때문이다.
따라서
$$
0\to \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}} \to
\mathcal{H}_{\overline{s}} \to 0 = (\mathcal H/^p\mathcal{G})_{\overline{s}}
$$
는 완전하다. 전층에서 줄기를 취하는 함자가 완전하기 때문이다.
\end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-exactness-stalks}
$S$를 스킴이라 하자.
집합값 층의 사상 $a : \mathcal{F} \to \mathcal{G}$가 단사적일(각각 전사적일) 필요충분조건은
$S$의 모든 기하점에서 줄기에 유도되는 사상
$a_{\overline{s}} : \mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$가 단사적(각각 전사적)인 것이다.
$S_\etale$ 위의 아벨 층의 열이 완전할 필요충분조건은 $S$의 기하점에서의 모든 줄기에서 완전한 것이다.
\end{theorem}

\begin{proof}
줄기에서의 완전성이 필요하다는 것은 보조정리 \ref{etale-cohomology-lemma-stalk-exact}에서 따른다.
역을 위해서는 층의 사상이 전사적(각각 단사적)일 필요충분조건이 모든 줄기에서 전사적(각각 단사적)이라는 것을 보이면 충분하다.
전사성의 경우를 증명하고 단사성의 경우는 생략한다.

\medskip\noindent
$\alpha : \mathcal{F} \to \mathcal{G}$를 모든 기하점에서
$\mathcal{F}_{\overline{s}} \to \mathcal{G}_{\overline{s}}$가 전사인 층 사상이라 하자.
$U \in \Ob(S_\etale)$와 $s \in \mathcal{G}(U)$를 고정하자.
각 $u \in U$에 대해 $u$ 위에 놓인 기하점 $\overline{u} \to U$와 에탈 근방
$(V_u , \overline{v}_u) \to (U, \overline{u})$를 골라,
어떤 $s_{V_u} \in \mathcal{F}(V_u)$에 대해 $s|_{V_u} = \alpha(s_{V_u})$가 되게 하자.
$\alpha$가 줄기에서 전사이므로 이렇게 할 수 있다.
그러면 $\{V_u \to U\}_{u \in U}$는 에탈 피복이며, 그 위에서 $s$의 제한들은 사상 $\alpha$의 상에 속한다.
따라서 $\alpha$는 전사이다. 사이트 장의 절 \ref{sites-section-sheaves-injective}를 보라.
\end{proof}

\begin{remarks}
\label{etale-cohomology-remarks-enough-points}
기하적 사이트의 점에 관하여 다음을 지적한다.
\begin{enumerate}
\item 정리 \ref{etale-cohomology-theorem-exactness-stalks}는 $S$의 기하점으로 주어지는
$S_\etale$의 점들의 족(보조정리 \ref{etale-cohomology-lemma-stalk-gives-point})이 보수적이라는 뜻이다.
사이트 장의 정의 \ref{sites-definition-enough-points}를 보라.
특히 $S_\etale$는 충분한 점을 갖는다.
\item $\mathcal{F}$가 $S$의 큰 에탈 사이트 위의 층이라고 하자.
\label{etale-cohomology-item-stalks-big}
$T \to S$를 $S$의 큰 에탈 사이트의 대상이라 하고, $\overline{t}$를 $T$의 기하점이라 하자.
그러면 $\mathcal{F}_{\overline{t}}$를 $\mathcal{F}$를 $T$의 작은 에탈 사이트로 제한한
$\mathcal{F}|_{T_\etale}$의 줄기로 정의한다.
즉, 임의의 스킴 $T/S \in \Ob((\Sch/S)_\etale)$의 임의의 기하점에서 $\mathcal{F}$의 줄기를 정의할 수 있다.
\item $S$의 큰 에탈 사이트도 충분한 점을 갖는다.
이를 위해 이 사이트의 모든 대상의 모든 기하점을 생각하면 된다. (\ref{etale-cohomology-item-stalks-big})을 보라.
\end{enumerate}
\end{remarks}

\noindent
처음 읽을 때에는 다음 보조정리를 건너뛰는 것이 좋다.

\begin{lemma}
\label{etale-cohomology-lemma-points-small-etale-site}
$S$를 스킴이라 하자.
\begin{enumerate}
\item $p$가 함자 $u : S_\etale \to \textit{Sets}$로 주어지는 $S$의 작은 에탈 사이트 $S_\etale$의 점이라 하자.
그러면 $S$의 기하점 $\overline{s}$가 존재하여,
$p$는 보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}에서 $\overline{s}$에 대응시킨 $S_\etale$의 점과 동형이다.
\item $p : \Sh(pt) \to \Sh(S_\etale)$를 $S$의 작은 에탈 토포스의 점이라 하자.
그러면 $p$는 $S$의 기하점에서 온다.
즉, 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$는 정의 \ref{etale-cohomology-definition-stalk}에서 정의한 줄기 함자와 동형이다.
\end{enumerate}
\end{lemma}

\begin{proof}
사이트 장의 보조정리 \ref{sites-lemma-point-site-topos}에 의해 사이트의 점과 이에 대응하는 토포스의 점 사이에는 일대일 대응이 있다.
따라서 (1)을 증명하면 충분하다.
사이트 장의 명제 \ref{sites-proposition-point-limits}에 의해 함자 $u$는 다음 성질을 갖는다.
(a) $u(S) = \{*\}$, (b) $u(U \times_V W) = u(U) \times_{u(V)} u(W)$,
(c) $\{U_i \to U\}$가 에탈 피복이면 $\coprod u(U_i) \to u(U)$는 전사이다.
특히 $U' \subset U$가 열린 부분스킴이면 $u(U') \subset u(U)$이다.
또한 사이트 장의 보조정리 \ref{sites-lemma-point-site-topos}에 의해 $u(U) = p^{-1}(h_U^\#)$로 쓸 수 있다.
즉, $u(U)$는 표현 가능한 층 $h_U$의 줄기이다.
$U = V \amalg W$이면 $h_U = (h_V \amalg h_W)^\#$이고,
$p^{-1}$가 완전하므로 $u(U) = u(V) \amalg u(W)$를 얻는다.

\medskip\noindent
$u$를 $S_{Zar}$로 제한한 함자를 생각하자.
사이트 장의 예 \ref{sites-example-point-topological}와 \ref{sites-example-point-topology}에 의해 유일한 점 $s \in S$가 존재하여,
열린 부분 $S' \subset S$에 대해 $s \in S'$이면 $u(S') = \{*\}$이고 $s \not \in S'$이면 $u(S') = \emptyset$이다.
$\varphi : U \to S$가 $S_\etale$의 대상이면 $\varphi(U) \subset S$는 열려 있고
(명제 \ref{etale-cohomology-proposition-etale-morphisms}를 보라), $\{U \to \varphi(U)\}$는 에탈 피복이다.
따라서 $u(U) = \emptyset \Leftrightarrow s \not \in \varphi(U)$라고 결론내린다.

\medskip\noindent
$s$ 위에 놓인 기하점 $\overline{s} : \overline{s} \to S$를 고르자.
이 관례적인 표기의 남용에 대해서는 정의 \ref{etale-cohomology-definition-geometric-point}를 보라.
$\varphi : U \to S$가 $S_\etale$의 대상이고 $U$가 아핀이라고 하자.
$\varphi$는 분리 사상이고, $s$ 위의 $\varphi$의 올 $U_s$는 $\Spec(\kappa(s))$ 위의 아핀 스킴이다.
이는 $\kappa(s)$의 유한 분리 확대 $k_i$들의 유한 곱의 스펙트럼이다.
따라서 에탈 사상 장의 보조정리 \ref{etale-lemma-etale-etale-local-technical}를 적용하면
$(S, \overline{s})$의 에탈 근방 $(V, \overline{v})$를 얻어 다음이 성립하게 할 수 있다.
$$
U \times_S V = U_1 \amalg \ldots \amalg U_n \amalg W
$$
여기서 $U_i \to V$는 동형사상이고, $W$에는 $\overline{v}$ 위에 놓인 점이 없다.
따라서 다음을 얻는다.
$$
u(U) \times u(V) =
u(U \times_S V) =
u(U_1) \amalg \ldots \amalg u(U_n) \amalg u(W)
$$
물론 $u(U_i) = u(V)$도 성립한다.
$V$를 조금 줄이면 $V$에는 $s$ 위에 놓인 점이 정확히 하나뿐이라고 가정할 수 있고,
따라서 $W$에는 $s$ 위에 놓인 점이 없다.
앞의 결과에 의해 $u(W) = \emptyset$이다. 그러므로
$$
u(U) \times u(V) =
u(U_1) \amalg \ldots \amalg u(U_n) =
\coprod\nolimits_{i = 1, \ldots, n} u(V)
$$
를 얻으며, 여기서 등호들은 집합 $u(V)$로 가는 사상들과 호환된다.
$s$가 $V \to S$의 상에 속하므로 $u(V) \not = \emptyset$임에 주목하자.
특히 이 경우 $u(U)$는 원소가 $n$개인 유한 집합이다.
실제로 $u(V)$의 임의의 원소 위에서 왼쪽의 올은 $u(U)$이고, 오른쪽의 올의 크기는 $n$이다.

\medskip\noindent
$\overline{s}$의 에탈 근방 $(V, \overline{v})$들의 범주를 따라 취한 극한
$$
\lim_{(V, \overline{v})} u(V)
$$
을 생각하자. $V$가 아핀인 $(V, \overline{v})$들로 이루어진 부분범주에서 극한을 취해도 같은 값을 얻음은 명백하다.
앞 단락의 결과를 $V$와 $U$의 역할을 바꾸어 적용하면, 이 경우 $u(V)$는 항상 비어 있지 않은 유한 집합이다.
또한 이 극한은 쌍대 필터 범주를 따라 취한 것이다. 보조정리 \ref{etale-cohomology-lemma-cofinal-etale}를 보라.
따라서 범주론 장의 절 \ref{categories-section-codirected-limits}에 의해 극한은 비어 있지 않다.
이 극한의 원소 $x$를 고르자.
이는 $(S, \overline{s})$의 각 에탈 근방 $(V, \overline{v})$에 대해 원소 $x_{V, \overline{v}} \in u(V)$를 얻으며,
에탈 근방의 모든 사상 $\varphi : (V', \overline{v}') \to (V, \overline{v})$에 대해
$u(\varphi)(x_{V', \overline{v}'}) = x_{V, \overline{v}}$가 성립한다는 뜻이다.

\medskip\noindent
이렇게 고른 $x$를 이용하여 $U \in \Ob(S_\etale)$에 대해 다음과 같은 함자적인 전단사 사상을 구성하면 증명이 끝난다.
$$
c : |U_{\overline{s}}| \longrightarrow u(U)
$$
$|U_{\overline{s}}|$에 대한 설명은 보조정리 \ref{etale-cohomology-lemma-stalk-gives-point}와 그 증명을 보라.
먼저 $U$가 아핀인 경우에만 사상을 구성하면 충분하다고 주장한다. 이 주장의 증명은 생략한다.
$U \to S$가 $S_\etale$의 사상이고 $U$가 아핀이라 하고,
$\overline{u} : \overline{s} \to U$를 $|U_{\overline{s}}|$의 원소라 하자.
$U \times_S V$가 이 증명의 세 번째 단락과 같이 분해되도록 $(V, \overline{v})$를 고르자.
그러면 쌍 $(\overline{u}, \overline{v})$는 $U \times_S V$의 기하점을 주며,
이는 $\overline{v}$ 위에 놓여 $U \times_S V$의 성분 $U_i$ 하나를 결정한다.
더 정확히는 사영 $\text{pr}_U$의 절단 $\sigma : V \to U \times_S V$가 존재하여
$(\overline{u}, \overline{v}) = \sigma \circ \overline{v}$이다.
$c(\overline{u}) = u(\text{pr}_U)(u(\sigma)(x_{V, \overline{v}})) \in u(U)$로 놓자.
이것이 $(V, \overline{v})$의 선택에 무관함을 확인해야 한다.
보조정리 \ref{etale-cohomology-lemma-cofinal-etale}에 의해 에탈 근방들의 범주는 쌍대 필터 범주이다.
따라서 다음을 보이면 충분하다. 에탈 근방의 사상 $\varphi : (V', \overline{v}') \to (V, \overline{v})$와
사영의 절단 $\sigma' : V' \to U \times_S V'$가 주어져
$(\overline{u}, \overline{v'}) = \sigma' \circ \overline{v}'$를 만족할 때,
$u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$이다.
다음 그림을 생각하자.
$$
\xymatrix{
V' \ar[d]^{\sigma'} \ar[r]_\varphi & V \ar[d]^\sigma \\
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
이 그림은 가환하지 않을 수도 있다.
그 이유는 스킴 $V'$와 $V$가 연결이 아닐 수 있으므로, 앞에서 $\sigma'$와 $\sigma$를 구성할 때 사용한 분해가 유일하지 않을 수 있기 때문이다.
그러나 구성에 의해
$\sigma \circ \varphi \circ \overline{v}' = (1 \times \varphi) \circ \sigma' \circ \overline{v}'$임은 알고 있다.
따라서 $U \times_S V$가 $S$ 위에서 에탈이므로 $\overline{v'}$의 열린 근방 $V'' \subset V'$가 존재하여,
$V''$로 제한하면 그림이 가환한다. 사상 장의 보조정리 \ref{morphisms-lemma-value-at-one-point}를 보라.
그러므로 위의 그림을 다음과 같이 확장하여 왼쪽 정사각형과 바깥 직사각형이 가환하게 할 수 있다.
$$
\xymatrix{
V'' \ar[r] \ar[d]^{\sigma'|_{V''}} &
V' \ar[d]^{\sigma'} \ar[r]_\varphi &
V \ar[d]^\sigma \\
U \times_S V'' \ar[r] &
U \times_S V' \ar[r]^{1 \times \varphi} &
U \times_S V
}
$$
$u$가 함자이므로, $x_{V'', \overline{v}'}$는 그림의 어느 경로를 따라가든 $u(U \times_S V)$의 같은 원소로 보내진다.
한편 이 원소는 $u(V')$와 $u(V)$에서는 각각 원소 $x_{V', \overline{v}'}$와 $x_{V, \overline{v}}$로 보내진다.
이로부터 원하는 등식 $u(\sigma')(x_{V', \overline{v}'}) = u(\sigma)(x_{V, \overline{v}})$를 얻는다.

\medskip\noindent
비슷한 방법으로 구성 $c : |U_{\overline{s}}| \to u(U)$가 $U$에 대해 함자적임을 보일 수 있다. 자세한 내용은 생략한다.
마지막으로 세 번째 단락의 결과에 의해 사상 $c$가 전단사임은 명백하다.
이로써 보조정리의 증명이 끝난다.
\end{proof}








```

### 원문의 표기와 구별할 사항

- 집합값 전층에 대한 (2)의 진술 뒤에서 아벨 군의 동형사상과 영원소를 사용하는 원문의 직접 증명 범위를 그대로 유지한다. 집합값의 새 증명을 삽입하지 않는다.
- sigma의 정의역은 V인데 그 사상을 pr_U의 절단이라고 부르는 원문을 그대로 보존한다. 형에 맞게 pr_V로 바꾸는 제안은 원문 정오표 영역에만 남긴다.
- u(sigma-prime)와 u(sigma)의 값은 서로 다른 올곱에서 출발하므로, 원문의 직접 등식에는 운반 사상이 생략되어 보인다. 식을 보정하지 않고 원문과 같은 기호를 남긴다.
- 아핀 경우로의 환원, 단사성의 일부, 전사성의 일부, 함자성 검증 등 원문이 생략한 부분은 생략으로 남긴다. 완성한 증명인 것처럼 보충하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-342

원문 표현: `is exact`

선택한 번역: `는 완전하다`

정확하다는 일반어 대신 완전성을 사용한다. 전층과 층의 네 가지 함자, 집합값과 아벨 군값을 모두 유지한다.

이전 표현과의 비교: `정확한다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: KMS 완전열 항목을 실제로 읽었지만 모든 함자 용어를 입증한다고 확대하지 않는다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-343

원문 표현: `commute with arbitrary colimits`

선택한 번역: `임의의 여극한과 가환한다`

출퇴근은 commute의 잘못된 일상어 뜻이다. 임의의 여극한이라는 범위와 유한 극한이라는 후속 증명의 제한을 구분한다.

이전 표현과의 비교: `여극한으로 출퇴근한다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 정의와 증명의 수학적 관계에 근거한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-344

원문 표현: `omit a direct proof of (4)`

선택한 번역: `(4)의 직접 증명은 생략한다`

원문의 생략을 숨기거나 증명을 추가하지 않는다. 사이트 위의 가군 장을 근거로 하는 일반 논증과 직접 증명을 구별한다.

이전 표현과의 비교: `문장 조각으로 된 사이트·가군 제목`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 인용된 원문과 참조 식별자를 보존한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-345

원문 표현: `an isomorphism of abelian groups`

선택한 번역: `아벨 군의 동형사상`

(2)는 집합값을 말하지만 직접 증명은 아벨 군으로 쓰여 있다. 이를 몰래 집합으로 바꾸지 않고 별도 원문 검토 사항으로 기록한다.

이전 표현과의 비교: `동형사상 아벨 군`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 원문 자체의 범위 충돌은 번역 수정과 구별한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-346

원문 표현: `This proves $\kappa$ is injective`

선택한 번역: `이로써 $\kappa$가 단사임을 보였다`

주사형·분사형을 단사로 고친다. 층화에서 영이 된 절단이 피복에서 영이 되고 기하점 위의 근방으로 당겨져 줄기에서 영이 되는 논증을 모두 보존한다.

이전 표현과의 비교: `분사형 / 주입성`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 원문의 세 단계와 참조 보조정리로 의미를 확인했다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-347

원문 표현: `quotient in`

선택한 번역: `에서의 몫`

전층 범주의 몫과 그 층화를 구분한다. 층의 전사성을 대역 절단의 전사성으로 오인하지 않는다.

이전 표현과의 비교: `전층에서 함자와 동일`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 표시된 두 몫의 줄기와 영층의 관계를 유지한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-348

원문 표현: `is injective (resp.\ surjective) if and only if`

선택한 번역: `단사적일(각각 전사적일) 필요충분조건`

필요충분조건을 깨진 문장으로 두지 않는다. 모든 기하점이라는 양화 범위를 두 성질 모두에 적용한다.

이전 표현과의 비교: `주사형이다 모두를 위해`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 공식 정리의 정확한 범위를 사용했다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-349

원문 표현: `restrictions of $s$`

선택한 번역: `그 위에서 $s$의 제한들은`

각 점에서 고른 에탈 근방들이 전체 피복을 이루고 그 위의 제한이 상에 들어간다는 국소 전사성 논증이다. 원래 U에서 이미 전역 원상이 있다고 강화하지 않는다.

이전 표현과의 비교: `고치다 / 일부에게는`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 원문이 요구하는 국소 원상의 존재를 보존한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-350

원문 표현: `is conservative`

선택한 번역: `보수적이라는 뜻이다`

정치적·일상적 뜻이 아니라 점들의 족이 동형사상을 검출한다는 성질이다. 실제로 읽은 sites.tex 정의를 선택 기록에 묶는다.

이전 표현과의 비교: `점수가 충분하다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 한국어 학술 용례의 별도 입증은 미완료이며 원문 정의로 의미를 고정한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-351

원문 표현: `any geometric point of any`

선택한 번역: `임의의 스킴`

큰 사이트에서는 밑스킴만이 아니라 모든 대상의 모든 기하점을 사용한다. 제한한 작은 사이트 위의 줄기라는 정의를 온전히 남긴다.

이전 표현과의 비교: `임의의 기하점에서라는 잘린 문장`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: T와 S 및 작은·큰 사이트의 역할을 따로 확인했다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-352

원문 표현: `one to one correspondence`

선택한 번역: `일대일 대응`

사이트의 점과 대응 토포스의 점의 관계로 (1)만 증명하면 된다는 환원을 보존한다.

이전 표현과의 비교: `사이트의 점과 점 사이`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 동형사상이라는 최종 결론을 점의 문자 그대로의 동일성으로 강화하지 않는다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-353

원문 표현: `(a) $u(S)`

선택한 번역: `(a) $u(S)`

번역에서 사라진 조건 번호 (a)를 복원한다. 세 가지 함자 성질과 이어지는 열린 부분스킴·서로소 합 논증은 모두 남긴다.

이전 표현과의 비교: `()`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 일반 문자의 결손이며 수학 식별자나 공식 명제를 수정한 것이 아니다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-354

원문 표현: `with $U$ affine`

선택한 번역: `이고 $U$가 아핀`

관계라는 오역을 아핀이라는 가정으로 되돌린다. 이후 유한 분리 확대의 유한 곱과 에탈 국소 분해가 이 경우에 적용됨을 유지한다.

이전 표현과의 비교: `U 관계`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 기하적 가정의 누락 복원이다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-355

원문 표현: `has no point lying over $s$`

선택한 번역: `에는 $s$ 위에 놓인 점이 없다`

기존 번역은 없다라는 부정을 잃었다. 이어지는 u(W)가 빈집합이라는 결론을 받치는 부정을 복원한다.

이전 표현과의 비교: `s 위에 있는 지점이다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 명시적인 부정과 그 결론의 관계를 원문에서 확인했다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-356

원문 표현: `a finite set with $n$ element`

선택한 번역: `원소가 $n$개인 유한 집합`

왼쪽과 오른쪽의 올을 비교하여 원소 수를 얻는 논증을 문장으로 복원한다. 집합이 유한하다는 말만 남기지 않는다.

이전 표현과의 비교: `유한하다는 것을 알 수 있다 집합`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: n의 조건과 u(V)의 비어 있지 않음을 보존한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-357

원문 표현: `finite nonempty set`

선택한 번역: `비어 있지 않은 유한 집합`

쌍대 필터 극한의 비공집합성에 필요한 유한성과 비공집합성을 둘 다 유지한다.

이전 표현과의 비교: `공동 필터링`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 극한과 여극한의 방향을 바꾸지 않는다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-358

원문 표현: `functorial bijective map`

선택한 번역: `함자적인 전단사 사상`

기능적이라는 일상어를 함자적으로 고친다. 아핀 대상에서 구성하고 선택에 무관함과 함자성을 구별한다.

이전 표현과의 비교: `기능적 전단사`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 함자성의 세부 증명은 원문처럼 생략한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-359

원문 표현: `section $\sigma : V`

선택한 번역: `절단 $\sigma : V`

절이라는 오역을 절단으로 고친다. 다만 원문이 pr_U라고 쓴 투영의 아래첨자는 유형상 의심되어도 바꾸지 않는다.

이전 표현과의 비교: `에이절`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 수학적 원문 정정과 번역 정정을 분리한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-360

원문 표현: `independent of the choice`

선택한 번역: `선택에 무관함`

두 근방의 공통 세분을 사용하여 한 사상에 대한 호환성 확인으로 환원하는 구조를 보존한다.

이전 표현과의 비교: `선택 중 하나라는 끊긴 문장`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 명시된 등식의 운반 사상 누락 가능성은 별도 기록한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-361

원문 표현: `may not be connected`

선택한 번역: `연결이 아닐 수 있으므로`

연결이 아닐 수 있어 분해가 유일하지 않고 그림 전체가 바로 가환하지 않을 수 있다는 이유를 보존한다.

이전 표현과의 비교: `독특하지 마십시오`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 가능성을 무조건적인 비연결성이나 비유일성으로 강화하지 않는다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-362

원문 표현: `left square and the outer rectangle commute`

선택한 번역: `왼쪽 정사각형과 바깥 직사각형이 가환`

통근을 가환으로 고친다. 열린 근방으로 제한한 뒤 얻는 가환성과 원래 그림의 비가환 가능성을 구분한다.

이전 표현과의 비교: `정사각형과 직사각형이 통근`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 실제로 읽은 KMS 가환그림 용례와 원문 도표의 경로 비교에 근거한다.

공식 원문 전체 문맥과 대조한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.


