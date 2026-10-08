[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-048

`section-fpqc-descent`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1132)

충실 평탄 하강의 전체 논증을 복원한다. 하강 데이터와 유효성의 존재 조건, 가환그림, 양의 차수에서의 완전성, 세 단계의 밑변환 논증을 구분하여 옮긴다.

### 공식 원문

```tex
\section{Faithfully flat descent}
\label{section-fpqc-descent}

\noindent
In this section we discuss faithfully flat descent for quasi-coherent
modules. More precisely, we will prove quasi-coherent modules satisfy
effective descent with respect to fpqc coverings.

\begin{definition}
\label{definition-descent-datum}
Let $\mathcal{U} = \{ t_i : T_i \to T\}_{i \in I}$ be a family of
morphisms of schemes with fixed target. A {\it descent datum} for
quasi-coherent sheaves with respect to $\mathcal{U}$ is a collection
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$ where
\begin{enumerate}
\item $\mathcal{F}_i$ is a quasi-coherent sheaf on $T_i$, and
\item $\varphi_{ij} : \text{pr}_0^* \mathcal{F}_i \to
\text{pr}_1^* \mathcal{F}_j$ is an isomorphism of modules
on $T_i \times_T T_j$,
\end{enumerate}
such that the {\it cocycle condition} holds: the diagrams
$$
\xymatrix{
\text{pr}_0^*\mathcal{F}_i \ar[dr]_{\text{pr}_{02}^*\varphi_{ik}}
\ar[rr]^{\text{pr}_{01}^*\varphi_{ij}} & &
\text{pr}_1^*\mathcal{F}_j \ar[dl]^{\text{pr}_{12}^*\varphi_{jk}} \\
& \text{pr}_2^*\mathcal{F}_k
}
$$
commute on $T_i \times_T T_j \times_T T_k$.
This descent datum is called {\it effective} if there exist a quasi-coherent
sheaf $\mathcal{F}$ over $T$ and $\mathcal{O}_{T_i}$-module isomorphisms
$\varphi_i : t_i^* \mathcal{F} \cong \mathcal{F}_i$ compatible with
the maps $\varphi_{ij}$, namely
$$
\varphi_{ij} = \text{pr}_1^* (\varphi_j) \circ \text{pr}_0^* (\varphi_i)^{-1}.
$$
\end{definition}

\noindent
In this and the next section we discuss some ingredients of the proof
of the following theorem, as well as some related material.

\begin{theorem}
\label{theorem-descent-quasi-coherent}
If $\mathcal{V} = \{T_i \to T\}_{i\in I}$ is an fpqc covering, then all
descent data for quasi-coherent sheaves with respect to $\mathcal{V}$
are effective.
\end{theorem}

\begin{proof}
See
Descent, Proposition \ref{descent-proposition-fpqc-descent-quasi-coherent}.
\end{proof}

\noindent
In other words, the fibered category of quasi-coherent sheaves is a stack on
the fpqc site.
The proof of the theorem is in two steps. The first one is to realize that for
Zariski coverings this is easy (or well-known) using standard glueing of
sheaves (see
Sheaves, Section \ref{sheaves-section-glueing-sheaves})
and the locality of quasi-coherence. The second step is the case of an
fpqc covering of the form $\{\Spec(B) \to \Spec(A)\}$
where $A \to B$ is a faithfully flat ring map.
This is a lemma in algebra, which we now present.

\medskip\noindent
{\bf Descent of modules.}
If $A \to B$ is a ring map, we consider the complex
$$
(B/A)_\bullet : B \to B \otimes_A B \to B \otimes_A B \otimes_A B \to \ldots
$$
where $B$ is in degree 0, $B \otimes_A B$ in degree 1, etc, and the maps are
given by
\begin{eqnarray*}
b & \mapsto & 1 \otimes b - b \otimes 1, \\
b_0 \otimes b_1 & \mapsto & 1 \otimes b_0 \otimes b_1 - b_0 \otimes 1 \otimes
b_1 + b_0 \otimes b_1 \otimes 1, \\
& \text{etc.}
\end{eqnarray*}

\begin{lemma}
\label{lemma-algebra-descent}
If $A \to B$ is faithfully flat, then the complex $(B/A)_\bullet$ is exact in
positive degrees, and $H^0((B/A)_\bullet) = A$.
\end{lemma}

\begin{proof}
See Descent, Lemma \ref{descent-lemma-ff-exact}.
\end{proof}

\noindent
Grothendieck proves this in three steps. Firstly, he assumes that the map $A
\to B$ has a section, and constructs an explicit homotopy to the complex where
$A$ is the only nonzero term, in degree 0. Secondly, he observes that to prove
the result, it suffices to do so after a faithfully flat base change $A \to
A'$, replacing $B$ with $B' = B \otimes_A A'$. Thirdly, he applies the
faithfully flat base change $A \to A' = B$ and remark that the map
$A' = B \to B' = B \otimes_A B$ has a natural section.

\medskip\noindent
The same strategy proves the following lemma.

\begin{lemma}
\label{lemma-descent-modules}
If $A \to B$ is faithfully flat and $M$ is an $A$-module, then the
complex $(B/A)_\bullet \otimes_A M$ is exact in positive degrees, and
$H^0((B/A)_\bullet \otimes_A M) = M$.
\end{lemma}

\begin{proof}
See Descent, Lemma \ref{descent-lemma-ff-exact}.
\end{proof}

\begin{definition}
\label{definition-descent-datum-modules}
Let $A \to B$ be a ring map and $N$ a $B$-module. A {\it descent datum} for
$N$ with respect to $A \to B$ is an isomorphism
$\varphi : N \otimes_A B \cong B \otimes_A N$ of $B \otimes_A B$-modules such
that the diagram of $B \otimes_A B \otimes_A B$-modules
$$
\xymatrix{
{N \otimes_A B \otimes_A B} \ar[dr]_{\varphi_{02}} \ar[rr]^{\varphi_{01}} & &
{B \otimes_A N \otimes_A B} \ar[dl]^{\varphi_{12}} \\
& {B \otimes_A B \otimes_A N}
}
$$
commutes where $\varphi_{01} = \varphi \otimes \text{id}_B$ and similarly
for $\varphi_{12}$ and $\varphi_{02}$.
\end{definition}

\noindent
If $N' = B \otimes_A M$ for some $A$-module M, then it has a canonical descent
datum given by the map
$$
\begin{matrix}
\varphi_\text{can}: & N' \otimes_A B & \to & B \otimes_A N' \\
& b_0 \otimes m \otimes b_1 & \mapsto & b_0 \otimes b_1 \otimes m.
\end{matrix}
$$

\begin{definition}
\label{definition-effective-modules}
A descent datum $(N, \varphi)$ is called {\it effective} if there exists an
$A$-module $M$ such that $(N, \varphi) \cong (B \otimes_A M,
\varphi_\text{can})$, with the obvious notion of isomorphism of descent data.
\end{definition}

\noindent
Theorem \ref{theorem-descent-quasi-coherent} is a consequence the
following result.

\begin{theorem}
\label{theorem-descent-modules}
If $A \to B$ is faithfully flat then descent data with respect to $A\to B$
are effective.
\end{theorem}

\begin{proof}
See
Descent, Proposition \ref{descent-proposition-descent-module}.
See also
Descent, Remark \ref{descent-remark-homotopy-equivalent-cosimplicial-algebras}
for an alternative view of the proof.
\end{proof}

\begin{remarks}
\label{remarks-theorem-modules-exactness}
The results on descent of modules have several applications:
\begin{enumerate}
\item The exactness of the {\v C}ech complex in positive degrees for
the covering $\{\Spec(B) \to \Spec(A)\}$ where $A \to B$ is
faithfully flat. This will give some vanishing of cohomology.
\item If $(N, \varphi)$ is a descent datum with respect to a faithfully
flat map $A \to B$, then the corresponding $A$-module is given by
$$
M = \Ker \left(
\begin{matrix}
N & \longrightarrow & B \otimes_A N \\
n & \longmapsto & 1 \otimes n - \varphi(n \otimes 1)
\end{matrix}
\right).
$$
See
Descent, Proposition \ref{descent-proposition-descent-module}.
\end{enumerate}
\end{remarks}




%9.17.09

```

