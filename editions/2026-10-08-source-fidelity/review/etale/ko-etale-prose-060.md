[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-060

`section-kummer`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2818)

두 위상의 쿠머 완전열, 두 반복 증명, 가역층과 자명화의 쌍, 동형류의 군, 체흐와 토르서의 두 구성 및 다섯 검증 사항을 모두 복원한다.

### 공식 원문

```tex
\section{Kummer theory}
\label{section-kummer}

\noindent
Let $n \in \mathbf{N}$ and consider the functor $\mu_n$ defined by
$$
\begin{matrix}
\Sch^{opp} & \longrightarrow & \textit{Ab} \\
S & \longmapsto &
\mu_n(S)
=
\{t \in \Gamma(S, \mathcal{O}_S^*) \mid t^n = 1 \}.
\end{matrix}
$$
By
Groupoids, Example \ref{groupoids-example-roots-of-unity}
this is a representable functor, and the scheme representing it
is denoted $\mu_n$ also. By
Lemma \ref{lemma-representable-sheaf-fpqc}
this functor satisfies the sheaf condition for the fpqc topology
(in particular, it also satisfies the sheaf condition for the
\'etale, Zariski, etc topology).

\begin{lemma}
\label{lemma-kummer-sequence}
If $n\in \mathcal{O}_S^*$ then
$$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$
is a short exact sequence of sheaves on both the small and
big \'etale site of $S$.
\end{lemma}

\begin{proof}
By definition the sheaf $\mu_{n, S}$ is the kernel of the map
$(\cdot)^n$. Hence it suffices to show that the last map is surjective.
Let $U$ be a scheme over $S$. Let
$f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$.
We need to show that we can find an \'etale cover of
$U$ over the members of which the restriction of $f$ is an $n$th power.
Set
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
(See
Constructions, Section \ref{constructions-section-spec-via-glueing} or
\ref{constructions-section-spec}
for a discussion of the relative spectrum.)
Let $\Spec(A) \subset U$ be an affine open, and say $f|_{\Spec(A)}$ corresponds
to the unit $a \in A^*$. Then $\pi^{-1}(\Spec(A)) = \Spec(B)$ with
$B = A[T]/(T^n - a)$. The ring map $A \to B$ is finite free of rank $n$,
hence it is faithfully flat, and hence we conclude that
$\Spec(B) \to \Spec(A)$ is surjective. Since this holds for every
affine open in $U$ we conclude that $\pi$ is surjective.
In addition, $n$ and $T^{n - 1}$ are invertible in $B$, so
$nT^{n-1} \in B^*$ and the ring map $A \to B$ is standard \'etale,
in particular \'etale. Since this holds for every affine open of $U$
we conclude that $\pi$ is \'etale. Hence
$\mathcal{U} = \{\pi : U' \to U\}$ is an \'etale covering.
Moreover, $f|_{U'} = (f')^n$ where $f'$ is the class of $T$
in $\Gamma(U', \mathcal{O}_{U'}^*)$, so $\mathcal{U}$ has the desired property.
\end{proof}

\begin{remark}
\label{remark-no-kummer-sequence-zariski}
Lemma \ref{lemma-kummer-sequence} is false when ``\'etale'' is replaced
with ``Zariski''.
Since the \'etale topology is coarser than the smooth topology, see
Topologies, Lemma \ref{topologies-lemma-zariski-etale-smooth}
it follows that the sequence is also exact in the smooth topology.
\end{remark}

\noindent
By
Theorem \ref{theorem-picard-group}
and
Lemma \ref{lemma-kummer-sequence}
and general properties of cohomology we obtain
the long exact cohomology sequence
$$
\xymatrix{
0 \ar[r] &
H_\etale^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_\etale^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_\etale^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$
at least if $n$ is invertible on $S$. When $n$ is not invertible on $S$
we can apply the following lemma.

\begin{lemma}
\label{lemma-kummer-sequence-syntomic}
For any $n \in \mathbf{N}$ the sequence
$$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$
is a short exact sequence of sheaves on the site
$(\Sch/S)_{fppf}$ and $(\Sch/S)_{syntomic}$.
\end{lemma}

\begin{proof}
By definition the sheaf $\mu_{n, S}$ is the kernel of the map
$(\cdot)^n$. Hence it suffices to show that the last map is surjective.
Since the syntomic topology is weaker than the fppf topology, see
Topologies, Lemma \ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf},
it suffices to prove this for the syntomic topology.
Let $U$ be a scheme over $S$. Let
$f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$.
We need to show that we can find a syntomic cover of
$U$ over the members of which the restriction of $f$ is an $n$th power.
Set
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
(See
Constructions, Section \ref{constructions-section-spec-via-glueing} or
\ref{constructions-section-spec}
for a discussion of the relative spectrum.)
Let $\Spec(A) \subset U$ be an affine open, and say $f|_{\Spec(A)}$ corresponds
to the unit $a \in A^*$. Then $\pi^{-1}(\Spec(A)) = \Spec(B)$ with
$B = A[T]/(T^n - a)$. The ring map $A \to B$ is finite free of rank $n$,
hence it is faithfully flat, and hence we conclude that
$\Spec(B) \to \Spec(A)$ is surjective. Since this holds for every
affine open in $U$ we conclude that $\pi$ is surjective.
In addition, $B$ is a global relative complete intersection over $A$, so
the ring map $A \to B$ is standard syntomic,
in particular syntomic. Since this holds for every affine open of $U$
we conclude that $\pi$ is syntomic. Hence
$\mathcal{U} = \{\pi : U' \to U\}$ is a syntomic covering.
Moreover, $f|_{U'} = (f')^n$ where $f'$ is the class of $T$
in $\Gamma(U', \mathcal{O}_{U'}^*)$, so $\mathcal{U}$ has the desired property.
\end{proof}

\begin{remark}
\label{remark-no-kummer-sequence-smooth-etale-zariski}
Lemma \ref{lemma-kummer-sequence-syntomic}
is false for the smooth, \'etale, or Zariski topology.
\end{remark}

\noindent
By
Theorem \ref{theorem-picard-group}
and
Lemma \ref{lemma-kummer-sequence-syntomic}
and general properties of cohomology we obtain
the long exact cohomology sequence
$$
\xymatrix{
0 \ar[r] &
H_{fppf}^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_{fppf}^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_{fppf}^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$
for any scheme $S$ and any integer $n$. Of course there is a similar sequence
with syntomic cohomology.

\medskip\noindent
Let $n \in \mathbf{N}$ and let $S$ be any scheme.
There is another more direct way to describe the first cohomology group with
values in $\mu_n$. Consider pairs
$(\mathcal{L}, \alpha)$ where $\mathcal{L}$ is an invertible sheaf on $S$
and $\alpha : \mathcal{L}^{\otimes n} \to \mathcal{O}_S$ is a trivialization
of the $n$th tensor power of $\mathcal{L}$.
Let $(\mathcal{L}', \alpha')$ be a second such pair.
An isomorphism $\varphi : (\mathcal{L}, \alpha) \to (\mathcal{L}', \alpha')$
is an isomorphism $\varphi : \mathcal{L} \to \mathcal{L}'$ of invertible
sheaves such that the diagram
$$
\xymatrix{
\mathcal{L}^{\otimes n} \ar[d]_{\varphi^{\otimes n}} \ar[r]_\alpha &
\mathcal{O}_S \ar[d]^1 \\
(\mathcal{L}')^{\otimes n} \ar[r]^{\alpha'} &
\mathcal{O}_S \\
}
$$
commutes. Thus we have
\begin{equation}
\label{equation-isomorphisms-pairs}
\mathit{Isom}_S((\mathcal{L}, \alpha), (\mathcal{L}', \alpha'))
=
\left\{
\begin{matrix}
\emptyset & \text{if} & \text{they are not isomorphic} \\
H^0(S, \mu_{n, S})\cdot \varphi & \text{if} &
\varphi \text{ isomorphism of pairs}
\end{matrix}
\right.
\end{equation}
Moreover, given two pairs $(\mathcal{L}, \alpha)$, $(\mathcal{L}', \alpha')$
the tensor product
$$
(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')
=
(\mathcal{L} \otimes \mathcal{L}', \alpha \otimes \alpha')
$$
is another pair. The pair $(\mathcal{O}_S, 1)$ is an identity for this
tensor product operation, and an inverse is given by
$$
(\mathcal{L}, \alpha)^{-1} = (\mathcal{L}^{\otimes -1}, \alpha^{\otimes -1}).
$$
Hence the collection of isomorphism classes of pairs forms an abelian group.
Note that
$$
(\mathcal{L}, \alpha)^{\otimes n}
=
(\mathcal{L}^{\otimes n}, \alpha^{\otimes n})
\xrightarrow{\alpha}
(\mathcal{O}_S, 1)
$$
is an isomorphism
hence every element of this group has order dividing $n$. We warn the reader
that this group is in general {\bf not} the $n$-torsion in $\Pic(S)$.

\begin{lemma}
\label{lemma-describe-h1-mun}
Let $S$ be a scheme. There is a canonical identification
$$
H_\etale^1(S, \mu_n) =
\text{group of pairs }(\mathcal{L}, \alpha)\text{ up to isomorphism as above}
$$
if $n$ is invertible on $S$. In general we have
$$
H_{fppf}^1(S, \mu_n) =
\text{group of pairs }(\mathcal{L}, \alpha)\text{ up to isomorphism as above}.
$$
The same result holds with fppf replaced by syntomic.
\end{lemma}

\begin{proof}
We first prove the second isomorphism.
Let $(\mathcal{L}, \alpha)$ be a pair as above.
Choose an affine open covering $S = \bigcup U_i$ such that
$\mathcal{L}|_{U_i} \cong \mathcal{O}_{U_i}$. Say $s_i \in \mathcal{L}(U_i)$
is a generator. Then $\alpha(s_i^{\otimes n}) = f_i \in \mathcal{O}_S^*(U_i)$.
Writing $U_i = \Spec(A_i)$ we see there exists a global
relative complete intersection $A_i \to B_i = A_i[T]/(T^n - f_i)$
such that $f_i$ maps to an $n$th power in $B_i$. In other words, setting
$V_i = \Spec(B_i)$ we obtain a syntomic covering
$\mathcal{V} = \{V_i \to S\}_{i \in I}$ and trivializations
$\varphi_i : (\mathcal{L}, \alpha)|_{V_i} \to (\mathcal{O}_{V_i}, 1)$.

\medskip\noindent
We will use this result (the existence of the covering $\mathcal{V}$)
to associate to this pair a cohomology class in
$H^1_{syntomic}(S, \mu_{n, S})$. We give two (equivalent) constructions.

\medskip\noindent
First construction: using {\v C}ech cohomology.
Over the double overlaps $V_i \times_S V_j$ we have the isomorphism
$$
(\mathcal{O}_{V_i \times_S V_j}, 1)
\xrightarrow{\text{pr}_0^*\varphi_i^{-1}}
(\mathcal{L}|_{V_i \times_S V_j}, \alpha|_{V_i \times_S V_j})
\xrightarrow{\text{pr}_1^*\varphi_j}
(\mathcal{O}_{V_i \times_S V_j}, 1)
$$
of pairs. By (\ref{equation-isomorphisms-pairs}) this is given by an
element $\zeta_{ij} \in \mu_n(V_i \times_S V_j)$. We omit the verification
that these $\zeta_{ij}$'s give a $1$-cocycle, i.e., give
an element $(\zeta_{i_0i_1}) \in \check C(\mathcal{V}, \mu_n)$
with $d(\zeta_{i_0i_1}) = 0$. Thus its class is an element in
$\check H^1(\mathcal{V}, \mu_n)$ and by
Theorem \ref{theorem-cech-ss}
it maps to a cohomology class in $H^1_{syntomic}(S, \mu_{n, S})$.

\medskip\noindent
Second construction: Using torsors. Consider the presheaf
$$
\mu_n(\mathcal{L}, \alpha) :
U
\longmapsto
\mathit{Isom}_U((\mathcal{O}_U, 1), (\mathcal{L}, \alpha)|_U)
$$
on $(\Sch/S)_{syntomic}$.
We may view this as a subpresheaf of
$\SheafHom_\mathcal{O}(\mathcal{O}, \mathcal{L})$ (internal hom
sheaf, see
Modules on Sites, Section \ref{sites-modules-section-internal-hom}).
Since the conditions defining this subpresheaf are local, we see that it is
a sheaf.
By (\ref{equation-isomorphisms-pairs}) this sheaf has a free action of
the sheaf $\mu_{n, S}$. Hence the only thing we have to check is that
it locally has sections. This is true because of the existence of the
trivializing cover $\mathcal{V}$. Hence $\mu_n(\mathcal{L}, \alpha)$
is a $\mu_{n, S}$-torsor and by
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-torsors-h1}
we obtain a corresponding element of $H^1_{syntomic}(S, \mu_{n, S})$.

\medskip\noindent
Ok, now we have to still show the following
\begin{enumerate}
\item The two constructions give the same cohomology class.
\item Isomorphic pairs give rise to the same cohomology class.
\item The cohomology class of
$(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')$
is the sum of the cohomology classes of
$(\mathcal{L}, \alpha)$ and $(\mathcal{L}', \alpha')$.
\item If the cohomology class is trivial, then the pair is trivial.
\item Any element of $H^1_{syntomic}(S, \mu_{n, S})$ is the
cohomology class of a pair.
\end{enumerate}
We omit the proof of (1). Part (2) is clear from the second construction,
since isomorphic torsors give the same cohomology classes.
Part (3) is clear from the first construction, since the resulting
{\v C}ech classes add up. Part (4) is clear from the second construction
since a torsor is trivial if and only if it has a global section, see
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-trivial-torsor}.

\medskip\noindent
Part (5) can be seen as follows (although a direct proof would be
preferable). Suppose $\xi \in H^1_{syntomic}(S, \mu_{n, S})$.
Then $\xi$ maps to an element
$\overline{\xi} \in H^1_{syntomic}(S, \mathbf{G}_{m, S})$
with $n \overline{\xi} = 0$. By
Theorem \ref{theorem-picard-group}
we see that $\overline{\xi}$ corresponds to an invertible sheaf $\mathcal{L}$
whose $n$th tensor power is isomorphic to $\mathcal{O}_S$.
Hence there exists a pair $(\mathcal{L}, \alpha')$ whose cohomology
class $\xi'$ has the same image $\overline{\xi'}$ in
$H^1_{syntomic}(S, \mathbf{G}_{m, S})$. Thus it suffices to show
that $\xi - \xi'$ is the class of a pair. By construction, and the
long exact cohomology sequence above, we see that
$\xi - \xi' = \partial(f)$ for some $f \in H^0(S, \mathcal{O}_S^*)$.
Consider the pair $(\mathcal{O}_S, f)$. We omit the verification
that the cohomology class of this pair is $\partial(f)$, which
finishes the proof of the first identification (with fppf replaced
with syntomic).

\medskip\noindent
To see the first, note that if $n$ is invertible on $S$, then the
covering $\mathcal{V}$ constructed in the first part of the proof
is actually an \'etale covering (compare with the proof of
Lemma \ref{lemma-kummer-sequence}). The rest of the proof is independent
of the topology, apart from the very last argument which uses that
the Kummer sequence is exact, i.e., uses Lemma \ref{lemma-kummer-sequence}.
\end{proof}







```

