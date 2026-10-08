[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-055

`section-cohomology-quasi-coherent`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2156)

아핀·평탄·코사이클의 오역과 생략된 일반성, 세분 방향, 국소 소멸의 양화, 귀납 증명 및 일반 경우의 생략 범위를 문맥 전체에서 복원한다.

### 공식 원문

```tex
\section{Cohomology of quasi-coherent sheaves}
\label{section-cohomology-quasi-coherent}
%9.22.09

\noindent
We start with a simple lemma (which holds in greater generality than
stated). It says that the {\v C}ech complex of a standard covering is
equal to the {\v C}ech complex of an fpqc covering of the form
$\{\Spec(B) \to \Spec(A)\}$ with $A \to B$ faithfully flat.

\begin{lemma}
\label{lemma-cech-complex}
Let $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$.
Let $S$ be a scheme.
Let $\mathcal{F}$ be an abelian sheaf on $(\Sch/S)_\tau$, or on
$S_\tau$ in case $\tau = \etale$, and let
$\mathcal{U} = \{U_i \to U\}_{i \in I}$
be a standard $\tau$-covering of this site.
Let $V = \coprod_{i \in I} U_i$. Then
\begin{enumerate}
\item $V$ is an affine scheme,
\item $\mathcal{V} = \{V \to U\}$ is an fpqc covering
and also a $\tau$-covering unless $\tau = Zariski$,
\item the {\v C}ech complexes
$\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$ and
$\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F})$ agree.
\end{enumerate}
\end{lemma}

\begin{proof}
The definition of a standard $\tau$-covering is given in
Topologies, Definition
\ref{topologies-definition-standard-Zariski},
\ref{topologies-definition-standard-etale},
\ref{topologies-definition-standard-smooth},
\ref{topologies-definition-standard-syntomic}, and
\ref{topologies-definition-standard-fppf}.
By definition each of the schemes
$U_i$ is affine and $I$ is a finite set. Hence $V$ is an affine scheme.
It is clear that $V \to U$ is flat and surjective, hence
$\mathcal{V}$ is an fpqc covering, see
Example \ref{example-fpqc-coverings}.
Excepting the Zariski case, the covering $\mathcal{V}$
is also a $\tau$-covering, see
Topologies, Definition
\ref{topologies-definition-etale-covering},
\ref{topologies-definition-smooth-covering},
\ref{topologies-definition-syntomic-covering}, and
\ref{topologies-definition-fppf-covering}.

\medskip\noindent
Note that $\mathcal{U}$ is a refinement of $\mathcal{V}$
and hence there is a map of {\v C}ech complexes
$\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F}) \to
\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$, see
Cohomology on Sites,
Equation (\ref{sites-cohomology-equation-map-cech-complexes}).
Next, we observe that if $T = \coprod_{j \in J} T_j$ is a
disjoint union of schemes in the site on which $\mathcal{F}$ is defined
then the family of morphisms with fixed target
$\{T_j \to T\}_{j \in J}$ is a Zariski covering, and so
\begin{equation}
\label{equation-sheaf-coprod}
\mathcal{F}(T) =
\mathcal{F}(\coprod\nolimits_{j \in J} T_j) =
\prod\nolimits_{j \in J} \mathcal{F}(T_j)
\end{equation}
by the sheaf condition of $\mathcal{F}$.
This implies the map of {\v C}ech complexes above is an isomorphism
in each degree because
$$
V \times_U \ldots \times_U V
=
\coprod\nolimits_{i_0, \ldots i_p} U_{i_0} \times_U \ldots \times_U U_{i_p}
$$
as schemes.
\end{proof}

\noindent
Note that Equality (\ref{equation-sheaf-coprod})
is false for a general presheaf. Even for sheaves it does not hold on any
site, since coproducts may not lead to coverings, and may not be disjoint.
But it does for all the usual ones (at least all the ones we will study).

\begin{remark}
\label{remark-refinement}
In the statement of Lemma \ref{lemma-cech-complex} the covering $\mathcal{U}$
is a refinement of $\mathcal{V}$ but not the other way around. Coverings
of the form $\{V \to U\}$ do not form an initial subcategory of the
category of all coverings of $U$. Yet it is still true that
we can compute {\v C}ech cohomology $\check H^n(U, \mathcal{F})$ (which
is defined as the colimit over the opposite of the category of
coverings $\mathcal{U}$ of $U$ of the {\v C}ech cohomology groups of
$\mathcal{F}$ with respect to $\mathcal{U}$) in terms of the coverings
$\{V \to U\}$. We will formulate a precise lemma (it only works for sheaves)
and add it here if we ever need it.
\end{remark}

\begin{lemma}[Locality of cohomology]
\label{lemma-locality-cohomology}
Let $\mathcal{C}$ be a site, $\mathcal{F}$ an abelian sheaf on $\mathcal{C}$,
$U$ an object of $\mathcal{C}$, $p > 0$ an integer and $\xi \in
H^p(U, \mathcal{F})$. Then there exists a covering
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ of $U$ in $\mathcal{C}$
such that $\xi |_{U_i} = 0$ for all $i \in I$.
\end{lemma}

\begin{proof}
Choose an injective resolution $\mathcal{F} \to \mathcal{I}^\bullet$. Then
$\xi$ is represented by a cocycle $\tilde{\xi} \in \mathcal{I}^p(U)$
with $d^p(\tilde{\xi}) = 0$. By assumption, the sequence
$\mathcal{I}^{p - 1} \to \mathcal{I}^p \to \mathcal{I}^{p + 1}$ in exact in
$\textit{Ab}(\mathcal{C})$, which means that there exists a covering
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ such that
$\tilde{\xi}|_{U_i} = d^{p - 1}(\xi_i)$ for some
$\xi_i \in \mathcal{I}^{p-1}(U_i)$. Since
the cohomology class $\xi|_{U_i}$ is represented by the cocycle
$\tilde{\xi}|_{U_i}$ which is a coboundary, it vanishes.
For more details see
Cohomology on Sites,
Lemma \ref{sites-cohomology-lemma-kill-cohomology-class-on-covering}.
\end{proof}

\begin{theorem}
\label{theorem-zariski-fpqc-quasi-coherent}
Let $S$ be a scheme and $\mathcal{F}$ a quasi-coherent $\mathcal{O}_S$-module.
Let $\mathcal{C}$ be either $(\Sch/S)_\tau$ for
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$ or
$S_\etale$. Then
$$
H^p(S, \mathcal{F}) = H^p_\tau(S, \mathcal{F}^a)
$$
for all $p \geq 0$ where
\begin{enumerate}
\item the left hand side indicates the usual cohomology of the sheaf
$\mathcal{F}$ on the underlying topological space of the scheme $S$, and
\item the right hand side indicates cohomology
of the abelian sheaf $\mathcal{F}^a$ (see
Proposition \ref{proposition-quasi-coherent-sheaf-fpqc})
on the site $\mathcal{C}$.
\end{enumerate}
\end{theorem}

\begin{proof}
We are going to show that
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$
for any object $f : U \to S$ of the site $\mathcal{C}$.
The result is true for $p = 0$ by the sheaf property.

\medskip\noindent
Assume that $U$ is affine. Then we want to prove that
$H^p_\tau(U, \mathcal{F}^a) = 0$ for all $p > 0$. We use induction on $p$.
\begin{enumerate}
\item[p = 1]
Pick $\xi \in H^1_\tau(U, \mathcal{F}^a)$.
By Lemma \ref{lemma-locality-cohomology},
there exists an fpqc covering $\mathcal{U} = \{U_i \to U\}_{i \in I}$
such that $\xi|_{U_i} = 0$ for all $i \in I$. Up to refining
$\mathcal{U}$, we may assume that $\mathcal{U}$ is a standard
$\tau$-covering. Applying the spectral sequence of
Theorem \ref{theorem-cech-ss},
we see that $\xi$ comes from a cohomology class
$\check \xi \in \check H^1(\mathcal{U}, \mathcal{F}^a)$.
Consider the covering $\mathcal{V} = \{\coprod_{i\in I} U_i \to U\}$. By
Lemma \ref{lemma-cech-complex},
$\check H^\bullet(\mathcal{U}, \mathcal{F}^a) =
\check H^\bullet(\mathcal{V}, \mathcal{F}^a)$.
On the other hand, since $\mathcal{V}$ is a covering of the form
$\{\Spec(B) \to \Spec(A)\}$ and $f^*\mathcal{F} = \widetilde{M}$
for some $A$-module $M$, we see the {\v C}ech complex
$\check{\mathcal{C}}^\bullet(\mathcal{V}, \mathcal{F})$
is none other than the complex $(B/A)_\bullet \otimes_A M$.
Now by Lemma \ref{lemma-descent-modules},
$H^p((B/A)_\bullet \otimes_A M) = 0$ for $p > 0$, hence $\check \xi = 0$
and so $\xi = 0$.
\item[p > 1]
Pick $\xi \in H^p_\tau(U, \mathcal{F}^a)$. By
Lemma \ref{lemma-locality-cohomology},
there exists an fpqc covering $\mathcal{U} = \{U_i \to U\}_{i \in I}$
such that $\xi|_{U_i} = 0$ for all $i \in I$. Up to refining
$\mathcal{U}$, we may assume that $\mathcal{U}$ is a standard
$\tau$-covering. We apply the spectral sequence of
Theorem \ref{theorem-cech-ss}.
Observe that the intersections $U_{i_0} \times_U \ldots \times_U U_{i_p}$
are affine, so that by induction hypothesis the cohomology groups
$$
E_2^{p, q} = \check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}^a))
$$
vanish for all $0 < q < p$. We see that $\xi$ must come from a
$\check \xi \in \check H^p(\mathcal{U}, \mathcal{F}^a)$. Replacing
$\mathcal{U}$ with the covering $\mathcal{V}$ containing only one morphism
and using Lemma \ref{lemma-descent-modules} again,
we see that the {\v C}ech cohomology class $\check \xi$ must be zero,
hence $\xi = 0$.
\end{enumerate}
Next, assume that $U$ is separated. Choose an affine open covering
$U = \bigcup_{i \in I} U_i$ of $U$. The family
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ is then an fpqc covering,
and all the intersections
$U_{i_0} \times_U \ldots \times_U U_{i_p}$ are affine
since $U$ is separated. So all rows of the spectral sequence of
Theorem \ref{theorem-cech-ss}
are zero, except the zeroth row. Therefore
$$
H^p_\tau(U, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}) = H^p(U, \mathcal{F})
$$
where the last equality results from standard scheme theory, see
Cohomology of Schemes, Lemma
\ref{coherent-lemma-cech-cohomology-quasi-coherent}.

\medskip\noindent
The general case is technical and (to extend the proof as given here)
requires a discussion about maps of spectral sequences, so we won't treat it.
It follows from
Descent, Proposition \ref{descent-proposition-same-cohomology-quasi-coherent}
(whose proof takes a slightly different approach) combined with
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-cohomology-of-open}.
\end{proof}

\begin{remark}
\label{remark-right-derived-global-sections}
Comment on Theorem \ref{theorem-zariski-fpqc-quasi-coherent}.
Since $S$ is a final object in the category $\mathcal{C}$, the cohomology
groups on the right-hand side are merely the right derived functors of the
global sections functor. In fact the proof shows that
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$
for any object $f : U \to S$ of the site $\mathcal{C}$.
\end{remark}






```