### 이전 번역

```tex
\section{충실히 평탄 강하}
\label{etale-cohomology-section-fpqc-descent}

\noindent 이 절에서는 준일관성 가군에 대한 충실히 평탄 강하에 대해 논의한다. 보다 정확하게는 준연접 가군이 fpqc 피복에 대해 유효 하강을 만족한다는 것을 증명할 것이다.

\begin{definition}
\label{etale-cohomology-definition-descent-datum}
$\mathcal{U} = \{ t_i : T_i \to T\}_{i \in I}$를 다음의 가족으로 설정한다.
고정 대상이 있는 스킴 중 사상. {\it 하강 기준}
$\mathcal{U}$에 대한 준연접층은 컬렉션이다.
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$ 여기서
\begin{enumerate}
\item $\mathcal{F}_i$는 $T_i$의 준연접층이고,
\item $\varphi_{ij} : \text{pr}_0^* \mathcal{F}_i \to
\text{pr}_1^* \mathcal{F}_j$는 다음의 동형사상이다. 가군
$T_i \times_T T_j$에서,
\end{enumerate}
{\it 코사이클 조건}는 다음 다이어그램을 보유한다.
$$
\xymatrix{
\text{pr}_0^*\mathcal{F}_i \ar[dr]_{\text{pr}_{02}^*\varphi_{ik}}
\ar[rr]^{\text{pr}_{01}^*\varphi_{ij}} & &
\text{pr}_1^*\mathcal{F}_j \ar[dl]^{\text{pr}_{12}^*\varphi_{jk}} \\
& \text{pr}_2^*\mathcal{F}_k
}
$$
$T_i \times_T T_j \times_T T_k$로 출퇴근하세요.
준일관성이 있는 경우 이 하강 데이텀을 {\it 유효}라고 한다.
층 $\mathcal{F}$ $T$ 및 $\mathcal{O}_{T_i}$-가군 동형사상
$\varphi_i : t_i^* \mathcal{F} \cong \mathcal{F}_i$ 호환 가능
지도 $\varphi_{ij}$, 즉
$$
\varphi_{ij} = \text{pr}_1^* (\varphi_j) \circ \text{pr}_0^* (\varphi_i)^{-1}.
$$
\end{definition}

\noindent 이 글과 다음 절에서는 다음 정리의 증명에 대한 일부 구성 요소와 관련 자료에 대해 논의한다.

\begin{theorem} \label{etale-cohomology-theorem-descent-quasi-coherent} $\mathcal{V} = \{T_i \to T\}_{i\in I}$가 fpqc 피복인 경우 $\mathcal{V}$에 대한 준연접층에 대한 모든 하강 데이터가 유효한다. \end{theorem}

\begin{proof} 하강, 명제 \ref{descent-proposition-fpqc-descent-quasi-coherent} 참조. \end{proof}

\noindent 즉, 준연접층의 파이버 범주는 fpqc 사이트에 스택이다. 정리의 증명은 2단계로 되어 있다. 첫 번째는 Zariski 피복의 경우 층의 표준 접착(층, 절 \ref{sheaves-section-glueing-sheaves} 참조)과 준 일관성의 국소성을 사용하여 이것이 쉽다는 것(또는 잘 알려져 있음)을 깨닫는 것이다. 두 번째 단계는 $\{\Spec(B) \to \Spec(A)\}$ 형식의 fpqc 피복의 경우이다. 여기서 $A \to B$는 충실히 평탄 환 맵이다. 이것은 우리가 지금 제시하는 대수학의 보조정리이다.

\medskip\noindent {\bf 가군의 하강.} $A \to B$가 환 지도인 경우 다음을 고려한다. 복합체 $$
(B/A)_\bullet : B \to B \otimes_A B \to B \otimes_A B \otimes_A B \to \ldots
$$ 여기서 $B$는 0, $B \otimes_A B$는 1 등이며 지도는 \begin{eqnarray*}
b & \mapsto & 1 \otimes b - b \otimes 1, \\
b_0 \otimes b_1 & \mapsto & 1 \otimes b_0 \otimes b_1 - b_0 \otimes 1 \otimes
b_1 + b_0 \otimes b_1 \otimes 1, \\
& \text{이하도 마찬가지이다.}
\end{eqnarray*}

\begin{lemma} \label{etale-cohomology-lemma-algebra-descent} $A \to B$가 충실히 평탄인 경우 복합체 $(B/A)_\bullet$는 양수로 정확하고 $H^0((B/A)_\bullet) = A$이다. \end{lemma}

\begin{proof} 하강, 보조정리 \ref{descent-lemma-ff-exact} 참조. \end{proof}

\noindent
Grothendieck은 이를 세 단계로 증명했다. 첫째, 그는 지도가 $A
\to B$는 절을 가지며, 복합체에 대한 명시적 호모토피를 구성한다.
$A$는 0 정도에서 0이 아닌 유일한 항이다. 둘째, 그는 증명하기 위해 그것을 관찰합니다
결과적으로, 충실히 평탄 기본 변경 $A \to A'$, replacing $B$ 와 함께 $B' = B \otimes_A A'$. 셋째, 그는 다음을 적용한다.
충실히 평탄 기본 변경 $A \to A' = B$ 및 비고 지도
$A' = B \to B' = B \otimes_A B$에는 자연적인 절이 있다.

\medskip\noindent 동일한 전략으로 다음 보조정리가 증명된다.

\begin{lemma} \label{etale-cohomology-lemma-descent-modules} $A \to B$가 충실히 평탄이고 $M$가 $A$-가군인 경우 복합체 $(B/A)_\bullet \otimes_A M$ 양의 각도로 정확하며 $H^0((B/A)_\bullet \otimes_A M) = M$이다. \end{lemma}

\begin{proof} 하강, 보조정리 \ref{descent-lemma-ff-exact} 참조. \end{proof}

\begin{definition}
\label{etale-cohomology-definition-descent-datum-modules}
$A \to B$는 환 지도이고 $N$는 $B$-가군라고 가정한다. {\it 하강 기준}
$N$에 대하여$A \to B$은동형사상
$\varphi : N \otimes_A B \cong B \otimes_A N$ 중 $B \otimes_A B$-가군 등
$B \otimes_A B \otimes_A B$-가군의 다이어그램은
$$
\xymatrix{
{N \otimes_A B \otimes_A B} \ar[dr]_{\varphi_{02}} \ar[rr]^{\varphi_{01}} & &
{B \otimes_A N \otimes_A B} \ar[dl]^{\varphi_{12}} \\
& {B \otimes_A B \otimes_A N}
}
$$
$\varphi_{01} = \varphi \otimes \text{id}_B$에서 통근하며 이와 유사하게
$\varphi_{12}$ 및 $\varphi_{02}$의 경우.
\end{definition}

\noindent
만약에$N' = B \otimes_A M$어떤 사람들에게는$A$-가군M, 그러면 정식 하강을 가집니다.
지도가 제공하는 데이텀
$$
\begin{matrix}
\varphi_\text{can}: & N' \otimes_A B & \to & B \otimes_A N' \\
& b_0 \otimes m \otimes b_1 & \mapsto & b_0 \otimes b_1 \otimes m.
\end{matrix}
$$

\begin{definition}
\label{etale-cohomology-definition-effective-modules}
하강 기준점 $(N, \varphi)$은 {\it 유효}라고 한다.
$A$-가군 $M$ $(N, \varphi) \cong (B \otimes_A M,
\varphi_\text{can})$, 하강 데이터의 동형사상라는 명백한 개념을 사용한다.
\end{definition}

\noindent 정리 \ref{etale-cohomology-theorem-descent-quasi-coherent}는 다음 결과의 결과이다.

\begin{theorem} \label{etale-cohomology-theorem-descent-modules} $A \to B$가 충실히 평탄인 경우 $A\to B$에 대한 하강 데이터가 유효한다. \end{theorem}

\begin{proof} 하강, 명제 \ref{descent-proposition-descent-module} 참조. 증명의 대체 보기는 하강, 비고 \ref{descent-remark-homotopy-equivalent-cosimplicial-algebras}를 참조하라. \end{proof}

\begin{remarks}
\label{etale-cohomology-remarks-theorem-modules-exactness}
가군의 하강 결과는 여러 가지 용도로 사용된다.
\begin{enumerate}
\item Čech 복합체의 완전성은 양수로 표시된다.
피복 $\{\Spec(B) \to \Spec(A)\}$ 여기서 $A \to B$는
충실히 평탄. 그러면 코호몰로지 중 일부 소멸이 제공된다.
\item $(N, \varphi)$가 충실한 하강 기준점인 경우
평면 지도 $A \to B$이면 해당 $A$-가군은 다음과 같이 제공된다.
$$
M = \Ker \left(
\begin{matrix}
N & \longrightarrow & B \otimes_A N \\
n & \longmapsto & 1 \otimes n - \varphi(n \otimes 1)
\end{matrix}
\right).
$$
보다
하강, 명제 \ref{descent-proposition-descent-module}.
\end{enumerate}
\end{remarks}




%9.17.09

```