### 이전 번역

```tex
\section{커머 이론} \label{etale-cohomology-section-kummer}

\noindent
$n \in \mathbf{N}$라고 하고 다음과 같이 정의된 함자 $\mu_n$를 고려한다.
$$
\begin{matrix}
\Sch^{opp} & \longrightarrow & \textit{Ab} \\
S & \longmapsto &
\mu_n(S)
=
\{t \in \Gamma(S, \mathcal{O}_S^*) \mid t^n = 1 \}.
\end{matrix}
$$
에 의해
그룹체, 예 \ref{groupoids-example-roots-of-unity}
이것은 표현 가능한 함자이고, 이를 표현하는 스킴
$\mu_n$로도 표시된다. 에 의해
보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc}
이 함자는 fpqc 위상에 대한 층 조건을 충족한다.
(특히, 층 조건을 만족한다.
에탈, 자리스키 등 위상).

\begin{lemma} \label{etale-cohomology-lemma-kummer-sequence} 만약 $n\in \mathcal{O}_S^*$이면 $$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$는 $S$의 크고 작은 에탈 사이트에서 층의 짧은 완전열이다. \end{lemma}

\begin{proof}
정의에 의해 층 $\mu_{n, S}$는 지도의 핵이다.
$(\cdot)^n$. 따라서 마지막 지도가 전사임을 보여주는 것으로 충분한다.
$U$를 $S$에 대한 스킴으로 설정한다. 허락하다
$f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$.
우리는 에탈 표지를 찾을 수 있다는 것을 보여줘야 한다.
$U$제한이 있는 회원에 대하여$f$은$n$번째 힘.
두자
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
(보다
건설, 절 \ref{constructions-section-spec-via-glueing} 또는
\ref{constructions-section-spec}
상대 스펙트럼에 대한 논의를 위해.)
$\Spec(A) \subset U$를 아핀 개방형으로 두고 $f|_{\Spec(A)}$에 해당한다고 가정한다.
$a \in A^*$ 단위로. 그런 다음 $\pi^{-1}(\Spec(A)) = \Spec(B)$
$B = A[T]/(T^n - a)$. 환 맵 $A \to B$은 랭크 $n$가 없는 유한한 맵이다.
따라서 그것은 충실히 평탄이므로 다음과 같이 결론을 내립니다.
$\Spec(B) \to \Spec(A)$는 전사이다. 이는 모든 경우에 적용되므로
아핀 열린부분 에서 $U$ 우리는 $\pi$가 전사라고 결론을 내립니다.
또한 $n$와 $T^{n - 1}$는 $B$에서 반전이 가능하므로
$nT^{n-1} \in B^*$ 그리고 환 지도 $A \to B$는 에탈이 표준이고,
특히 에탈. 이는 $U$의 모든 아핀 개방에 대해 유지되므로
우리는 $\pi$이 에탈이라고 결론을 내립니다. 따라서
$\mathcal{U} = \{\pi : U' \to U\}$은 에탈 피복이다.
또한 $f|_{U'} = (f')^n$ 여기서 $f'$는 $T$의 클래스이다.
$\Gamma(U', \mathcal{O}_{U'}^*)$에 있으므로 $\mathcal{U}$에는 원하는 성질이 있다.
\end{proof}

\begin{remark} \label{etale-cohomology-remark-no-kummer-sequence-zariski} 보조정리 \ref{etale-cohomology-lemma-kummer-sequence}는 ``에탈''을 ``Zariski''로 바꾸면 거짓이다. 에탈 위상은 부드러운 위상보다 거칠기 때문에 위상, 보조정리 \ref{topologies-lemma-zariski-etale-smooth}를 참조하라. 이는 부드러운 위상에서도 시퀀스가 ​​정확하다는 것을 의미한다. \end{remark}

\noindent 정리 \ref{etale-cohomology-theorem-picard-group} 및 보조정리 \ref{etale-cohomology-lemma-kummer-sequence} 및 코호몰로지의 일반 성질에 의해 길고 정확한 코호몰로지 시퀀스를 얻습니다. $$
\xymatrix{
0 \ar[r] &
H_\etale^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_\etale^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_\etale^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$ 적어도 $n$가 $S$에서 반전 가능한 경우이다. $n$가 $S$에서 반전될 수 없는 경우 다음 보조정리를 적용할 수 있다.

\begin{lemma} \label{etale-cohomology-lemma-kummer-sequence-syntomic} 임의의 $n \in \mathbf{N}$에 대해 시퀀스 $$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$는 사이트 $(\Sch/S)_{fppf}$에 있는 층의 짧은 완전열이고 $(\Sch/S)_{syntomic}$. \end{lemma}

\begin{proof}
정의에 의해 층 $\mu_{n, S}$는 지도의 핵이다.
$(\cdot)^n$. 따라서 마지막 지도가 전사임을 보여주는 것으로 충분한다.
신토믹 위상은 fppf 위상보다 약하므로 다음을 참조하라.
위상, 보조정리 \ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf},
신토믹 위상에 대해 이를 증명하는 것으로 충분한다.
$U$를 $S$에 대한 스킴으로 설정한다. 허락하다
$f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$.
우리는 다음의 구문적 표지를 찾을 수 있다는 것을 보여줘야 한다.
$U$제한이 있는 회원에 대하여$f$은$n$번째 힘.
두자
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
(보다
건설, 절 \ref{constructions-section-spec-via-glueing} 또는
\ref{constructions-section-spec}
상대 스펙트럼에 대한 논의를 위해.)
$\Spec(A) \subset U$를 아핀 개방형으로 두고 $f|_{\Spec(A)}$에 해당한다고 가정한다.
$a \in A^*$ 단위로. 그런 다음 $\pi^{-1}(\Spec(A)) = \Spec(B)$
$B = A[T]/(T^n - a)$. 환 맵 $A \to B$은 랭크 $n$가 없는 유한한 맵이다.
따라서 그것은 충실히 평탄이므로 다음과 같이 결론을 내립니다.
$\Spec(B) \to \Spec(A)$는 전사이다. 이는 모든 경우에 적용되므로
아핀 열린부분 에서 $U$ 우리는 $\pi$가 전사라고 결론을 내립니다.
또한 $B$는 $A$에 대한 전역 상대 완전 교차점이므로
환 맵 $A \to B$은 표준 구문이다.
특히 신토믹. 이는 $U$의 모든 아핀 개방에 대해 유지되므로
우리는 $\pi$가 구문론적이라고 결론을 내립니다. 따라서
$\mathcal{U} = \{\pi : U' \to U\}$은 구문론적 피복이다.
또한 $f|_{U'} = (f')^n$ 여기서 $f'$는 $T$의 클래스이다.
$\Gamma(U', \mathcal{O}_{U'}^*)$에 있으므로 $\mathcal{U}$에는 원하는 성질이 있다.
\end{proof}

\begin{remark} \label{etale-cohomology-remark-no-kummer-sequence-smooth-etale-zariski} 보조정리 \ref{etale-cohomology-lemma-kummer-sequence-syntomic}는 매끄러운, 에탈 또는 Zariski 위상에 대해 거짓이다. \end{remark}

\noindent 정리 \ref{etale-cohomology-theorem-picard-group} 및 보조정리 \ref{etale-cohomology-lemma-kummer-sequence-syntomic} 및 코호몰로지의 일반 성질에 의해 길고 정확한 코호몰로지 시퀀스를 얻습니다. $$
\xymatrix{
0 \ar[r] &
H_{fppf}^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_{fppf}^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_{fppf}^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$ 임의의 스킴 $S$ 및 임의의 정수 $n$에 대해. 물론 신토믹 코호몰로지와 비슷한 순서가 있다.

\medskip\noindent
$n \in \mathbf{N}$로 하고 $S$는 임의의 스킴으로 둡니다.
첫 번째 코호몰로지 군을 설명하는 또 다른 더 직접적인 방법이 있다.
$\mu_n$의 값이다. 쌍을 고려하십시오
$(\mathcal{L}, \alpha)$ 여기서 $\mathcal{L}$는 $S$의 가역층이다.
그리고 $\alpha : \mathcal{L}^{\otimes n} \to \mathcal{O}_S$는 사소화이다.
~의$n$텐서 파워의$\mathcal{L}$.
$(\mathcal{L}', \alpha')$이 두 번째 쌍이라고 가정한다.
동형사상 $\varphi : (\mathcal{L}, \alpha) \to (\mathcal{L}', \alpha')$
는 동형사상 $\varphi : \mathcal{L} \to \mathcal{L}'$ 이다.
층 다이어그램은 다음과 같습니다.
$$
\xymatrix{
\mathcal{L}^{\otimes n} \ar[d]_{\varphi^{\otimes n}} \ar[r]_\alpha &
\mathcal{O}_S \ar[d]^1 \\
(\mathcal{L}')^{\otimes n} \ar[r]^{\alpha'} &
\mathcal{O}_S \\
}
$$
통근. 따라서 우리는
\begin{equation}
\label{etale-cohomology-equation-isomorphisms-pairs}
\mathit{Isom}_S((\mathcal{L}, \alpha), (\mathcal{L}', \alpha'))
=
\left\{
\begin{matrix}
\emptyset & \text{만약에} & \text{동형이 아닙니다} \\
H^0(S, \mu_{n, S})\cdot \varphi & \text{만약에} &
\varphi \text{ 동형사상 쌍}
\end{matrix}
\right.
\end{equation}
또한, 두 쌍의 $(\mathcal{L}, \alpha)$, $(\mathcal{L}', \alpha')$가 주어지면
텐서곱
$$
(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')
=
(\mathcal{L} \otimes \mathcal{L}', \alpha \otimes \alpha')
$$
또 다른 쌍이다. $(\mathcal{O}_S, 1)$ 쌍은 이에 대한 ID이다.
텐서곱 연산을 수행하고 그 역은 다음과 같이 주어진다.
$$
(\mathcal{L}, \alpha)^{-1} = (\mathcal{L}^{\otimes -1}, \alpha^{\otimes -1}).
$$
따라서 동형사상 클래스 쌍의 모음은 아벨 군을 형성한다.
참고하세요
$$
(\mathcal{L}, \alpha)^{\otimes n}
=
(\mathcal{L}^{\otimes n}, \alpha^{\otimes n})
\xrightarrow{\alpha}
(\mathcal{O}_S, 1)
$$
동형사상이다.
따라서 이 그룹의 모든 요소는 $n$로 구분되는 순서를 갖습니다. 우리는 독자에게 경고합니다
이 그룹은 일반적으로{\bf~ 아니다}그만큼$n$- 비틀림$\Pic(S)$.

\begin{lemma}
\label{etale-cohomology-lemma-describe-h1-mun}
$S$를 스킴으로 설정한다. 표준 식별이 있다.
$$
H_\etale^1(S, \mu_n) =
\text{쌍 그룹 }(\mathcal{L}, \alpha)\text{ 최대 동형사상 위와 같음}
$$
$n$가 $S$에서 반전 가능한 경우. 일반적으로 우리는
$$
H_{fppf}^1(S, \mu_n) =
\text{쌍 그룹 }(\mathcal{L}, \alpha)\text{ 최대 동형사상 위와 같습니다}.
$$
fppf를 신토믹으로 대체해도 동일한 결과가 유지된다.
\end{lemma}

\begin{proof}
먼저 두 번째 동형사상을 증명한다.
$(\mathcal{L}, \alpha)$를 위와 같이 쌍으로 둡니다.
다음과 같은 아핀 오픈 피복 $S = \bigcup U_i$을 선택한다.
$\mathcal{L}|_{U_i} \cong \mathcal{O}_{U_i}$. $s_i \in \mathcal{L}(U_i)$라고 말하세요.
발전기이다. 그런 다음 $\alpha(s_i^{\otimes n}) = f_i \in \mathcal{O}_S^*(U_i)$.
$U_i = \Spec(A_i)$라고 쓰면 글로벌이 존재한다는 것을 알 수 있다.
상대 완전 교차점 $A_i \to B_i = A_i[T]/(T^n - f_i)$
그렇게$f_i$에 매핑$n$번째 전원$B_i$. 즉, 설정
$V_i = \Spec(B_i)$ 신토믹 피복을 얻습니다.
$\mathcal{V} = \{V_i \to S\}_{i \in I}$ 및 사소화
$\varphi_i : (\mathcal{L}, \alpha)|_{V_i} \to (\mathcal{O}_{V_i}, 1)$.

\medskip\noindent 이 결과(피복 $\mathcal{V}$의 존재)를 사용하여 이 쌍에 $H^1_{syntomic}(S, \mu_{n, S})$의 코호몰로지 클래스를 연결한다. 우리는 두 가지 (동등한) 구성을 제공한다.

\medskip\noindent 첫 번째 구성: čech 코호몰로지 사용. 이중 중첩 $V_i \times_S V_j$에 대해 동형사상 $$
(\mathcal{O}_{V_i \times_S V_j}, 1)
\xrightarrow{\text{pr}_0^*\varphi_i^{-1}}
(\mathcal{L}|_{V_i \times_S V_j}, \alpha|_{V_i \times_S V_j})
\xrightarrow{\text{pr}_1^*\varphi_j}
(\mathcal{O}_{V_i \times_S V_j}, 1)
$$ 쌍이 있다. (\ref{etale-cohomology-equation-isomorphisms-pairs})에 의해 이는 $\zeta_{ij} \in \mu_n(V_i \times_S V_j)$ 요소에 의해 제공된다. 우리는 이러한 $\zeta_{ij}$가 $1$-코사이클을 제공한다는 확인을 생략한다. 즉, 요소 ​​$(\zeta_{i_0i_1}) \in \check C(\mathcal{V}, \mu_n)$에 $d(\zeta_{i_0i_1}) = 0$를 제공한다. 따라서 해당 클래스는 $\check H^1(\mathcal{V}, \mu_n)$의 요소이고 정리 \ref{etale-cohomology-theorem-cech-ss}에 의해 $H^1_{syntomic}(S, \mu_{n, S})$의 코호몰로지 클래스에 매핑된다.

\medskip\noindent
두 번째 구성: 토르서를 사용한다. 전층을 고려해보세요.
$$
\mu_n(\mathcal{L}, \alpha) :
U
\longmapsto
\mathit{Isom}_U((\mathcal{O}_U, 1), (\mathcal{L}, \alpha)|_U)
$$
$(\Sch/S)_{syntomic}$에 있다.
우리는 이것을 다음의 서브프레시프로 볼 수 있다.
$\SheafHom_\mathcal{O}(\mathcal{O}, \mathcal{L})$ (내부 Hom
층, 참조
가군 사이트, 절 \ref{sites-modules-section-internal-hom}).
이 서브프리쉬프를 정의하는 조건은 지역적이므로 다음과 같습니다.
층.
(\ref{etale-cohomology-equation-isomorphisms-pairs})에 의해 이 층에는 다음과 같은 자유 동작이 있다.
층 $\mu_{n, S}$. 그러므로 우리가 확인해야 할 유일한 것은
로컬에는 절이 있다. 이는 의 존재로 인해 사실이다.
표지 $\mathcal{V}$를 평범하게 만듭니다. 그러므로 $\mu_n(\mathcal{L}, \alpha)$
$\mu_{n, S}$-토르서이고
코호몰로지 사이트, 보조정리 \ref{sites-cohomology-lemma-torsors-h1}
$H^1_{syntomic}(S, \mu_{n, S})$의 해당 요소를 얻습니다.

\medskip\noindent 좋다. 이제 다음 \begin{enumerate} \item 두 구성은 동일한 코호몰로지 클래스를 제공한다. \item 동형 쌍은 동일한 코호몰로지 클래스를 생성한다. \item $(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')$의 코호몰로지 클래스는 $(\mathcal{L}, \alpha)$와 $(\mathcal{L}', \alpha')$의 코호몰로지 클래스의 합이다. \item 코호몰로지 클래스가 사소한 경우 쌍도 사소한 것이다. \item $H^1_{syntomic}(S, \mu_{n, S})$의 모든 요소는 쌍의 코호몰로지 클래스이다. \end{enumerate} (1)의 증명을 생략한다. 부분(2)은 두 번째 구성에서 명확한다. 왜냐하면 동형 토서는 동일한 코호몰로지 클래스를 제공하기 때문이다. 부분(3)은 결과로 생성된 čech 클래스가 합산되므로 첫 번째 구성부터 명확한다. 부분(4)은 토르서가 사소하기 때문에 두 번째 구성에서 명확한다. 필요충분조건은 여기에는 대역 절단이 있다. 코호몰로지, 사이트, 보조정리 \ref{sites-cohomology-lemma-trivial-torsor}를 참조하라.

\medskip\noindent
부분(5)은 다음과 같이 볼 수 있습니다(직접 증명은
선택할 만한). $\xi \in H^1_{syntomic}(S, \mu_{n, S})$라고 가정한다.
그런 다음 $\xi$는 요소에 매핑된다.
$\overline{\xi} \in H^1_{syntomic}(S, \mathbf{G}_{m, S})$
$n \overline{\xi} = 0$로. 에 의해
정리 \ref{etale-cohomology-theorem-picard-group}
$\overline{\xi}$가 가역층 $\mathcal{L}$에 해당하는 것을 알 수 있다.
$n$번째 텐서 파워는 $\mathcal{O}_S$와 동형이다.
따라서 코호몰로지를 갖는 $(\mathcal{L}, \alpha')$ 쌍이 존재한다.
클래스 $\xi'$에 동일한 이미지 $\overline{\xi'}$가 있다.
$H^1_{syntomic}(S, \mathbf{G}_{m, S})$. 그래서 보여주기엔 충분해요
$\xi - \xi'$은 쌍의 클래스이다. 건축으로, 그리고
위의 길고 정확한 코호몰로지 시퀀스를 보면
$\xi - \xi' = \partial(f)$ 일부 $f \in H^0(S, \mathcal{O}_S^*)$에 대해.
$(\mathcal{O}_S, f)$ 쌍을 고려해보세요. 검증을 생략합니다
이 쌍의 코호몰로지 클래스는 $\partial(f)$이다.
첫 번째 식별의 증명을 완료합니다(fppf를 교체함)
신토믹과 함께).

\medskip\noindent 첫 번째를 보려면 $n$가 $S$에서 반전 가능하다면 증명의 첫 번째 부분에 구성된 피복 $\mathcal{V}$는 실제로 에탈이다. 피복 (보조정리 \ref{etale-cohomology-lemma-kummer-sequence}의 증명과 비교). 증명의 나머지 부분은 Kummer 수열이 정확하다는 것을 사용하는 마지막 인수를 제외하고 위상과 독립적이다. 즉, 보조정리 \ref{etale-cohomology-lemma-kummer-sequence}을 사용한다. \end{proof}







```