### 이전 번역

```tex
\section{코호몰로지 의 준연접층} \label{etale-cohomology-section-cohomology-quasi-coherent} %9.22.09

\noindent
우리는 간단한 보조정리로 시작한다.
정해진). 표준 피복의 Čech 복합체는 다음과 같습니다.
형식의 fpqc 피복의 Čech 복합체와 같습니다.
$\{\Spec(B) \to \Spec(A)\}$와 $A \to B$ 충실히 평탄.

\begin{lemma}
\label{etale-cohomology-lemma-cech-complex}
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$로 놔두세요.
$S$를 스킴으로 설정한다.
$\mathcal{F}$를 $(\Sch/S)_\tau$에서 아벨 층으로 설정하거나
$S_\tau$ $\tau = \etale$의 경우,
$\mathcal{U} = \{U_i \to U\}_{i \in I}$
이 사이트의 표준 $\tau$-피복이 된다.
$V = \coprod_{i \in I} U_i$로 놔두세요. 그 다음에
\begin{enumerate}
\item $V$는 아핀 스킴이다.
\item $\mathcal{V} = \{V \to U\}$는 fpqc 피복이다.
그리고 또한$\tau$-피복~하지 않는 한$\tau = Zariski$,
\item Čech 복합체
$\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$ 그리고
$\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F})$ 동의한다.
\end{enumerate}
\end{lemma}

\begin{proof} 표준 $\tau$-피복의 정의는 위상, 정의 \ref{topologies-definition-standard-Zariski}, \ref{topologies-definition-standard-etale}, \ref{topologies-definition-standard-smooth}, \ref{topologies-definition-standard-syntomic} 및 \ref{topologies-definition-standard-fppf}. 정의에 의해 스킴 $U_i$ 각각은 유사하고 $I$는 유한한 집합이다. 따라서 $V$는 아핀 스킴이다. $V \to U$는 단순하고 전사적이므로 $\mathcal{V}$는 fpqc 피복이다. 예 \ref{etale-cohomology-example-fpqc-coverings}를 참조하라. Zariski 사례를 제외하고 피복 $\mathcal{V}$는 $\tau$-피복이기도 한다. 위상, 정의 \ref{topologies-definition-etale-covering}, \ref{topologies-definition-smooth-covering}, \ref{topologies-definition-syntomic-covering}, 및 \ref{topologies-definition-fppf-covering}.

\medskip\noindent $\mathcal{U}$는 $\mathcal{V}$를 개선한 것이므로 Čech의 지도가 있다. 복합체 $\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F}) \to
\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$, 사이트의 코호몰로지를 참조하라. 방정식(\ref{sites-cohomology-equation-map-cech-complexes}). 다음으로, $T = \coprod_{j \in J} T_j$가 $\mathcal{F}$가 정의된 사이트에서 스킴의 분리된 결합인 경우 고정 대상 $\{T_j \to T\}_{j \in J}$을 갖는 사상 계열은 Zariski 피복이며, 그래서 \begin{equation}
\label{etale-cohomology-equation-sheaf-coprod}
\mathcal{F}(T) =
\mathcal{F}(\coprod\nolimits_{j \in J} T_j) =
\prod\nolimits_{j \in J} \mathcal{F}(T_j)
\end{equation} 에 의해 $\mathcal{F}$의 층 조건. 이는 위의 Čech 복합체 지도가 $$
V \times_U \ldots \times_U V
=
\coprod\nolimits_{i_0, \ldots i_p} U_{i_0} \times_U \ldots \times_U U_{i_p}
$$가 스킴이므로 각 등급에서 동형사상임을 의미한다. \end{proof}

\noindent 일반 전층에 대해 동등성(\ref{etale-cohomology-equation-sheaf-coprod})은 거짓이다. 층의 경우에도 사이트를 유지하지 않습니다. 왜냐하면 부산물이 피복으로 이어지지 않을 수 있고 분리되지 않을 수도 있기 때문이다. 그러나 그것은 모든 일반적인 것(적어도 우리가 공부할 모든 것)에 적용된다.

\begin{remark}
\label{etale-cohomology-remark-refinement}
보조정리 \ref{etale-cohomology-lemma-cech-complex}의 문에서 피복 $\mathcal{U}$
$\mathcal{V}$의 개선이지만 그 반대는 아닙니다. 피복
$\{V \to U\}$ 형식은 해당 항목의 초기 하위 범주를 형성하지 않습니다.
범주의 모든 피복의 $U$. 그래도 아직은 사실이다
우리는 Čech 코호몰로지 $\check H^n(U, \mathcal{F})$를 계산할 수 있다.
의 범주 반대에 대해 여극한으로 정의된다.
피복 $\mathcal{U}$ 의 $U$ Čech 코호몰로지 군 중
$\mathcal{F}$ $\mathcal{U}$에 대하여) 피복의 관점에서
$\{V \to U\}$. 우리는 정확한 보조정리를 공식화할 것입니다 (층에서만 작동합니다)
필요할 경우 여기에 추가하세요.
\end{remark}

\begin{lemma}[코호몰로지]의 지역
\label{etale-cohomology-lemma-locality-cohomology}
$\mathcal{C}$를 사이트, $\mathcal{F}$ 아벨 층으로 $\mathcal{C}$로 설정한다.
$U$ $\mathcal{C}$, $p > 0$ 정수 및 $\xi \in
H^p(U, \mathcal{F})$. 그러면 피복이 존재한다.
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ 의 $U$ 에서 $\mathcal{C}$
그렇게$\xi |_{U_i} = 0$모두를 위해$i \in I$.
\end{lemma}

\begin{proof}
단사 분해 $\mathcal{F} \to \mathcal{I}^\bullet$을 선택한다. 그 다음에
$\xi$는 자전거 $\tilde{\xi} \in \mathcal{I}^p(U)$로 표현된다.
$d^p(\tilde{\xi}) = 0$로. 가정에 의해 시퀀스
$\mathcal{I}^{p - 1} \to \mathcal{I}^p \to \mathcal{I}^{p + 1}$ 정확히는
$\textit{Ab}(\mathcal{C})$, 이는 피복이 있음을 의미한다.
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ 이렇게
$\tilde{\xi}|_{U_i} = d^{p - 1}(\xi_i)$ 일부에게는
$\xi_i \in \mathcal{I}^{p-1}(U_i)$. 부터
코호몰로지 클래스 $\xi|_{U_i}$는 코사이클로 표현된다.
공동경계인 $\tilde{\xi}|_{U_i}$는 사라진다.
자세한 내용은 다음을 참조하라.
코호몰로지 사이트에,
보조정리 \ref{sites-cohomology-lemma-kill-cohomology-class-on-covering}.
\end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}
$S$는 스킴이고 $\mathcal{F}$는 준일관적인 $\mathcal{O}_S$-가군라고 가정한다.
$\mathcal{C}$를 $(\Sch/S)_\tau$로 설정한다.
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$ 또는
$S_\etale$. 그 다음에
$$
H^p(S, \mathcal{F}) = H^p_\tau(S, \mathcal{F}^a)
$$
모든 $p \geq 0$에 대해 여기서
\begin{enumerate}
\item 왼쪽은 층의 일반적인 코호몰로지를 나타냅니다.
$\mathcal{F}$기본 위상 공간에 대해스킴 $S$, 그리고
\item 오른쪽은 코호몰로지를 나타냅니다.
아벨 층 $\mathcal{F}^a$의 (참조
명제 \ref{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc})
사이트 $\mathcal{C}$에 있다.
\end{enumerate}
\end{theorem}

\begin{proof}
우리는 그것을 보여줄 것입니다
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$
어떤 대상에 대해서$f : U \to S$~의사이트 $\mathcal{C}$.
결과는 층 성질에 의한 $p = 0$에 대해 참이다.

\medskip\noindent
$U$이 유사하다고 가정한다. 그러면 우리는 그것을 증명하고 싶다.
$H^p_\tau(U, \mathcal{F}^a) = 0$모두를 위해$p > 0$. 저희는 인덕션을 이용해서$p$.
\begin{enumerate}
\item[p = 1]
$\xi \in H^1_\tau(U, \mathcal{F}^a)$을 선택한다.
보조정리 \ref{etale-cohomology-lemma-locality-cohomology}에 의해,
fpqc가 존재합니다 피복 $\mathcal{U} = \{U_i \to U\}_{i \in I}$
그렇게$\xi|_{U_i} = 0$모두를 위해$i \in I$. 정제까지
$\mathcal{U}$, $\mathcal{U}$이 표준이라고 가정할 수 있다.
$\tau$-피복. 스펙트럼 열 적용
정리 \ref{etale-cohomology-theorem-cech-ss},
$\xi$가 코호몰로지 클래스에서 나온 것을 알 수 있다.
$\check \xi \in \check H^1(\mathcal{U}, \mathcal{F}^a)$.
피복 $\mathcal{V} = \{\coprod_{i\in I} U_i \to U\}$를 고려해보세요. 에 의해
보조정리 \ref{etale-cohomology-lemma-cech-complex},
$\check H^\bullet(\mathcal{U}, \mathcal{F}^a) =
\check H^\bullet(\mathcal{V}, \mathcal{F}^a)$.
반면에 $\mathcal{V}$는 피복 형식이므로
$\{\Spec(B) \to \Spec(A)\}$ 및 $f^*\mathcal{F} = \widetilde{M}$
일부 $A$-가군 $M$의 경우 체코어 복합체가 표시된다.
$\check{\mathcal{C}}^\bullet(\mathcal{V}, \mathcal{F})$
다름 아닌 복합체 $(B/A)_\bullet \otimes_A M$이다.
이제 보조정리 \ref{etale-cohomology-lemma-descent-modules}에 의해
$H^p((B/A)_\bullet \otimes_A M) = 0$는 $p > 0$이므로 $\check \xi = 0$
그리고 $\xi = 0$.
\item[p > 1]
$\xi \in H^p_\tau(U, \mathcal{F}^a)$을 선택한다. 에 의해
보조정리 \ref{etale-cohomology-lemma-locality-cohomology},
fpqc가 존재합니다 피복 $\mathcal{U} = \{U_i \to U\}_{i \in I}$
그렇게$\xi|_{U_i} = 0$모두를 위해$i \in I$. 정제까지
$\mathcal{U}$, $\mathcal{U}$이 표준이라고 가정할 수 있다.
$\tau$-피복. 우리는 다음의 스펙트럼 열을 적용한다.
정리 \ref{etale-cohomology-theorem-cech-ss}.
교차점 $U_{i_0} \times_U \ldots \times_U U_{i_p}$을 관찰하세요.
유사하므로 귀납 가설에 따라 코호몰로지 군
$$
E_2^{p, q} = \check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}^a))
$$
모든 $0 < q < p$에 대해 사라집니다. $\xi$는 다음에서 와야 한다.
$\check \xi \in \check H^p(\mathcal{U}, \mathcal{F}^a)$. 교체
$\mathcal{U}$ 피복 $\mathcal{V}$에는 사상 하나만 포함된다.
보조정리 \ref{etale-cohomology-lemma-descent-modules}를 다시 사용하여
Čech 코호몰로지 클래스 $\check \xi$는 0이어야 한다는 것을 알 수 있다.
그러므로 $\xi = 0$.
\end{enumerate}
다음으로 $U$이 분리되어 있다고 가정한다. 개방형 아핀 선택 피복
$U = \bigcup_{i \in I} U_i$ 중 $U$이다. 가족
$\mathcal{U} = \{U_i \to U\}_{i \in I}$는 fpqc 피복이다.
그리고 모든 교차로
$U_{i_0} \times_U \ldots \times_U U_{i_p}$ 유사하다
$U$이 분리되어 있기 때문이다. 따라서 스펙트럼 열의 모든 행은
정리 \ref{etale-cohomology-theorem-cech-ss}
0번째 행을 제외하고는 0이다. 그러므로
$$
H^p_\tau(U, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}) = H^p(U, \mathcal{F})
$$
마지막 동등성은 표준 스킴 이론에서 비롯된다.
코호몰로지 중 스킴, 보조정리
\ref{coherent-lemma-cech-cohomology-quasi-coherent}.

\medskip\noindent 일반적인 경우는 기술적이며 (여기에 제공된 증명을 확장하려면) 스펙트럼 열 맵에 대한 논의가 필요하므로 다루지 않겠습니다. 이는 명제 \ref{descent-proposition-same-cohomology-quasi-coherent} (증명이 약간 다른 접근 방식을 취함)를 사이트, 보조정리 \ref{sites-cohomology-lemma-cohomology-of-open}에서 코호몰로지와 결합한 강하에서 따릅니다. \end{proof}

\begin{remark}
\label{etale-cohomology-remark-right-derived-global-sections}
정리 \ref{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}에 대한 설명이다.
$S$는 범주 $\mathcal{C}$의 최종 객체이므로 코호몰로지
오른쪽에 있는 그룹은 단지 오른쪽 유도 함자일 뿐이다.
대역 절단 함자. 실제로 증명은 다음을 보여줍니다.
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$
어떤 대상에 대해서$f : U \to S$~의사이트 $\mathcal{C}$.
\end{remark}






```

