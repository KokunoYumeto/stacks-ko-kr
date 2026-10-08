[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-020

`section-glueing-etale`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L22838)

도입부·정의 전체: 사라진 ph/fppf 결과를 복원하고, 공역이 고정된 모음·코사이클 조건·유효성의 필요충분조건을 연결된 문장으로 번역한다. 내림차순은 하강 이론이 아니다. commute를 출퇴근으로 옮기지 않는다.

### 공식 원문

```tex
\section{Descending \'etale sheaves}
\label{section-glueing-etale}

\noindent
We prove that \'etale sheaves ``glue'' in the fppf and h topology
and related results. We have already shown the following related
results
\begin{enumerate}
\item Lemma \ref{lemma-describe-pullback} tells us that a sheaf
on the small \'etale site of a scheme $S$ determines a sheaf on the
big \'etale site of $S$ satisfying the sheaf condition for
fpqc coverings (and a fortiori for Zariski, \'etale, smooth, syntomic,
and fppf coverings),
\item Lemma \ref{lemma-describe-pullback-pi-fppf} is a restatement of
the previous point for the fppf topology,
\item Lemma \ref{lemma-describe-pullback-pi-ph} proves the same for the
ph topology,
\item Lemma \ref{lemma-describe-pullback-pi-h} proves the same for the
h topology,
\item Lemma \ref{lemma-descent-sheaf-fppf-etale} is a version of
fppf descent for \'etale sheaves, and
\item Remark \ref{remark-cohomological-descent-finite} tells us that
we have descent of \'etale sheaves for finite surjective morphisms
(we will clarify and strengthen this below).
\end{enumerate}
In the chapter on simplicial spaces we will prove some additional
results on this, see for example
Simplicial Spaces, Sections \ref{spaces-simplicial-section-fppf-hypercovering}
and \ref{spaces-simplicial-section-proper-hypercovering-spaces}.

\medskip\noindent
In order to conveniently express our results we need some notation.
Let $\mathcal{U} = \{f_i : X_i \to X\}$
be a family of morphisms of schemes with fixed target.
A {\it descent datum} for \'etale sheaves with respect to
$\mathcal{U}$ is a family
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$ where
\begin{enumerate}
\item $\mathcal{F}_i$ is in $\Sh(X_{i, \etale})$, and
\item $\varphi_{ij} :
\text{pr}_{0, small}^{-1} \mathcal{F}_i
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}_j$
is an isomorphism in $\Sh((X_i \times_X X_j)_\etale)$
\end{enumerate}
such that the {\it cocycle condition} holds: the diagrams
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}_i
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi_{ik}}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi_{ij}} & &
\text{pr}_{1, small}^{-1}\mathcal{F}_j
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi_{jk}} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}_k
}
$$
commute in $\Sh((X_i \times_X X_j \times_X X_k)_\etale)$.
There is an obvious notion of {\it morphisms of descent data}
and we obtain a category of descent data.
A descent datum
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$
is called {\it effective} if there exist a
$\mathcal{F}$ in $\Sh(X_\etale)$ and isomorphisms
$\varphi_i : f_{i, small}^{-1} \mathcal{F} \to \mathcal{F}_i$
in $\Sh(X_{i, \etale})$ compatible with the $\varphi_{ij}$, i.e.,
such that
$$
\varphi_{ij} =
\text{pr}_{1, small}^{-1} (\varphi_j) \circ
\text{pr}_{0, small}^{-1} (\varphi_i^{-1})
$$
Another way to say this is the following. Given an object $\mathcal{F}$
of $\Sh(X_\etale)$ we obtain the {\it canonical descent datum}
$(f_{i, small}^{-1}\mathcal{F}_i, c_{ij})$ where $c_{ij}$
is the canonical isomorphism
$$
c_{ij} : \text{pr}_{0, small}^{-1} f_{i, small}^{-1}\mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} f_{j, small}^{-1}\mathcal{F}
$$
The descent datum
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$
is effective if and only if it is isomorphic to the canonical
descent datum associated to some $\mathcal{F}$ in $\Sh(X_\etale)$.

\medskip\noindent
If the family consists of a single morphism $\{X \to Y\}$,
then we think of a descent datum as a pair $(\mathcal{F}, \varphi)$
where $\mathcal{F}$ is an object of $\Sh(X_\etale)$ and
$\varphi$ is an isomorphism
$$
\text{pr}_{0, small}^{-1} \mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}
$$
in $\Sh((X \times_Y X)_\etale)$ such that the cocycle condition holds:
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi} & &
\text{pr}_{1, small}^{-1}\mathcal{F}
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}
}
$$
commutes in $\Sh((X \times_Y X \times_Y X)_\etale)$.
There is a notion of morphisms of descent data and effectivity
exactly as before.

\medskip\noindent
We first prove effective descent for surjective integral morphisms.


```