### 수정 번역

```tex
\section{충실 평탄 하강}
\label{etale-cohomology-section-fpqc-descent}

\noindent
이 절에서는 준연접 가군의 충실 평탄 하강을 논의한다.
더 정확히 말하면, 준연접 가군에 대해 fpqc 피복에 관한 하강 데이터가 유효함을 증명한다.

\begin{definition}
\label{etale-cohomology-definition-descent-datum}
$\mathcal{U} = \{ t_i : T_i \to T\}_{i \in I}$를 공역이 같은 스킴 사상들의 모임이라 하자.
$\mathcal{U}$에 관한 준연접층의 {\it 하강 데이터}란 다음 조건을 만족하는 자료
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$이다.
\begin{enumerate}
\item $\mathcal{F}_i$는 $T_i$ 위의 준연접층이다.
\item $\varphi_{ij} : \text{pr}_0^* \mathcal{F}_i \to
\text{pr}_1^* \mathcal{F}_j$는 $T_i \times_T T_j$ 위의 가군 동형사상이다.
\end{enumerate}
또한 {\it 코사이클 조건}을 만족해야 한다. 즉, 다음 그림이
$$
\xymatrix{
\text{pr}_0^*\mathcal{F}_i \ar[dr]_{\text{pr}_{02}^*\varphi_{ik}}
\ar[rr]^{\text{pr}_{01}^*\varphi_{ij}} & &
\text{pr}_1^*\mathcal{F}_j \ar[dl]^{\text{pr}_{12}^*\varphi_{jk}} \\
& \text{pr}_2^*\mathcal{F}_k
}
$$
$T_i \times_T T_j \times_T T_k$ 위에서 가환해야 한다.
이 하강 데이터에 대해 $T$ 위의 준연접층 $\mathcal{F}$와
사상들 $\varphi_{ij}$에 양립하는 $\mathcal{O}_{T_i}$-가군 동형사상들
$\varphi_i : t_i^* \mathcal{F} \cong \mathcal{F}_i$가 존재하면,
이 데이터를 {\it 유효하다}고 한다. 여기서 양립성이란 다음 등식을 뜻한다.
$$
\varphi_{ij} = \text{pr}_1^* (\varphi_j) \circ \text{pr}_0^* (\varphi_i)^{-1}.
$$
\end{definition}

\noindent
이 절과 다음 절에서는 다음 정리를 증명하는 데 필요한 몇 가지 요소와 관련 내용을 논의한다.

\begin{theorem}
\label{etale-cohomology-theorem-descent-quasi-coherent}
$\mathcal{V} = \{T_i \to T\}_{i\in I}$가 fpqc 피복이면,
$\mathcal{V}$에 관한 준연접층의 모든 하강 데이터는 유효하다.
\end{theorem}

\begin{proof}
하강 장의 명제 \ref{descent-proposition-fpqc-descent-quasi-coherent}를 보라.
\end{proof}

\noindent
다시 말해, 준연접층들의 올범주는 fpqc 사이트 위의 스택이다.
정리의 증명은 두 단계로 이루어진다. 첫 번째 단계는 자리스키 피복의 경우이다.
이 경우에는 층의 표준적인 붙이기
(층 장의 절 \ref{sheaves-section-glueing-sheaves} 참조)와 준연접성의 국소성을 이용하면
결과를 쉽게 얻을 수 있으며, 잘 알려져 있다고 보아도 된다.
두 번째 단계는 $A \to B$가 충실하게 평탄한 환 사상일 때
$\{\Spec(B) \to \Spec(A)\}$ 꼴의 fpqc 피복을 다루는 것이다.
이는 대수학의 보조정리로 귀착되며, 이제 그 내용을 제시한다.

\medskip\noindent
{\bf 가군의 하강.}
$A \to B$가 환 사상이면 다음 복합체를 생각한다.
$$
(B/A)_\bullet : B \to B \otimes_A B \to B \otimes_A B \otimes_A B \to \ldots
$$
여기서 $B$는 차수 0에, $B \otimes_A B$는 차수 1에 놓이며, 이후도 같은 방식이다.
사상들은 다음과 같이 주어진다.
\begin{eqnarray*}
b & \mapsto & 1 \otimes b - b \otimes 1, \\
b_0 \otimes b_1 & \mapsto & 1 \otimes b_0 \otimes b_1 - b_0 \otimes 1 \otimes
b_1 + b_0 \otimes b_1 \otimes 1, \\
& \text{이하도 마찬가지이다.}
\end{eqnarray*}

\begin{lemma}
\label{etale-cohomology-lemma-algebra-descent}
$A \to B$가 충실하게 평탄하면, 복합체 $(B/A)_\bullet$는 양의 차수에서 완전하고
$H^0((B/A)_\bullet) = A$이다.
\end{lemma}

\begin{proof}
하강 장의 보조정리 \ref{descent-lemma-ff-exact}를 보라.
\end{proof}

\noindent
Grothendieck은 이를 세 단계로 증명한다. 먼저 사상 $A \to B$가 절단을 갖는다고 가정하고,
차수 0의 $A$만이 영이 아닌 항인 복합체로 가는 호모토피를 구체적으로 구성한다.
다음으로, 결과를 증명하려면 충실하게 평탄한 밑변환 $A \to A'$을 한 뒤에 증명하면
충분함을 관찰한다. 이때 $B$는 $B' = B \otimes_A A'$로 바뀐다.
마지막으로, 충실하게 평탄한 밑변환 $A \to A' = B$를 적용하고
사상 $A' = B \to B' = B \otimes_A B$가 자연스러운 절단을 갖는다는 점을 이용한다.

\medskip\noindent
같은 전략으로 다음 보조정리를 증명할 수 있다.

\begin{lemma}
\label{etale-cohomology-lemma-descent-modules}
$A \to B$가 충실하게 평탄하고 $M$이 $A$-가군이면,
복합체 $(B/A)_\bullet \otimes_A M$은 양의 차수에서 완전하고
$H^0((B/A)_\bullet \otimes_A M) = M$이다.
\end{lemma}

\begin{proof}
하강 장의 보조정리 \ref{descent-lemma-ff-exact}를 보라.
\end{proof}

\begin{definition}
\label{etale-cohomology-definition-descent-datum-modules}
$A \to B$를 환 사상이라 하고 $N$을 $B$-가군이라 하자.
$A \to B$에 관한 $N$의 {\it 하강 데이터}란 다음 조건을 만족하는
$B \otimes_A B$-가군 동형사상 $\varphi : N \otimes_A B \cong B \otimes_A N$이다.
즉, $B \otimes_A B \otimes_A B$-가군의 그림
$$
\xymatrix{
{N \otimes_A B \otimes_A B} \ar[dr]_{\varphi_{02}} \ar[rr]^{\varphi_{01}} & &
{B \otimes_A N \otimes_A B} \ar[dl]^{\varphi_{12}} \\
& {B \otimes_A B \otimes_A N}
}
$$
이 가환해야 한다. 여기서 $\varphi_{01} = \varphi \otimes \text{id}_B$이고,
$\varphi_{12}$와 $\varphi_{02}$도 마찬가지로 정의한다.
\end{definition}

\noindent
어떤 $A$-가군 M에 대해 $N' = B \otimes_A M$이면,
다음 사상으로 주어지는 표준 하강 데이터가 존재한다.
$$
\begin{matrix}
\varphi_\text{can}: & N' \otimes_A B & \to & B \otimes_A N' \\
& b_0 \otimes m \otimes b_1 & \mapsto & b_0 \otimes b_1 \otimes m.
\end{matrix}
$$

\begin{definition}
\label{etale-cohomology-definition-effective-modules}
하강 데이터 $(N, \varphi)$에 대해 $A$-가군 $M$이 존재하여
$(N, \varphi) \cong (B \otimes_A M, \varphi_\text{can})$이 성립하면
이 데이터를 {\it 유효하다}고 한다.
여기서는 하강 데이터 사이의 동형사상이라는 자연스러운 개념을 사용한다.
\end{definition}

\noindent
정리 \ref{etale-cohomology-theorem-descent-quasi-coherent}는 다음 결과로부터 따른다.

\begin{theorem}
\label{etale-cohomology-theorem-descent-modules}
$A \to B$가 충실하게 평탄하면 $A\to B$에 관한 하강 데이터는 유효하다.
\end{theorem}

\begin{proof}
하강 장의 명제 \ref{descent-proposition-descent-module}를 보라.
증명을 다른 관점에서 보는 방법은 하강 장의 비고
\ref{descent-remark-homotopy-equivalent-cosimplicial-algebras}도 참조하라.
\end{proof}

\begin{remarks}
\label{etale-cohomology-remarks-theorem-modules-exactness}
가군의 하강에 관한 결과들은 여러 곳에 응용된다.
\begin{enumerate}
\item $A \to B$가 충실하게 평탄할 때, 피복 $\{\Spec(B) \to \Spec(A)\}$에 대한
Čech 복합체는 양의 차수에서 완전하다. 이로부터 몇 가지 코호몰로지 소멸 결과를 얻는다.
\item $(N, \varphi)$가 충실하게 평탄한 사상 $A \to B$에 관한 하강 데이터이면,
이에 대응하는 $A$-가군은 다음과 같이 주어진다.
$$
M = \Ker \left(
\begin{matrix}
N & \longrightarrow & B \otimes_A N \\
n & \longmapsto & 1 \otimes n - \varphi(n \otimes 1)
\end{matrix}
\right).
$$
하강 장의 명제 \ref{descent-proposition-descent-module}를 보라.
\end{enumerate}
\end{remarks}


```