### 수정 번역

```tex
\section{준연접층의 코호몰로지}
\label{etale-cohomology-section-cohomology-quasi-coherent}
%9.22.09

\noindent
간단한 보조정리로 시작하자. 이 보조정리는 여기서 서술하는 것보다 더 일반적인 상황에서도 성립한다.
그 내용은 표준 피복의 체흐 복합체가, $A \to B$가 충실 평탄인
$\{\Spec(B) \to \Spec(A)\}$ 형태의 fpqc 피복의 체흐 복합체와 같다는 것이다.

\begin{lemma}
\label{etale-cohomology-lemma-cech-complex}
$\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$라 하고 $S$를 스킴이라 하자.
$\mathcal{F}$를 $(\Sch/S)_\tau$ 위의 아벨 층, 또는 $\tau = \etale$인 경우에는
$S_\tau$ 위의 아벨 층이라 하고,
$\mathcal{U} = \{U_i \to U\}_{i \in I}$를 이 사이트의 표준 $\tau$-피복이라 하자.
$V = \coprod_{i \in I} U_i$라 놓으면 다음이 성립한다.
\begin{enumerate}
\item $V$는 아핀 스킴이다.
\item $\mathcal{V} = \{V \to U\}$는 fpqc 피복이며,
$\tau = Zariski$인 경우를 제외하면 $\tau$-피복이기도 하다.
\item 두 체흐 복합체
$\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$와
$\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F})$는 일치한다.
\end{enumerate}
\end{lemma}

\begin{proof}
표준 $\tau$-피복의 정의는 위상 장의 정의
\ref{topologies-definition-standard-Zariski},
\ref{topologies-definition-standard-etale},
\ref{topologies-definition-standard-smooth},
\ref{topologies-definition-standard-syntomic},
\ref{topologies-definition-standard-fppf}에 있다.
정의에 의해 각 스킴 $U_i$는 아핀이고 $I$는 유한집합이다. 따라서 $V$는 아핀 스킴이다.
$V \to U$는 분명히 평탄하고 전사적이므로 $\mathcal{V}$는 fpqc 피복이다.
예 \ref{etale-cohomology-example-fpqc-coverings}를 보라.
자리스키인 경우를 제외하면 이 피복 $\mathcal{V}$는 $\tau$-피복이기도 하다.
위상 장의 정의 \ref{topologies-definition-etale-covering},
\ref{topologies-definition-smooth-covering},
\ref{topologies-definition-syntomic-covering},
\ref{topologies-definition-fppf-covering}를 보라.

\medskip\noindent
$\mathcal{U}$는 $\mathcal{V}$의 세분이므로 체흐 복합체 사이의 사상
$\check{\mathcal{C}}^\bullet (\mathcal{V}, \mathcal{F}) \to
\check{\mathcal{C}}^\bullet (\mathcal{U}, \mathcal{F})$이 있다.
사이트 위의 코호몰로지 장의 식 (\ref{sites-cohomology-equation-map-cech-complexes})을 보라.
이제 $T = \coprod_{j \in J} T_j$가 $\mathcal{F}$가 정의된 사이트 안의 스킴들의 서로소 합이라고 하자.
그러면 공역이 같은 사상들의 모임 $\{T_j \to T\}_{j \in J}$는 자리스키 피복이다.
따라서 $\mathcal{F}$의 층 조건에 의해
\begin{equation}
\label{etale-cohomology-equation-sheaf-coprod}
\mathcal{F}(T) =
\mathcal{F}(\coprod\nolimits_{j \in J} T_j) =
\prod\nolimits_{j \in J} \mathcal{F}(T_j)
\end{equation}
가 성립한다. 스킴으로서
$$
V \times_U \ldots \times_U V
=
\coprod\nolimits_{i_0, \ldots i_p} U_{i_0} \times_U \ldots \times_U U_{i_p}
$$
이므로, 이 등식은 위의 체흐 복합체 사상이 각 차수에서 동형임을 뜻한다.
\end{proof}

\noindent
등식 (\ref{etale-cohomology-equation-sheaf-coprod})은 일반적인 전층에 대해서는 성립하지 않는다.
층의 경우에도 임의의 사이트에서 성립하는 것은 아니다. 쌍대곱이 피복을 이루지 않을 수도 있고 서로소가 아닐 수도 있기 때문이다.
그러나 통상적인 모든 사이트, 적어도 우리가 다룰 모든 사이트에서는 성립한다.

\begin{remark}
\label{etale-cohomology-remark-refinement}
보조정리 \ref{etale-cohomology-lemma-cech-complex}의 진술에서 피복 $\mathcal{U}$는 $\mathcal{V}$의 세분이지만,
그 역은 성립하지 않는다. $\{V \to U\}$ 형태의 피복들은 $U$의 모든 피복으로 이루어진 범주의
시작 부분범주를 이루지 않는다. 그럼에도 체흐 코호몰로지 $\check H^n(U, \mathcal{F})$를
이러한 피복들로 계산할 수 있다는 것은 여전히 참이다.
여기서 체흐 코호몰로지는 $U$의 피복 $\mathcal{U}$들로 이루어진 범주의 반대범주를 따라,
$\mathcal{U}$에 대한 $\mathcal{F}$의 체흐 코호몰로지 군들을 여극한으로 취하여 정의한다.
이 계산에는 $\{V \to U\}$ 형태의 피복들을 사용할 수 있다.
정확한 보조정리로 서술할 필요가 생기면 여기에 추가할 것이다. 이 결과는 층에 대해서만 성립한다.
\end{remark}

\begin{lemma}[코호몰로지의 국소성]
\label{etale-cohomology-lemma-locality-cohomology}
$\mathcal{C}$를 사이트, $\mathcal{F}$를 $\mathcal{C}$ 위의 아벨 층,
$U$를 $\mathcal{C}$의 대상, $p > 0$을 정수라 하고 $\xi \in
H^p(U, \mathcal{F})$라 하자. 그러면 $\mathcal{C}$에서 $U$의 피복
$\mathcal{U} = \{U_i \to U\}_{i \in I}$가 존재하여
모든 $i \in I$에 대해 $\xi |_{U_i} = 0$이다.
\end{lemma}

\begin{proof}
단사 분해 $\mathcal{F} \to \mathcal{I}^\bullet$를 고르자.
그러면 $\xi$는 $d^p(\tilde{\xi}) = 0$을 만족하는 코사이클
$\tilde{\xi} \in \mathcal{I}^p(U)$로 표현된다.
가정에 의해 열 $\mathcal{I}^{p - 1} \to \mathcal{I}^p \to \mathcal{I}^{p + 1}$은
$\textit{Ab}(\mathcal{C})$에서 완전하다.
따라서 피복 $\mathcal{U} = \{U_i \to U\}_{i \in I}$가 존재하여
적당한 $\xi_i \in \mathcal{I}^{p-1}(U_i)$에 대해
$\tilde{\xi}|_{U_i} = d^{p - 1}(\xi_i)$가 성립한다.
코호몰로지 류 $\xi|_{U_i}$는 코바운더리인 코사이클 $\tilde{\xi}|_{U_i}$로 표현되므로 영이다.
더 자세한 내용은 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-kill-cohomology-class-on-covering}를 보라.
\end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}
$S$를 스킴, $\mathcal{F}$를 준연접 $\mathcal{O}_S$-가군이라 하자.
$\mathcal{C}$를 $\tau \in \{fppf, syntomic, smooth, \etale, Zariski\}$에 대한
$(\Sch/S)_\tau$ 또는 $S_\etale$라 하자. 그러면 모든 $p \geq 0$에 대해
$$
H^p(S, \mathcal{F}) = H^p_\tau(S, \mathcal{F}^a)
$$
이다. 여기서
\begin{enumerate}
\item 왼쪽은 스킴 $S$의 기저 위상공간 위의 층 $\mathcal{F}$의 통상적인 코호몰로지이며,
\item 오른쪽은 사이트 $\mathcal{C}$ 위의 아벨 층 $\mathcal{F}^a$의 코호몰로지이다.
이 층에 대해서는 명제 \ref{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc}를 보라.
\end{enumerate}
\end{theorem}

\begin{proof}
사이트 $\mathcal{C}$의 임의의 대상 $f : U \to S$에 대해
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$임을 보일 것이다.
$p = 0$인 경우는 층 성질로부터 성립한다.

\medskip\noindent
$U$가 아핀이라고 가정하자.
모든 $p > 0$에 대해 $H^p_\tau(U, \mathcal{F}^a) = 0$임을 $p$에 대한 귀납법으로 보이자.
\begin{enumerate}
\item[p = 1]
$\xi \in H^1_\tau(U, \mathcal{F}^a)$를 고르자.
보조정리 \ref{etale-cohomology-lemma-locality-cohomology}에 의해 fpqc 피복
$\mathcal{U} = \{U_i \to U\}_{i \in I}$가 존재하여 모든 $i \in I$에 대해 $\xi|_{U_i} = 0$이다.
필요하면 $\mathcal{U}$를 세분하여, $\mathcal{U}$가 표준 $\tau$-피복이라고 가정할 수 있다.
정리 \ref{etale-cohomology-theorem-cech-ss}의 스펙트럼 열을 적용하면,
$\xi$는 코호몰로지 류 $\check \xi \in \check H^1(\mathcal{U}, \mathcal{F}^a)$에서 옴을 알 수 있다.
피복 $\mathcal{V} = \{\coprod_{i\in I} U_i \to U\}$를 생각하자.
보조정리 \ref{etale-cohomology-lemma-cech-complex}에 의해
$\check H^\bullet(\mathcal{U}, \mathcal{F}^a) =
\check H^\bullet(\mathcal{V}, \mathcal{F}^a)$이다.
한편 $\mathcal{V}$는 $\{\Spec(B) \to \Spec(A)\}$ 형태의 피복이고,
어떤 $A$-가군 $M$에 대해 $f^*\mathcal{F} = \widetilde{M}$이므로,
체흐 복합체 $\check{\mathcal{C}}^\bullet(\mathcal{V}, \mathcal{F})$는
바로 복합체 $(B/A)_\bullet \otimes_A M$이다.
이제 보조정리 \ref{etale-cohomology-lemma-descent-modules}에 의해 $p > 0$일 때
$H^p((B/A)_\bullet \otimes_A M) = 0$이므로 $\check \xi = 0$이고, 따라서 $\xi = 0$이다.
\item[p > 1]
$\xi \in H^p_\tau(U, \mathcal{F}^a)$를 고르자.
보조정리 \ref{etale-cohomology-lemma-locality-cohomology}에 의해 fpqc 피복
$\mathcal{U} = \{U_i \to U\}_{i \in I}$가 존재하여 모든 $i \in I$에 대해 $\xi|_{U_i} = 0$이다.
필요하면 $\mathcal{U}$를 세분하여, $\mathcal{U}$가 표준 $\tau$-피복이라고 가정할 수 있다.
정리 \ref{etale-cohomology-theorem-cech-ss}의 스펙트럼 열을 적용하자.
교차 $U_{i_0} \times_U \ldots \times_U U_{i_p}$는 아핀이므로, 귀납 가정에 의해 코호몰로지 군
$$
E_2^{p, q} = \check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}^a))
$$
은 모든 $0 < q < p$에 대해 영이다.
따라서 $\xi$는 어떤 $\check \xi \in \check H^p(\mathcal{U}, \mathcal{F}^a)$에서 와야 한다.
$\mathcal{U}$를 사상 하나만으로 이루어진 피복 $\mathcal{V}$로 바꾸고
보조정리 \ref{etale-cohomology-lemma-descent-modules}를 다시 적용하면,
체흐 코호몰로지 류 $\check \xi$는 영이어야 한다. 따라서 $\xi = 0$이다.
\end{enumerate}
다음으로 $U$가 분리되어 있다고 가정하자.
$U$의 아핀 열린 피복 $U = \bigcup_{i \in I} U_i$를 고르자.
그러면 모임 $\mathcal{U} = \{U_i \to U\}_{i \in I}$는 fpqc 피복이고,
$U$가 분리되어 있으므로 모든 교차 $U_{i_0} \times_U \ldots \times_U U_{i_p}$는 아핀이다.
따라서 정리 \ref{etale-cohomology-theorem-cech-ss}의 스펙트럼 열에서 0번째 행을 제외한 모든 행은 영이다.
그러므로
$$
H^p_\tau(U, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}^a) =
\check H^p(\mathcal{U}, \mathcal{F}) = H^p(U, \mathcal{F})
$$
이다. 마지막 등식은 스킴 이론의 표준적인 결과이다.
스킴의 코호몰로지 장의 보조정리 \ref{coherent-lemma-cech-cohomology-quasi-coherent}를 보라.

\medskip\noindent
일반적인 경우는 기술적으로 복잡하고, 여기의 증명을 확장하려면 스펙트럼 열 사이의 사상을 논의해야 하므로 여기서는 다루지 않는다.
이 경우는 하강 장의 명제 \ref{descent-proposition-same-cohomology-quasi-coherent}와
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-cohomology-of-open}를 결합하면 따른다.
앞의 명제의 증명은 약간 다른 접근법을 사용한다.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-right-derived-global-sections}
정리 \ref{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}에 대해 한 가지 덧붙이자.
$S$는 범주 $\mathcal{C}$의 끝 대상이므로, 오른쪽의 코호몰로지 군들은
다름 아닌 대역 절단 함자의 오른쪽 유도함자들이다.
실제로 이 증명은 사이트 $\mathcal{C}$의 임의의 대상 $f : U \to S$에 대해
$H^p(U, f^*\mathcal{F}) = H^p_\tau(U, \mathcal{F}^a)$임을 보인다.
\end{remark}


```