### 수정 번역

```tex
\section{쿠머 이론}
\label{etale-cohomology-section-kummer}

\noindent
$n \in \mathbf{N}$이라 하고 다음 식으로 정의되는 함자 $\mu_n$을 생각하자.
$$
\begin{matrix}
\Sch^{opp} & \longrightarrow & \textit{Ab} \\
S & \longmapsto &
\mu_n(S)
=
\{t \in \Gamma(S, \mathcal{O}_S^*) \mid t^n = 1 \}.
\end{matrix}
$$
준군 스킴 장의 예 \ref{groupoids-example-roots-of-unity}에 의해 이 함자는 표현 가능하며,
이를 표현하는 스킴도 $\mu_n$으로 나타낸다.
보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc}에 의해 이 함자는 fpqc 위상에 대한 층 조건을 만족한다.
특히 에탈 위상, 자리스키 위상 등에서도 층 조건을 만족한다.

\begin{lemma}
\label{etale-cohomology-lemma-kummer-sequence}
$n\in \mathcal{O}_S^*$이면
$$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$
는 $S$의 작은 에탈 사이트와 큰 에탈 사이트 양쪽에서 층의 짧은 완전열이다.
\end{lemma}

\begin{proof}
정의에 의해 층 $\mu_{n, S}$는 사상 $(\cdot)^n$의 핵이다.
따라서 마지막 사상이 전사적임을 보이면 충분하다.
$U$를 $S$ 위의 스킴이라 하고 $f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$라 하자.
$U$의 에탈 피복을 찾아서, 그 각 구성원 위로 제한한 $f$가 $n$제곱이 되도록 할 수 있음을 보여야 한다.
다음과 같이 놓자.
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
상대 스펙트럼에 대해서는 구성 장의 절 \ref{constructions-section-spec-via-glueing} 또는
\ref{constructions-section-spec}를 보라.
아핀 열린 부분 $\Spec(A) \subset U$를 잡고 $f|_{\Spec(A)}$가 단원 $a \in A^*$에 대응한다고 하자.
그러면 $\pi^{-1}(\Spec(A)) = \Spec(B)$이고 $B = A[T]/(T^n - a)$이다.
환 사상 $A \to B$는 계수가 $n$인 유한 자유 사상이므로 충실 평탄하다.
따라서 $\Spec(B) \to \Spec(A)$는 전사적이다.
이것이 $U$의 모든 아핀 열린 부분에서 성립하므로 $\pi$는 전사적이다.
또한 $n$과 $T^{n - 1}$은 $B$에서 가역이므로 $nT^{n-1} \in B^*$이다.
따라서 환 사상 $A \to B$는 표준 에탈이며, 특히 에탈이다.
이것이 $U$의 모든 아핀 열린 부분에서 성립하므로 $\pi$는 에탈이다.
그러므로 $\mathcal{U} = \{\pi : U' \to U\}$는 에탈 피복이다.
더욱이 $f|_{U'} = (f')^n$이다. 여기서 $f'$는 $\Gamma(U', \mathcal{O}_{U'}^*)$ 안의 $T$의 류이다.
따라서 $\mathcal{U}$는 원하는 성질을 갖는다.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-no-kummer-sequence-zariski}
보조정리 \ref{etale-cohomology-lemma-kummer-sequence}에서 ``에탈''을 ``자리스키''로 바꾸면 성립하지 않는다.
에탈 위상은 매끄러운 위상보다 거칠다. 위상 장의 보조정리 \ref{topologies-lemma-zariski-etale-smooth}를 보라.
따라서 이 열은 매끄러운 위상에서도 완전하다.
\end{remark}

\noindent
정리 \ref{etale-cohomology-theorem-picard-group}, 보조정리 \ref{etale-cohomology-lemma-kummer-sequence} 및 코호몰로지의 일반적인 성질로부터
적어도 $n$이 $S$ 위에서 가역이면 다음 긴 코호몰로지 완전열을 얻는다.
$$
\xymatrix{
0 \ar[r] &
H_\etale^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_\etale^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_\etale^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$
$n$이 $S$ 위에서 가역이 아닐 때에는 다음 보조정리를 적용할 수 있다.

\begin{lemma}
\label{etale-cohomology-lemma-kummer-sequence-syntomic}
임의의 $n \in \mathbf{N}$에 대해 열
$$
0 \to
\mu_{n, S} \to
\mathbf{G}_{m, S} \xrightarrow{(\cdot)^n}
\mathbf{G}_{m, S} \to 0
$$
는 사이트 $(\Sch/S)_{fppf}$와 $(\Sch/S)_{syntomic}$ 위에서 층의 짧은 완전열이다.
\end{lemma}

\begin{proof}
정의에 의해 층 $\mu_{n, S}$는 사상 $(\cdot)^n$의 핵이다.
따라서 마지막 사상이 전사적임을 보이면 충분하다.
신토믹 위상은 fppf 위상보다 약하므로, 위상 장의 보조정리
\ref{topologies-lemma-zariski-etale-smooth-syntomic-fppf}에 의해 신토믹 위상에서 이를 증명하면 충분하다.
$U$를 $S$ 위의 스킴이라 하고 $f \in \mathbf{G}_m(U) = \Gamma(U, \mathcal{O}_U^*)$라 하자.
$U$의 신토믹 피복을 찾아서, 그 각 구성원 위로 제한한 $f$가 $n$제곱이 되도록 할 수 있음을 보여야 한다.
다음과 같이 놓자.
$$
U' =
\underline{\Spec}_U(\mathcal{O}_U[T]/(T^n-f))
\xrightarrow{\pi}
U.
$$
상대 스펙트럼에 대해서는 구성 장의 절 \ref{constructions-section-spec-via-glueing} 또는
\ref{constructions-section-spec}를 보라.
아핀 열린 부분 $\Spec(A) \subset U$를 잡고 $f|_{\Spec(A)}$가 단원 $a \in A^*$에 대응한다고 하자.
그러면 $\pi^{-1}(\Spec(A)) = \Spec(B)$이고 $B = A[T]/(T^n - a)$이다.
환 사상 $A \to B$는 계수가 $n$인 유한 자유 사상이므로 충실 평탄하다.
따라서 $\Spec(B) \to \Spec(A)$는 전사적이다.
이것이 $U$의 모든 아핀 열린 부분에서 성립하므로 $\pi$는 전사적이다.
또한 $B$는 $A$ 위의 전역 상대 완전교차이므로 환 사상 $A \to B$는 표준 신토믹이며, 특히 신토믹이다.
이것이 $U$의 모든 아핀 열린 부분에서 성립하므로 $\pi$는 신토믹이다.
따라서 $\mathcal{U} = \{\pi : U' \to U\}$는 신토믹 피복이다.
더욱이 $f|_{U'} = (f')^n$이다. 여기서 $f'$는 $\Gamma(U', \mathcal{O}_{U'}^*)$ 안의 $T$의 류이다.
따라서 $\mathcal{U}$는 원하는 성질을 갖는다.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-no-kummer-sequence-smooth-etale-zariski}
보조정리 \ref{etale-cohomology-lemma-kummer-sequence-syntomic}는 매끄러운 위상, 에탈 위상 또는 자리스키 위상에서는 성립하지 않는다.
\end{remark}

\noindent
정리 \ref{etale-cohomology-theorem-picard-group}, 보조정리 \ref{etale-cohomology-lemma-kummer-sequence-syntomic} 및 코호몰로지의 일반적인 성질로부터
임의의 스킴 $S$와 임의의 정수 $n$에 대해 다음 긴 코호몰로지 완전열을 얻는다.
$$
\xymatrix{
0 \ar[r] &
H_{fppf}^0(S, \mu_{n, S}) \ar[r] &
\Gamma(S, \mathcal{O}_S^*) \ar[r]^{(\cdot)^n} &
\Gamma(S, \mathcal{O}_S^*) \ar@(rd, ul)[rdllllr]
\\
& H_{fppf}^1(S, \mu_{n, S}) \ar[r] &
\Pic(S) \ar[r]^{(\cdot)^n} &
\Pic(S) \ar@(rd, ul)[rdllllr] \\
& H_{fppf}^2(S, \mu_{n, S}) \ar[r] &
\ldots
}
$$
물론 신토믹 코호몰로지에 대해서도 비슷한 열이 있다.

\medskip\noindent
$n \in \mathbf{N}$이라 하고 $S$를 임의의 스킴이라 하자.
$\mu_n$을 계수로 하는 1차 코호몰로지 군을 더 직접적으로 설명하는 또 다른 방법이 있다.
쌍 $(\mathcal{L}, \alpha)$를 생각하자. 여기서 $\mathcal{L}$은 $S$ 위의 가역층이고,
$\alpha : \mathcal{L}^{\otimes n} \to \mathcal{O}_S$는 $\mathcal{L}$의 $n$차 텐서 거듭제곱의 자명화이다.
$(\mathcal{L}', \alpha')$를 이러한 또 다른 쌍이라 하자.
동형사상 $\varphi : (\mathcal{L}, \alpha) \to (\mathcal{L}', \alpha')$이란,
다음 그림을 가환하게 만드는 가역층의 동형사상 $\varphi : \mathcal{L} \to \mathcal{L}'$이다.
$$
\xymatrix{
\mathcal{L}^{\otimes n} \ar[d]_{\varphi^{\otimes n}} \ar[r]_\alpha &
\mathcal{O}_S \ar[d]^1 \\
(\mathcal{L}')^{\otimes n} \ar[r]^{\alpha'} &
\mathcal{O}_S \\
}
$$
따라서 다음을 얻는다.
\begin{equation}
\label{etale-cohomology-equation-isomorphisms-pairs}
\mathit{Isom}_S((\mathcal{L}, \alpha), (\mathcal{L}', \alpha'))
=
\left\{
\begin{matrix}
\emptyset & \text{(두 쌍이} & \text{동형이 아닐 때)} \\
H^0(S, \mu_{n, S})\cdot \varphi & \text{(} &
\varphi \text{가 쌍들의 동형사상일 때)}
\end{matrix}
\right.
\end{equation}
또한 두 쌍 $(\mathcal{L}, \alpha)$, $(\mathcal{L}', \alpha')$가 주어지면 그 텐서곱
$$
(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')
=
(\mathcal{L} \otimes \mathcal{L}', \alpha \otimes \alpha')
$$
도 이러한 쌍이다. 이 텐서곱 연산의 항등원은 쌍 $(\mathcal{O}_S, 1)$이고, 역원은
$$
(\mathcal{L}, \alpha)^{-1} = (\mathcal{L}^{\otimes -1}, \alpha^{\otimes -1}).
$$
로 주어진다. 따라서 쌍들의 동형류 전체는 아벨 군을 이룬다.
다음이 동형사상이라는 점에 주목하자.
$$
(\mathcal{L}, \alpha)^{\otimes n}
=
(\mathcal{L}^{\otimes n}, \alpha^{\otimes n})
\xrightarrow{\alpha}
(\mathcal{O}_S, 1)
$$
그러므로 이 군의 모든 원소의 위수는 $n$을 나눈다.
이 군은 일반적으로 $\Pic(S)$의 $n$-꼬임 부분군과 {\bf 같지 않음}에 주의하자.

\begin{lemma}
\label{etale-cohomology-lemma-describe-h1-mun}
$S$를 스킴이라 하자. $n$이 $S$ 위에서 가역이면 다음과 같은 표준적인 동일시가 있다.
$$
H_\etale^1(S, \mu_n) =
\text{위와 같은 쌍 }(\mathcal{L}, \alpha)\text{의 동형류들이 이루는 군}
$$
일반적으로는 다음이 성립한다.
$$
H_{fppf}^1(S, \mu_n) =
\text{위와 같은 쌍 }(\mathcal{L}, \alpha)\text{의 동형류들이 이루는 군}.
$$
fppf를 신토믹으로 바꾸어도 같은 결과가 성립한다.
\end{lemma}

\begin{proof}
먼저 두 번째 동형사상을 증명하자.
$(\mathcal{L}, \alpha)$를 위와 같은 쌍이라 하자.
$\mathcal{L}|_{U_i} \cong \mathcal{O}_{U_i}$가 되도록 아핀 열린 피복 $S = \bigcup U_i$를 고르고,
$s_i \in \mathcal{L}(U_i)$를 생성원이라 하자.
그러면 $\alpha(s_i^{\otimes n}) = f_i \in \mathcal{O}_S^*(U_i)$이다.
$U_i = \Spec(A_i)$라 쓰면, 전역 상대 완전교차
$A_i \to B_i = A_i[T]/(T^n - f_i)$가 존재하여 $f_i$의 상은 $B_i$에서 $n$제곱이다.
즉, $V_i = \Spec(B_i)$라 놓으면 신토믹 피복 $\mathcal{V} = \{V_i \to S\}_{i \in I}$와
자명화 $\varphi_i : (\mathcal{L}, \alpha)|_{V_i} \to (\mathcal{O}_{V_i}, 1)$를 얻는다.

\medskip\noindent
이 결과, 즉 피복 $\mathcal{V}$의 존재를 이용하여 이 쌍에
$H^1_{syntomic}(S, \mu_{n, S})$의 코호몰로지 류를 대응시키겠다.
동등한 두 가지 구성을 제시한다.

\medskip\noindent
첫 번째 구성은 체흐 코호몰로지를 이용한다.
이중 겹침 $V_i \times_S V_j$ 위에서 다음과 같은 쌍들의 동형사상이 있다.
$$
(\mathcal{O}_{V_i \times_S V_j}, 1)
\xrightarrow{\text{pr}_0^*\varphi_i^{-1}}
(\mathcal{L}|_{V_i \times_S V_j}, \alpha|_{V_i \times_S V_j})
\xrightarrow{\text{pr}_1^*\varphi_j}
(\mathcal{O}_{V_i \times_S V_j}, 1)
$$
식 (\ref{etale-cohomology-equation-isomorphisms-pairs})에 의해 이 동형사상은 원소 $\zeta_{ij} \in \mu_n(V_i \times_S V_j)$로 주어진다.
이 $\zeta_{ij}$들이 $1$-코사이클을 이룬다는 확인은 생략한다.
즉, $d(\zeta_{i_0i_1}) = 0$을 만족하는 원소 $(\zeta_{i_0i_1}) \in \check C(\mathcal{V}, \mu_n)$를 얻는다.
따라서 그 류는 $\check H^1(\mathcal{V}, \mu_n)$의 원소이며,
정리 \ref{etale-cohomology-theorem-cech-ss}에 의해 $H^1_{syntomic}(S, \mu_{n, S})$의 코호몰로지 류로 보내진다.

\medskip\noindent
두 번째 구성은 토르서를 이용한다. $(\Sch/S)_{syntomic}$ 위의 전층
$$
\mu_n(\mathcal{L}, \alpha) :
U
\longmapsto
\mathit{Isom}_U((\mathcal{O}_U, 1), (\mathcal{L}, \alpha)|_U)
$$
를 생각하자. 이를 $\SheafHom_\mathcal{O}(\mathcal{O}, \mathcal{L})$의 부분전층으로 볼 수 있다.
여기서 이는 내부 Hom 층이며, 사이트 위의 가군 장의 절 \ref{sites-modules-section-internal-hom}를 참조하라.
이 부분전층을 정의하는 조건들이 국소적이므로 이는 층이다.
식 (\ref{etale-cohomology-equation-isomorphisms-pairs})에 의해 이 층에는 층 $\mu_{n, S}$가 자유롭게 작용한다.
따라서 남은 것은 국소적으로 절단이 존재함을 확인하는 일뿐이다.
이는 자명화하는 피복 $\mathcal{V}$가 존재하므로 성립한다.
따라서 $\mu_n(\mathcal{L}, \alpha)$는 $\mu_{n, S}$-토르서이고,
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-torsors-h1}에 의해
이에 대응하는 $H^1_{syntomic}(S, \mu_{n, S})$의 원소를 얻는다.

\medskip\noindent
이제 다음 사항들을 더 보여야 한다.
\begin{enumerate}
\item 두 구성은 같은 코호몰로지 류를 준다.
\item 동형인 쌍들은 같은 코호몰로지 류를 준다.
\item $(\mathcal{L}, \alpha) \otimes (\mathcal{L}', \alpha')$의 코호몰로지 류는
$(\mathcal{L}, \alpha)$와 $(\mathcal{L}', \alpha')$의 코호몰로지 류들의 합이다.
\item 코호몰로지 류가 자명하면 그 쌍도 자명하다.
\item $H^1_{syntomic}(S, \mu_{n, S})$의 모든 원소는 어떤 쌍의 코호몰로지 류이다.
\end{enumerate}
(1)의 증명은 생략한다.
(2)는 두 번째 구성으로부터 명백하다. 동형인 토르서는 같은 코호몰로지 류를 주기 때문이다.
(3)은 첫 번째 구성으로부터 명백하다. 얻어지는 체흐 류들이 더해지기 때문이다.
(4)는 두 번째 구성으로부터 명백하다. 토르서가 자명할 필요충분조건은 대역 절단을 갖는 것이기 때문이다.
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-trivial-torsor}를 보라.

\medskip\noindent
(5)는 다음과 같이 볼 수 있다. 다만 직접적인 증명을 주는 편이 더 바람직할 것이다.
$\xi \in H^1_{syntomic}(S, \mu_{n, S})$라 하자.
그러면 $\xi$는 $n \overline{\xi} = 0$을 만족하는 원소
$\overline{\xi} \in H^1_{syntomic}(S, \mathbf{G}_{m, S})$로 보내진다.
정리 \ref{etale-cohomology-theorem-picard-group}에 의해 $\overline{\xi}$는 가역층 $\mathcal{L}$에 대응하며,
그 $n$차 텐서 거듭제곱은 $\mathcal{O}_S$와 동형이다.
따라서 쌍 $(\mathcal{L}, \alpha')$가 존재하여 그 코호몰로지 류 $\xi'$는
$H^1_{syntomic}(S, \mathbf{G}_{m, S})$에서 같은 상 $\overline{\xi'}$를 갖는다.
그러므로 $\xi - \xi'$가 어떤 쌍의 류임을 보이면 충분하다.
구성과 위의 긴 코호몰로지 완전열에 의해, 어떤 $f \in H^0(S, \mathcal{O}_S^*)$에 대해
$\xi - \xi' = \partial(f)$임을 알 수 있다.
쌍 $(\mathcal{O}_S, f)$를 생각하자. 이 쌍의 코호몰로지 류가 $\partial(f)$라는 확인은 생략한다.
이로써 첫 번째 동일시에서 fppf를 신토믹으로 바꾼 경우의 증명이 끝난다.

\medskip\noindent
첫 번째 동일시를 보이려면, $n$이 $S$ 위에서 가역일 때 증명의 처음 부분에서 구성한 피복 $\mathcal{V}$가
실제로 에탈 피복이라는 점을 주목하면 된다. 보조정리 \ref{etale-cohomology-lemma-kummer-sequence}의 증명과 비교하라.
증명의 나머지는 위상에 무관하다. 다만 마지막 논증에서는 쿠머 열이 완전하다는 사실,
즉 보조정리 \ref{etale-cohomology-lemma-kummer-sequence}를 사용한다.
\end{proof}


```