### 이전 번역

```tex
\section{내림차순 에탈 층} \label{etale-cohomology-section-glueing-etale}

\noindent 우리는 fppf와 h 위상에서 에탈 층 ``붙이기'' 및 관련 결과를 증명했다. 우리는 이미 다음과 같은 관련 결과를 보여주었습니다. \begin{enumerate} \item 보조정리 \ref{etale-cohomology-lemma-describe-pullback}는 스킴 $S$의 작은 에탈 사이트에 대한 층이 결정한다는 것을 알려줍니다. fpqc 피복에 대한 층 조건을 만족하는 $S$의 큰 에탈 사이트에 대한 층 (그리고 더욱이 Zariski, 에탈, 매끄러운, 신토믹 및 fppf 피복), \item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-fppf}는 fppf 위상, \item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-ph}에 대한 이전 요점을 다시 설명한 것이다. ph 위상, \item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-h}는 h 위상, \item 보조정리 \ref{etale-cohomology-lemma-descent-sheaf-fppf-etale}에 대해 동일한 것을 증명한다. 에탈 층, 그리고 \item 비고 \ref{etale-cohomology-remark-cohomological-descent-finite}는 유한 전사 사상에 대한 에탈 층의 하강을 가지고 있음을 알려줍니다(아래에서 이를 명확히 하고 강화하겠습니다). \end{enumerate} 단순 공간에 관한 장에서 이에 대한 몇 가지 추가 결과를 증명할 것이다. 예 단순 공간, 절 \ref{spaces-simplicial-section-fppf-hypercovering} 및 \ref{spaces-simplicial-section-proper-hypercovering-spaces}를 참조하라.

\medskip\noindent
결과를 편리하게 표현하려면 몇 가지 표기법이 필요한다.
$\mathcal{U} = \{f_i : X_i \to X\}$
대상이 고정된 스킴의 사상 계열이어야 한다.
에탈 층에 대한 {\it 하강 기준}
$\mathcal{U}$은(는) 가족입니다
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$ 여기서
\begin{enumerate}
\item $\mathcal{F}_i$는 $\Sh(X_{i, \etale})$에 있고
\item $\varphi_{ij} :
\text{pr}_{0, small}^{-1} \mathcal{F}_i
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}_j$
$\Sh((X_i \times_X X_j)_\etale)$의 동형사상이다.
\end{enumerate}
{\it 코사이클 조건}는 다음 다이어그램을 보유한다.
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}_i
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi_{ik}}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi_{ij}} & &
\text{pr}_{1, small}^{-1}\mathcal{F}_j
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi_{jk}} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}_k
}
$$
$\Sh((X_i \times_X X_j \times_X X_k)_\etale)$로 출퇴근하세요.
분명한 개념이 있다.{\it 사상하강 데이터}
그리고 우리는 하강 데이터의 범주를 얻습니다.
하강 기준점
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$
존재하는 경우 {\it 유효}라고 한다.
$\mathcal{F}$~에$\Sh(X_\etale)$그리고동형사상
$\varphi_i : f_{i, small}^{-1} \mathcal{F} \to \mathcal{F}_i$
$\Sh(X_{i, \etale})$는 $\varphi_{ij}$와 호환된다. 즉,
그렇게
$$
\varphi_{ij} =
\text{pr}_{1, small}^{-1} (\varphi_j) \circ
\text{pr}_{0, small}^{-1} (\varphi_i^{-1})
$$
이것을 말하는 또 다른 방법은 다음과 같습니다. 주어진 객체 $\mathcal{F}$
$\Sh(X_\etale)$에서 {\it 정식 하강 데이터}를 얻습니다.
$(f_{i, small}^{-1}\mathcal{F}_i, c_{ij})$ 여기서 $c_{ij}$
정식 동형사상
$$
c_{ij} : \text{pr}_{0, small}^{-1} f_{i, small}^{-1}\mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} f_{j, small}^{-1}\mathcal{F}
$$
하강 데이텀
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$
효과적이다. 필요충분조건은 이는 표준과 동형이다.
일부와 연관된 하강 데이텀$\mathcal{F}$~에$\Sh(X_\etale)$.

\medskip\noindent
패밀리가 단일 사상 $\{X \to Y\}$로 구성된 경우,
그런 다음 하강 기준점을 $(\mathcal{F}, \varphi)$ 쌍으로 생각한다.
여기서 $\mathcal{F}$는 $\Sh(X_\etale)$의 객체이고
$\varphi$는 동형사상이다.
$$
\text{pr}_{0, small}^{-1} \mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}
$$
$\Sh((X \times_Y X)_\etale)$에서 보조주기 조건은 다음을 유지한다.
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi} & &
\text{pr}_{1, small}^{-1}\mathcal{F}
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}
}
$$
$\Sh((X \times_Y X \times_Y X)_\etale)$에서 통근한다.
하강 데이터와 유효성에 사상라는 개념이 있다.
이전과 똑같습니다.

\medskip\noindent 먼저 전사 정역 사상에 대한 유효 하강을 증명한다.


```