### 원문의 표기와 구별할 사항

- 정리의 첫 귀납 단계에서 체흐 복합체의 계수는 원문대로 F이며 F^a로 고치지 않는다.
- 귀납 차수와 스펙트럼 열의 가로 차수에 p가 겹쳐 쓰인 원문 및 0<q<p를 그대로 보존한다.
- 분리된 경우의 마지막 등식에서 f*F 대신 F가 쓰인 원문 표기를 그대로 보존한다.
- 국소성 적용 뒤 fpqc 피복을 표준 tau-피복으로 세분한다는 원문의 논증을 보존하며 증명을 보강하거나 다른 가정을 추가하지 않는다.
- 원문의 in exact 문법 오류는 한국어로 완전하다라고 자연스럽게 옮긴다. 수학적 수정이 아니다.
- 정확한 보조정리를 나중에 추가한다는 미완성 편집 메모는 본문에 번역하여 보존한다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-250

원문 표현: `quasi-coherent sheaves`

선택한 번역: `준연접층`

준일관적이라는 비수학적 표현을 없애고 앞 절의 동일 개념과 일치시킨다. KMS 연접층 항목은 coherent만 뒷받침하며 준연접 전체에 대한 독립적인 용례를 확보했다고 주장하지 않는다.

#### KO-ETALE-CHOICE-251