### 원문의 표기와 구별할 사항

- 처음에는 n이 자연수인데 긴 fppf 완전열 뒤에는 임의의 정수라고 하는 원문 범위를 그대로 보존한다.
- 두 번째 동일시를 증명한다고 시작한 뒤 첫 번째 동일시를 끝냈다고 하는 원문의 교차 참조 혼선을 그대로 두고 별도 기록한다.
- xi와 xi-prime의 상을 설명하는 원문의 overline(xi-prime) 표기를 임의로 xi로 바꾸지 않는다.
- 코사이클 조건, 두 구성의 일치, 마지막 연결사상 계산을 생략한다는 원문을 그대로 보존한다. 새 증명으로 채우지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-304

원문 표현: `mu_n representability`

선택한 번역: `단위원근 함자의 표현 가능성과 fpqc 층 조건`

함자와 이를 표현하는 스킴의 표기가 같다는 설명을 보존한다. 참조 장 이름을 실제 준군 스킴 장에 맞춘다.

#### KO-ETALE-CHOICE-305

원문 표현: `short exact sequence / long exact sequence`

선택한 번역: `짧은 완전열 / 긴 코호몰로지 완전열`

정확한 시퀀스라는 일반어를 고친다. 작은·큰 에탈 사이트 양쪽이라는 범위와 n의 가역성 조건을 분리하지 않는다.