### 원문의 표기와 구별할 사항

- 환 사상이 절단을 가진다는 원문의 표현을 유지한다. 설명된 자연스러운 환 준동형은 곱셈에 의한 되당김이지만, 기준 번역에서 새 사상식이나 수정된 용어를 추가하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-193

원문 표현: `descent datum / effective`

선택한 번역: `하강 데이터 / 유효하다`

기준점·기준이라는 번역을 버리고 자료와 그 존재 조건을 분명히 한다. T 위의 층과 양립하는 동형사상들이 존재해야 한다는 양화를 보존한다. 외부 사전의 최급강하법은 이 뜻의 전거가 아니므로 사용하지 않는다.

#### KO-ETALE-CHOICE-194

원문 표현: `quasi-coherent / faithfully flat`

선택한 번역: `준연접 / 충실하게 평탄`

준일관성·평면이라는 다른 개념으로 갈라지지 않게 한다. KMS의 연접층·평탄성은 어휘 일부만 뒷받침하며, 준연접성과 충실 평탄성의 정확한 가정은 공식 문맥으로 확인한다.

#### KO-ETALE-CHOICE-195

원문 표현: `cocycle condition / commute`

선택한 번역: `코사이클 조건 / 가환하다`

출퇴근이 아니라 세 합성 사상의 양립 조건이다. KMS에는 쌍대순환·쌍대사이클이라는 대안도 있으나 기존 장의 코사이클을 유지하고 실제 그림을 함께 둔다. 이 선택을 유일한 표준어로 주장하지 않는다.