원문 표현: `holds in greater generality than stated`

선택한 번역: `여기서 서술하는 것보다 더 일반적인 상황에서도 성립한다`

공개판에서 정해진)만 남은 괄호의 전체 의미를 복원한다. 더 일반적인 새 보조정리를 본문에 만들어 넣지는 않는다.

#### KO-ETALE-CHOICE-252

원문 표현: `faithfully flat / flat / affine`

선택한 번역: `충실 평탄 / 평탄 / 아핀`

유사하다와 단순하다는 오역을 제거한다. 환 사상의 충실 평탄성, 스킴 사상의 평탄성, 스킴의 아핀성을 각각의 대상에 정확히 붙인다.

#### KO-ETALE-CHOICE-253

원문 표현: `unless tau=Zariski`

선택한 번역: `자리스키인 경우를 제외하면`

fpqc 피복이라는 결론에는 예외가 없고, 추가적인 tau-피복 결론에만 예외가 적용된다. 깨진 부정문의 범위를 복원한다.

#### KO-ETALE-CHOICE-254

원문 표현: `refinement / map of complexes`

선택한 번역: `세분 / 복합체 사이의 사상`

개선이나 지도라는 일반어를 피한다. 세분의 방향과 이에 반대 방향으로 가는 복합체 사상을 구별하여 두 방향을 모두 보존한다.