#### KO-ETALE-CHOICE-306

원문 표현: `surjectivity of a sheaf map`

선택한 번역: `층 사상의 전사성을 피복 위에서 확인`

모든 대역 단원이 이미 n제곱이라고 강화하지 않는다. 피복의 각 구성원 위로 제한하면 n제곱이 된다는 국소적 요구를 복원한다.

#### KO-ETALE-CHOICE-307

원문 표현: `relative spectrum`

선택한 번역: `상대 스펙트럼`

구성 장을 건설이라고 번역한 것을 고친다. 표시한 상대 스펙트럼과 각 아핀 역상의 대수 계산을 정확한 참조에 연결한다.

#### KO-ETALE-CHOICE-308

원문 표현: `finite free of rank n`

선택한 번역: `계수가 n인 유한 자유`

랭크가 없다는 오역을 제거한다. 충실 평탄성, 스펙트럼 사상의 전사성, 전체 사상의 전사성이라는 연쇄를 보존한다.

#### KO-ETALE-CHOICE-309

원문 표현: `standard etale versus standard syntomic`

선택한 번역: `표준 에탈과 표준 신토믹`

첫 증명은 n과 T의 가역성으로 도함수 조건을 사용하고, 두 번째는 상대 완전교차를 사용한다. 구문론이라는 오역을 제거하되 두 증명을 하나로 줄이지 않는다.