### 수정 번역

```tex
\section{에탈 층의 하강}
\label{etale-cohomology-section-glueing-etale}

\noindent
에탈 층이 fppf 위상과 h 위상에서 ``붙여진다''는 사실과 관련 결과들을 증명한다.
이와 관련하여 다음 결과들은 이미 증명했다.
\begin{enumerate}
\item 보조정리 \ref{etale-cohomology-lemma-describe-pullback}에 따르면, 스킴 $S$의 작은 에탈 사이트 위의
층은 fpqc 피복에 대한 층 조건을 만족하는 $S$의 큰 에탈 사이트 위의 층을 결정한다.
따라서 자리스키, 에탈, 매끄러운, 신토믹, fppf 피복에 대한 층 조건도 만족한다.
\item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-fppf}는 앞의 사실을 fppf 위상에 대해
다시 서술한 것이다.
\item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-ph}는 ph 위상에 대해 같은 사실을 증명한다.
\item 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-h}는 h 위상에 대해 같은 사실을 증명한다.
\item 보조정리 \ref{etale-cohomology-lemma-descent-sheaf-fppf-etale}는 에탈 층에 대한 fppf 하강의 한 형태이다.
\item 비고 \ref{etale-cohomology-remark-cohomological-descent-finite}에 따르면, 에탈 층은 유한 전사
사상에 대해 하강한다. 아래에서 이 사실을 명확히 하고 강화한다.
\end{enumerate}
단체적 공간 장에서는 이에 관한 몇 가지 결과를 더 증명한다.
예를 들어 단체적 공간 장의 절 \ref{spaces-simplicial-section-fppf-hypercovering}과
\ref{spaces-simplicial-section-proper-hypercovering-spaces}를 보라.

\medskip\noindent
결과를 편리하게 서술하기 위해 몇 가지 표기를 도입한다.
$\mathcal{U} = \{f_i : X_i \to X\}$를 공역이 고정된 스킴 사상들의 모음이라 하자.
$\mathcal{U}$에 대한 에탈 층의 {\it 하강 자료}란 다음 조건을 만족하는 모음
$((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$이다.
\begin{enumerate}
\item $\mathcal{F}_i$는 $\Sh(X_{i, \etale})$의 대상이다.
\item $\varphi_{ij} :
\text{pr}_{0, small}^{-1} \mathcal{F}_i
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}_j$는
$\Sh((X_i \times_X X_j)_\etale)$에서의 동형사상이다.
\end{enumerate}
여기에 {\it 코사이클 조건}을 요구한다. 즉, 다음 그림이
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}_i
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi_{ik}}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi_{ij}} & &
\text{pr}_{1, small}^{-1}\mathcal{F}_j
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi_{jk}} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}_k
}
$$
$\Sh((X_i \times_X X_j \times_X X_k)_\etale)$에서 가환해야 한다.
{\it 하강 자료의 사상}은 자연스럽게 정의되며, 이로써 하강 자료의 범주를 얻는다.
하강 자료 $((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$에 대해,
$\Sh(X_\etale)$의 대상 $\mathcal{F}$와
$\Sh(X_{i, \etale})$에서의 동형사상들
$\varphi_i : f_{i, small}^{-1} \mathcal{F} \to \mathcal{F}_i$가 존재하여
$\varphi_{ij}$와 양립할 때, 즉
$$
\varphi_{ij} =
\text{pr}_{1, small}^{-1} (\varphi_j) \circ
\text{pr}_{0, small}^{-1} (\varphi_i^{-1})
$$
일 때, 이 하강 자료를 {\it 유효하다}고 한다.
이를 다른 방식으로 서술할 수도 있다. $\Sh(X_\etale)$의 대상 $\mathcal{F}$가 주어지면
{\it 표준 하강 자료} $(f_{i, small}^{-1}\mathcal{F}_i, c_{ij})$를 얻는다.
여기서 $c_{ij}$는 표준 동형사상
$$
c_{ij} : \text{pr}_{0, small}^{-1} f_{i, small}^{-1}\mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} f_{j, small}^{-1}\mathcal{F}
$$
이다. 하강 자료 $((\mathcal{F}_i)_{i \in I}, (\varphi_{ij})_{i, j \in I})$가
유효할 필요충분조건은 그것이 $\Sh(X_\etale)$의 어떤 대상 $\mathcal{F}$에
대응하는 표준 하강 자료와 동형인 것이다.

\medskip\noindent
사상들의 모음이 하나의 사상 $\{X \to Y\}$으로 이루어져 있다면,
하강 자료를 쌍 $(\mathcal{F}, \varphi)$로 생각한다.
여기서 $\mathcal{F}$는 $\Sh(X_\etale)$의 대상이고,
$\varphi$는 $\Sh((X \times_Y X)_\etale)$에서의 동형사상
$$
\text{pr}_{0, small}^{-1} \mathcal{F}
\longrightarrow
\text{pr}_{1, small}^{-1} \mathcal{F}
$$
이며, 코사이클 조건을 만족한다. 즉, 그림
$$
\xymatrix{
\text{pr}_{0, small}^{-1}\mathcal{F}
\ar[dr]_{\text{pr}_{02, small}^{-1}\varphi}
\ar[rr]^{\text{pr}_{01, small}^{-1}\varphi} & &
\text{pr}_{1, small}^{-1}\mathcal{F}
\ar[dl]^{\text{pr}_{12, small}^{-1}\varphi} \\
& \text{pr}_{2, small}^{-1}\mathcal{F}
}
$$
이 $\Sh((X \times_Y X \times_Y X)_\etale)$에서 가환한다.
하강 자료의 사상과 유효성도 앞에서와 똑같이 정의한다.

\medskip\noindent
먼저 전사 정수적 사상에 대한 유효 하강을 증명한다.


```