#### KO-ETALE-CHOICE-255

원문 표현: `coproduct / disjoint union`

선택한 번역: `쌍대곱 / 서로소 합`

스킴의 구체적인 서로소 합과 일반 사이트의 쌍대곱을 구별한다. 부산물이라는 오역을 없애며, 일반 사이트에서는 서로소성이나 피복 성질을 가정할 수 없다는 경고를 유지한다.

#### KO-ETALE-CHOICE-256

원문 표현: `agree / isomorphism in each degree`

선택한 번역: `일치한다 / 각 차수에서 동형이다`

의견에 동의한다는 표현이 아니다. 층 조건에서 얻은 등식이 차수별 동형을 준다는 증명 연결을 복원한다.

#### KO-ETALE-CHOICE-257

원문 표현: `initial subcategory / opposite / colimit`

선택한 번역: `시작 부분범주 / 반대범주 / 여극한`

피복의 범주와 그 반대범주의 방향을 보존한다. 초기라는 일상적인 시간 뜻과 구별하기 위해 시작을 택했으나 외부 학술 용례가 불충분한 잠정 선택이다.

#### KO-ETALE-CHOICE-258

원문 표현: `future precise lemma`

선택한 번역: `필요가 생기면 정확한 보조정리를 추가한다`

원문에 없는 보조정리를 채워 넣지 않는다. 층에 대해서만 성립한다는 한정과 미래 편집 약속을 둘 다 남긴다.