#### KO-ETALE-CHOICE-310

원문 표현: `weaker topology`

선택한 번역: `더 약한 위상`

에탈·매끄러운 위상과 신토믹·fppf 위상의 비교 방향을 보존한다. 어떤 경우에 완전열이 성립하지 않는지도 각각 남긴다.

#### KO-ETALE-CHOICE-311

원문 표현: `trivialization of tensor power`

선택한 번역: `텐서 거듭제곱의 자명화`

가역층 자체의 자명화를 요구하지 않고 n차 텐서 거듭제곱의 자명화를 요구한다. 서술상 사소화와 혼용하지 않지만 외부 한국어 용례의 완비를 주장하지 않는다.

#### KO-ETALE-CHOICE-312

원문 표현: `isomorphism of pairs / commutes`

선택한 번역: `쌍들의 동형사상 / 그림이 가환한다`

통근이라는 오역을 제거한다. 층의 동형사상이 자명화와 호환되어야 한다는 그림의 조건을 명시한다.

#### KO-ETALE-CHOICE-313

원문 표현: `cases in Isom formula`

선택한 번역: `동형이 없는 경우와 동형사상을 고른 경우`

경우별 식 안의 잘린 한국어 조건을 고친다. 빈집합, H0의 작용과 고른 phi라는 수학 기호는 그대로 보존하며 세 텍스트 구간의 전후를 기록한다.