### 원문의 표기와 구별할 사항

- 표준 하강 자료의 공식 원문은 f_i의 역상에 F_i를 쓴다. F로 조용히 고치지 않았다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-090

원문 표현: `descent / descending`

선택한 번역: `하강 / 하강에 관한`

자료를 밑 공간으로 내려 보내는 이론이다. 수의 내림차순이 아니다. 사전의 최급강하법은 다른 분야이므로 이 용어의 학술적 전거로 쓰지 않는다.

#### KO-ETALE-CHOICE-091

원문 표현: `sheaf`

선택한 번역: `층`

대한수학회의 sheaf 항목은 층, 다발을 제시한다. 기존 판본의 층을 유지하여 벡터 다발과의 불필요한 혼동을 피한다.

#### KO-ETALE-CHOICE-092

원문 표현: `commuting diagrams`

선택한 번역: `가환하는 그림`

대한수학회의 commutative diagram은 가환다이어그램, 가환그림이다. 여기서는 두 합성 사상의 일치를 뜻한다. 출퇴근이라는 일상 동사와 무관하다.

#### KO-ETALE-CHOICE-093

원문 표현: `cocycle condition`

선택한 번역: `코사이클 조건`

정의의 정확한 가환 삼각형과 함께 기존 음역을 유지한다. 대한수학회는 쌍대순환/쌍대사이클을 제시하므로 코사이클이라는 정확한 어형을 그 사전이 입증한다고 주장하지 않는다.

#### KO-ETALE-CHOICE-094

원문 표현: `effective if and only if`

선택한 번역: `유효할 필요충분조건`

전역 층에서 오는 표준 자료와의 동형이라는 양방향 조건을 완전한 문장으로 복원했다. 단지 존재를 느슨하게 암시하는 말이 아니다.

#### KO-ETALE-CHOICE-095

원문 표현: `datum / family with fixed target`

선택한 번역: `자료 / 공역이 고정된 사상들의 모음`

datum은 기준점이나 판정 기준이 아니다. 정해진 X로 가는 사상들의 모음과 그 위의 층·동형사상을 원문의 항목대로 분리했다.

#### KO-ETALE-CHOICE-096

원문 표현: `simplicial spaces`

선택한 번역: `단체적 공간`

simple(단순)과 simplicial을 구별한다. 해당 장에 대한 두 참조와 hypercovering의 문맥을 보존했다. 외부 한국어 문장 전거는 아직 확보하지 못했다.