#### KO-ETALE-CHOICE-259

원문 표현: `locality of cohomology`

선택한 번역: `코호몰로지의 국소성`

보조정리의 선택 제목 밖으로 빠졌던 의 지역을 제거하고 제목 전체를 선택 인수 안에 복원한다. 결론은 고정된 류를 소멸시키는 피복의 존재이며 모든 류를 동시에 소멸시킨다고 확대하지 않는다.

#### KO-ETALE-CHOICE-260

원문 표현: `injective resolution / exact sequence`

선택한 번역: `단사 분해 / 완전열`

KMS의 injective와 exact sequence 어휘를 참고하여 단사·완전을 구별한다. 분해라는 관례 자체가 새로 독립 검증되었다고 주장하지 않는다. 층의 범주에서의 완전성이지 대역 절단열의 완전성이 아니다.

#### KO-ETALE-CHOICE-261

원문 표현: `cocycle / coboundary`

선택한 번역: `코사이클 / 코바운더리`

자전거를 제거하고 d에 의한 핵과 상의 관계를 증명 그대로 연결한다. KMS의 쌍대순환이라는 대안도 있지만 앞선 코사이클 사용과 일관되게 음역을 유지한다. 외부 전거는 이 두 음역의 유일한 표준성을 입증하지 않는다.