#### KO-ETALE-CHOICE-314

원문 표현: `identity / inverse / order`

선택한 번역: `항등원 / 역원 / 위수`

ID·순서·나누어진다는 일상어를 고친다. 원소의 위수가 n을 나눈다는 방향과 텐서곱 연산을 보존한다.

#### KO-ETALE-CHOICE-315

원문 표현: `not generally the Picard n-torsion`

선택한 번역: `일반적으로 피카르 군의 n-꼬임 부분군과 같지 않다`

원문의 강조된 부정을 유지한다. 원소들이 n에 의해 소멸한다는 사실에서 이 군을 피카르 군의 n-꼬임과 동일시하지 않는다.

#### KO-ETALE-CHOICE-316

원문 표현: `pairs up to isomorphism`

선택한 번역: `쌍들의 동형류들이 이루는 군`

최대 동형사상은 전혀 다른 뜻이다. 두 동일시 식의 독자용 문구만 바꾸고 계수·차수·위상·L과 alpha는 모두 보존한다.

#### KO-ETALE-CHOICE-317

원문 표현: `generator / powers`

선택한 번역: `생성원 / 거듭제곱`

발전기·전원이라는 오역을 고친다. 가역층의 국소 생성원과 해당 함수의 n제곱근을 얻는 환 확대를 구별한다.