#### KO-ETALE-CHOICE-196

원문 표현: `fibered category / stack`

선택한 번역: `올범주 / 스택`

모든 사상이 가역이라는 새 가정을 넣지 않는다. 이 원문의 준연접층 범주에 fibred in groupoids라는 말을 추가하지 않는다.

#### KO-ETALE-CHOICE-197

원문 표현: `Zariski gluing / affine faithfully flat covering`

선택한 번역: `자리스키 붙이기와 충실 평탄 아핀 피복`

증명의 두 단계를 나누고 준연접성의 국소성을 빠뜨리지 않는다. 사상 방향과 피복의 형식은 그대로이다.

#### KO-ETALE-CHOICE-198

원문 표현: `degree zero / exact in positive degrees`

선택한 번역: `차수 0 / 양의 차수에서 완전`

각도·정도·양수로 정확하다는 오역을 제거한다. 0차 코호몰로지에 관한 별도 결론과 양의 차수에서의 완전성을 구별한다. KMS의 완전열은 exact의 한정된 어휘 근거이다.

#### KO-ETALE-CHOICE-199

원문 표현: `section / explicit homotopy / faithfully flat base change`

선택한 번역: `절단 / 구체적인 호모토피 / 충실 평탄 밑변환`

절은 책의 구획이 아니다. 세 단계 중 환을 B 텐서 A-prime으로 바꾸는 가운데 단계가 무너지지 않도록 전부 복원한다. 원문의 section 표현을 독자에게 알리지 않고 retraction으로 고치지 않는다.

#### KO-ETALE-CHOICE-200

원문 표현: `module descent cocycle`

선택한 번역: `가군 하강 데이터의 가환 조건`

동형사상이 어느 환 위의 가군 사상인지, 세 인자의 그림과 각 phi의 정의를 보존한다. 문장의 주어·공역·조건을 다른 문장으로 흩뜨리지 않는다.

#### KO-ETALE-CHOICE-201

원문 표현: `canonical descent for some module`

선택한 번역: `어떤 가군에 대한 표준 하강 데이터`

사람에 관한 표현을 제거한다. M은 원문에서도 이 문장에서는 수학 모드 밖에 있으므로 수학 토큰을 추가하는 재편집은 하지 않는다.

#### KO-ETALE-CHOICE-202

원문 표현: `applications / kernel formula`

선택한 번역: `응용 / 대응하는 가군의 핵 공식`

피복에 대한 Čech 완전성과 실제 가군을 구성하는 핵 공식을 별개의 두 응용으로 유지한다. 단순히 여러 용도가 있다고 요약하지 않는다.