#### KO-ETALE-CHOICE-262

원문 표현: `cohomology class / vanishes`

선택한 번역: `코호몰로지 류 / 영이다`

군 전체가 사라지거나 코사이클 자체가 0이라는 뜻으로 바꾸지 않는다. 제한한 코사이클이 코바운더리이므로 그 류가 0이다.

#### KO-ETALE-CHOICE-263

원문 표현: `ordinary versus site cohomology`

선택한 번역: `기저 위상공간의 통상적 코호몰로지와 사이트 코호몰로지`

두 항의 층 F와 F^a, 그리고 기저 공간의 차이를 빠뜨리지 않는다. 큰 사이트와 작은 에탈 사이트라는 선택도 유지한다.

#### KO-ETALE-CHOICE-264

원문 표현: `any object / induction`

선택한 번역: `임의의 대상 / 귀납법`

어떤 대상이라는 모호한 존재 진술과 인덕션이라는 비수학적 표현을 고친다. 아핀 경우의 두 귀납 단계와 p=0의 별도 근거를 전부 남긴다.

#### KO-ETALE-CHOICE-265

원문 표현: `comes from a class`

선택한 번역: `어떤 류에서 온다`

스펙트럼 열로부터 해당 류가 체흐 코호몰로지 류의 상이라는 논리 역할을 보존한다. 원문에 없는 경계 사상이나 정준 동형을 추가하지 않는다.

#### KO-ETALE-CHOICE-266

원문 표현: `source coefficient and degree notation`

선택한 번역: `원문의 계수·차수 표기 보존`

F/F^a/f*F 및 겹친 p 표기는 의심 사항으로 별도 남기고 공식 원문의 수식을 바꾸지 않는다. 기준 번역의 복원은 그 수식의 타당성 보증이 아니다.

#### KO-ETALE-CHOICE-267

원문 표현: `separated / intersections / zeroth row`

선택한 번역: `분리됨 / 교차 / 0번째 행`

분리성으로 아핀 열린 부분들의 교차가 아핀이라는 이유를 복원한다. 도로의 교차로나 유사함이 아니며, 열과 행을 바꾸지 않는다.

#### KO-ETALE-CHOICE-268

원문 표현: `general case not treated`

선택한 번역: `일반적인 경우는 여기서 다루지 않는다`

기술적 생략과 그 경우를 뒷받침하는 두 정확한 인용을 유지한다. 본문에서 일반 경우의 완전한 직접 증명을 제공한 것처럼 쓰지 않는다.

#### KO-ETALE-CHOICE-269

원문 표현: `final object / right derived global sections`

선택한 번역: `끝 대상 / 대역 절단 함자의 오른쪽 유도함자`

S가 끝 대상이라는 사실과 해당 유도함자의 방향을 유지한다. 앞선 어휘와 일치시키되 이 문장의 외부 한국어 전거가 완비되었다고 주장하지 않는다.