#### KO-ETALE-CHOICE-318

원문 표현: `two constructions`

선택한 번역: `체흐 구성과 토르서 구성`

둘 중 하나를 빼지 않는다. 체흐 구성에서는 겹침 위 동형에서 코사이클을 얻고, 토르서 구성에서는 자명화들의 전층을 사용한다.

#### KO-ETALE-CHOICE-319

원문 표현: `internal Hom / local conditions`

선택한 번역: `내부 Hom 층 / 국소 조건`

서브프리쉬프를 부분전층으로 통일한다. 조건의 국소성 때문에 층이고 피복 위 절단이 있어 토르서라는 순서를 복원한다.

#### KO-ETALE-CHOICE-320

원문 표현: `free action and local sections`

선택한 번역: `자유 작용과 국소 절단`

절은 문서의 절이 아니라 층의 절단이다. 자유 작용, 국소 절단의 존재, 토르서가 주는 코호몰로지 류를 서로 다른 단계로 남긴다.

#### KO-ETALE-CHOICE-321

원문 표현: `five remaining verifications`

선택한 번역: `남은 다섯 확인 사항`

같은 류, 동형 불변성, 군 연산과의 호환, 자명성, 전사성을 각각 유지한다. 원문이 생략한 (1)이나 마지막 계산을 증명한 것처럼 표시하지 않는다.

#### KO-ETALE-CHOICE-322

원문 표현: `trivial torsor iff global section`

선택한 번역: `대역 절단을 가질 때 그리고 그때에만 토르서가 자명하다`

끊어진 필요충분조건을 완전한 문장으로 복원한다. 일방향 명제로 약화하지 않는다.

#### KO-ETALE-CHOICE-323

원문 표현: `boundary correction by a unit`

선택한 번역: `단원에 대한 연결사상으로 차이를 나타냄`

두 코호몰로지 류가 같은 피카르 군의 상을 가지므로 차이가 단원에서 온다는 논증을 복원한다. 연결사상의 부호나 표기를 임의로 바꾸지 않는다.

#### KO-ETALE-CHOICE-324

원문 표현: `first/second identification and omitted checks`

선택한 번역: `원문의 동일시 번호와 생략을 보존`

원문의 첫째·둘째 번호 충돌은 별도 비평으로만 남긴다. 끝에서 n이 가역일 때 피복이 에탈이라는 추가 조건을 다시 적용하는 구조도 유지한다.


