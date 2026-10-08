[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-056

`section-examples-sheaves`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2391)

세 층의 정의·표현 가능성·상수층의 두 위상에 대한 층화 및 구조층을 전체 문맥에서 복원한다. 준군 스킴이라는 실제 참조 장 제목도 일치시킨다.

### 공식 원문

```tex
\section{Examples of sheaves}
\label{section-examples-sheaves}

\noindent
Let $S$ and $\tau$ be as in Section \ref{section-big-small}.
We have already seen that any representable presheaf is a sheaf on
$(\Sch/S)_\tau$ or $S_\tau$, see
Lemma \ref{lemma-representable-sheaf-fpqc}
and
Remark \ref{remark-fpqc-finest}.
Here are some special cases.

\begin{definition}
\label{definition-additive-sheaf}
On any of the sites $(\Sch/S)_\tau$ or $S_\tau$ of
Section \ref{section-big-small}.
\begin{enumerate}
\item The sheaf $T \mapsto \Gamma(T, \mathcal{O}_T)$ is denoted
$\mathcal{O}_S$, or $\mathbf{G}_a$, or $\mathbf{G}_{a, S}$ if we
want to indicate the base scheme.
\item Similarly, the sheaf
$T \mapsto \Gamma(T, \mathcal{O}^*_T)$ is denoted $\mathcal{O}_S^*$, or
$\mathbf{G}_m$, or $\mathbf{G}_{m, S}$ if we want
to indicate the base scheme.
\item The {\it constant sheaf} $\underline{\mathbf{Z}/n\mathbf{Z}}$ on any
site is the sheafification of the constant presheaf
$U \mapsto \mathbf{Z}/n\mathbf{Z}$.
\end{enumerate}
\end{definition}

\noindent
The first is a sheaf by
Theorem \ref{theorem-quasi-coherent}
for example. The second is a sub presheaf of the first, which is easily seen
to be a sheaf itself. The third is a sheaf by definition.
Note that each of these sheaves is representable.
The first and second by the schemes $\mathbf{G}_{a, S}$ and
$\mathbf{G}_{m, S}$, see
Groupoids, Section \ref{groupoids-section-group-schemes}.
The third by the finite \'etale group scheme $\mathbf{Z}/n\mathbf{Z}_S$
sometimes denoted $(\mathbf{Z}/n\mathbf{Z})_S$
which is just $n$ copies of $S$ endowed
with the obvious group scheme structure over $S$, see
Groupoids, Example \ref{groupoids-example-constant-group}
and the following remark.

\begin{remark}
\label{remark-constant-locally-constant-maps}
Let $G$ be an abstract group.
On any of the sites $(\Sch/S)_\tau$ or $S_\tau$ of
Section \ref{section-big-small}
the sheafification $\underline{G}$
of the constant presheaf associated to $G$ in the
{\it Zariski topology} of the site already gives
$$
\Gamma(U, \underline{G}) =
\{\text{Zariski locally constant maps }U \to G\}
$$
This Zariski sheaf is representable by the group scheme $G_S$ according to
Groupoids, Example \ref{groupoids-example-constant-group}.
By
Lemma \ref{lemma-representable-sheaf-fpqc}
any representable presheaf satisfies the sheaf condition for the
$\tau$-topology as well, and hence we conclude that the Zariski
sheafification $\underline{G}$ above is also the $\tau$-sheafification.
\end{remark}

\begin{definition}
\label{definition-structure-sheaf}
Let $S$ be a scheme. The {\it structure sheaf} of $S$ is the sheaf of rings
$\mathcal{O}_S$
on any of the sites $S_{Zar}$, $S_\etale$, or $(\Sch/S)_\tau$
discussed above.
\end{definition}

\noindent
If there is some possible confusion as to which site we are working on
then we will indicate this by using indices. For example we may use
$\mathcal{O}_{S_\etale}$ to stress the fact that we are working on the
small \'etale site of $S$.

\begin{remark}
\label{remark-special-case-fpqc-cohomology-quasi-coherent}
In the terminology introduced above a special case of
Theorem \ref{theorem-zariski-fpqc-quasi-coherent}
is
$$
H_{fppf}^p(X, \mathbf{G}_a) =
H_\etale^p(X, \mathbf{G}_a) =
H_{Zar}^p(X, \mathbf{G}_a) =
H^p(X, \mathcal{O}_X)
$$
for all $p \geq 0$. Moreover, we could use the notation
$H^p_{fppf}(X, \mathcal{O}_X)$ to indicate the cohomology of the
structure sheaf on the big fppf site of $X$.
\end{remark}





```

### 이전 번역

```tex
\section{층} \label{etale-cohomology-section-examples-sheaves}의 예

\noindent $S$ 및 $\tau$는 절 \ref{etale-cohomology-section-big-small}와 같습니다. 우리는 이미 표현 가능한 모든 전층이 $(\Sch/S)_\tau$ 또는 $S_\tau$의 층라는 것을 확인했다. 보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc} 및 비고 \ref{etale-cohomology-remark-fpqc-finest}를 참조하라. 다음은 몇 가지 특별한 경우이다.

\begin{definition}
\label{etale-cohomology-definition-additive-sheaf}
사이트 $(\Sch/S)_\tau$ 또는 $S_\tau$ 중 하나에서
절 \ref{etale-cohomology-section-big-small}.
\begin{enumerate}
\item 층 $T \mapsto \Gamma(T, \mathcal{O}_T)$는 다음과 같이 표시된다.
$\mathcal{O}_S$ 또는 $\mathbf{G}_a$ 또는 $\mathbf{G}_{a, S}$
베이스 스킴을 표시하고 싶다.
\item 마찬가지로 층
$T \mapsto \Gamma(T, \mathcal{O}^*_T)$은 $\mathcal{O}_S^*$로 표시된다.
원하는 경우 $\mathbf{G}_m$ 또는 $\mathbf{G}_{m, S}$
베이스 스킴을 나타냅니다.
\item {\it 상수층} $\underline{\mathbf{Z}/n\mathbf{Z}}$
사이트는 상수 전층의 층화이다.
$U \mapsto \mathbf{Z}/n\mathbf{Z}$.
\end{enumerate}
\end{definition}

\noindent
첫 번째는 층이다.
정리 \ref{etale-cohomology-theorem-quasi-coherent}
예의 경우. 두 번째는 쉽게 볼 수 있는 첫 번째의 하위 전층이다.
층 그 자체가 되는 것이다. 세 번째는 정의에 의한 층이다.
층 각각을 표현할 수 있다는 점에 유의하세요.
스킴 $\mathbf{G}_{a, S}$에 의한 첫 번째와 두 번째
$\mathbf{G}_{m, S}$, 참조
그룹형, 절 \ref{groupoids-section-group-schemes}.
유한 에탈 그룹에 의한 세 번째 스킴 $\mathbf{Z}/n\mathbf{Z}_S$
때때로 $(\mathbf{Z}/n\mathbf{Z})_S$로 표시됨
그것은 단지$n$사본$S$부여된
$S$ 위에 명백한 그룹 스킴 구조가 있는 경우
그룹체, 예 \ref{groupoids-example-constant-group}
그리고 다음은 비고이다.

\begin{remark} \label{etale-cohomology-remark-constant-locally-constant-maps} $G$를 추상 그룹으로 둡니다. 사이트 $(\Sch/S)_\tau$ 또는 $S_\tau$ 중 절 \ref{etale-cohomology-section-big-small}에 연결된 상수 전층의 층화 $\underline{G}$ $G$ 에서 {\it Zariski 위상} 의 사이트는 이미 $$
\Gamma(U, \underline{G}) =
\{\text{자리스키 국소 상수 맵}U \to G\}
$$를 제공한다. 이 Zariski 층은 그룹으로 대표할 수 있다. 스킴 $G_S$ Groupoids에 따르면 예 \ref{groupoids-example-constant-group}. 보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc}에 의해 표현 가능한 모든 전층은 $\tau$-위상에 대한 층 조건도 만족하므로 자리스키 위의 층화 $\underline{G}$도 $\tau$-층화이다. \end{remark}

\begin{definition}
\label{etale-cohomology-definition-structure-sheaf}
허락하다$S$가 되다스킴. 그만큼{\it 구조층}~의$S$은층~의환
$\mathcal{O}_S$
사이트 $S_{Zar}$, $S_\etale$ 또는 $(\Sch/S)_\tau$ 중 하나
위에서 논의했다.
\end{definition}

\noindent 우리가 작업 중인 사이트에 대해 혼동이 있을 수 있는 경우 인덱스를 사용하여 이를 표시한다. 예의 경우 $\mathcal{O}_{S_\etale}$를 사용하여 $S$의 작은 에탈 사이트에 대해 작업하고 있다는 사실을 강조할 수 있다.

\begin{remark}
\label{etale-cohomology-remark-special-case-fpqc-cohomology-quasi-coherent}
위에 소개된 용어에서 특별한 경우는 다음과 같습니다.
정리 \ref{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}
~이다
$$
H_{fppf}^p(X, \mathbf{G}_a) =
H_\etale^p(X, \mathbf{G}_a) =
H_{Zar}^p(X, \mathbf{G}_a) =
H^p(X, \mathcal{O}_X)
$$
모든 $p \geq 0$에 대해. 게다가, 우리는 표기법을 사용할 수 있습니다
$H^p_{fppf}(X, \mathcal{O}_X)$는 코호몰로지를 나타냅니다.
구조층 $X$의 큰 fppf 사이트에 있다.
\end{remark}





```

### 수정 번역

```tex
\section{층의 예}
\label{etale-cohomology-section-examples-sheaves}

\noindent
$S$와 $\tau$를 절 \ref{etale-cohomology-section-big-small}에서와 같이 잡자.
표현 가능한 모든 전층이 $(\Sch/S)_\tau$ 또는 $S_\tau$ 위의 층이라는 것은 이미 보았다.
보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc}와 비고 \ref{etale-cohomology-remark-fpqc-finest}를 보라.
다음은 몇 가지 특별한 경우이다.

\begin{definition}
\label{etale-cohomology-definition-additive-sheaf}
절 \ref{etale-cohomology-section-big-small}의 사이트 $(\Sch/S)_\tau$ 또는 $S_\tau$ 중 어느 것에서든 다음과 같이 정의한다.
\begin{enumerate}
\item 층 $T \mapsto \Gamma(T, \mathcal{O}_T)$를 $\mathcal{O}_S$ 또는 $\mathbf{G}_a$로 나타내며,
기저 스킴을 명시하려면 $\mathbf{G}_{a, S}$로 나타낸다.
\item 마찬가지로 층 $T \mapsto \Gamma(T, \mathcal{O}^*_T)$를 $\mathcal{O}_S^*$ 또는
$\mathbf{G}_m$으로 나타내며, 기저 스킴을 명시하려면 $\mathbf{G}_{m, S}$로 나타낸다.
\item 임의의 사이트 위의 {\it 상수층} $\underline{\mathbf{Z}/n\mathbf{Z}}$는
상수 전층 $U \mapsto \mathbf{Z}/n\mathbf{Z}$의 층화이다.
\end{enumerate}
\end{definition}

\noindent
첫 번째 것이 층이라는 사실은, 예를 들어 정리 \ref{etale-cohomology-theorem-quasi-coherent}로부터 따른다.
두 번째 것은 첫 번째의 부분전층이며, 그 자체가 층임을 쉽게 알 수 있다.
세 번째 것은 정의에 의해 층이다.
이 층들은 각각 표현 가능하다. 첫 번째와 두 번째는 각각 스킴 $\mathbf{G}_{a, S}$와
$\mathbf{G}_{m, S}$로 표현된다. 준군 스킴 장의 절 \ref{groupoids-section-group-schemes}를 보라.
세 번째는 유한 에탈 군 스킴 $\mathbf{Z}/n\mathbf{Z}_S$로 표현된다.
이는 때로 $(\mathbf{Z}/n\mathbf{Z})_S$로도 나타내며,
$S$의 $n$개 복사본에 $S$ 위의 자연스러운 군 스킴 구조를 준 것이다.
준군 스킴 장의 예 \ref{groupoids-example-constant-group}와 다음 비고를 보라.

\begin{remark}
\label{etale-cohomology-remark-constant-locally-constant-maps}
$G$를 추상군이라 하자.
절 \ref{etale-cohomology-section-big-small}의 사이트 $(\Sch/S)_\tau$ 또는 $S_\tau$ 중 어느 것에서든,
$G$에 대응하는 상수 전층을 그 사이트의 {\it 자리스키 위상}에 대해 층화한 것 $\underline{G}$는 이미
$$
\Gamma(U, \underline{G}) =
\{\text{자리스키 국소 상수 맵}U \to G\}
$$
를 만족한다. 이 자리스키 층은 준군 스킴 장의 예 \ref{groupoids-example-constant-group}에 의해
군 스킴 $G_S$로 표현 가능하다.
보조정리 \ref{etale-cohomology-lemma-representable-sheaf-fpqc}에 의해 표현 가능한 모든 전층은
$\tau$-위상에 대해서도 층 조건을 만족한다.
따라서 위의 자리스키 층화 $\underline{G}$는 $\tau$-층화이기도 하다.
\end{remark}

\begin{definition}
\label{etale-cohomology-definition-structure-sheaf}
$S$를 스킴이라 하자. $S$의 {\it 구조층}은 위에서 논의한 사이트
$S_{Zar}$, $S_\etale$ 또는 $(\Sch/S)_\tau$ 위의 환의 층 $\mathcal{O}_S$이다.
\end{definition}

\noindent
어느 사이트에서 작업하는지 혼동할 여지가 있으면 첨자로 이를 명시한다.
예를 들어 $S$의 작은 에탈 사이트에서 작업한다는 것을 강조하려면 $\mathcal{O}_{S_\etale}$를 쓸 수 있다.

\begin{remark}
\label{etale-cohomology-remark-special-case-fpqc-cohomology-quasi-coherent}
위에서 도입한 용어를 쓰면 정리 \ref{etale-cohomology-theorem-zariski-fpqc-quasi-coherent}의 특별한 경우로,
모든 $p \geq 0$에 대해
$$
H_{fppf}^p(X, \mathbf{G}_a) =
H_\etale^p(X, \mathbf{G}_a) =
H_{Zar}^p(X, \mathbf{G}_a) =
H^p(X, \mathcal{O}_X)
$$
를 얻는다. 또한 $X$의 큰 fppf 사이트 위의 구조층의 코호몰로지를
$H^p_{fppf}(X, \mathcal{O}_X)$로 나타낼 수도 있다.
\end{remark}


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-270

원문 표현: `sheaves represented by schemes`

선택한 번역: `스킴으로 표현되는 층`

일반적으로 무언가를 표현한다는 뜻이 아니라 해당 스킴의 함자로 표현된다는 뜻이다. 층이라는 사실과 표현 가능성이라는 별개 주장을 모두 보존한다.

#### KO-ETALE-CHOICE-271

원문 표현: `notation with base scheme`

선택한 번역: `기저 스킴을 명시하는 표기`

a,S 및 m,S 첨자가 기저를 나타낸다는 조건을 각각 마지막 표기에 붙인다. 모든 표기가 기저를 명시한다는 뜻으로 바꾸지 않는다.

#### KO-ETALE-CHOICE-272

원문 표현: `constant sheaf versus constant presheaf`

선택한 번역: `상수층과 상수 전층의 층화`

임의의 사이트라는 범위를 되살린다. 상수 전층이 이미 층이라고 하거나, 층화를 성층화로 바꾸지 않는다.

#### KO-ETALE-CHOICE-273

원문 표현: `three sheaf arguments`

선택한 번역: `세 층에 대한 서로 다른 근거`

첫 번째는 준연접층 정리, 두 번째는 부분전층으로서의 직접 확인, 세 번째는 정의라는 세 가지 이유를 빠짐없이 대응시킨다.

#### KO-ETALE-CHOICE-274

원문 표현: `Groupoids reference title`

선택한 번역: `준군 스킴 장`

참조 대상의 실제 한국어 장 제목과 일치시킨다. KMS의 준군은 어휘상 참고일 뿐 이 장의 뜻 전체를 보증하지 않는다. 그룹형·그룹체·영어 장 이름을 무작위로 섞지 않는다.

#### KO-ETALE-CHOICE-275

원문 표현: `finite etale constant group scheme`

선택한 번역: `유한 에탈 상수군 스킴`

n개 복사본에 주어지는 군 구조라는 내용을 보존한다. 원문의 Z/nZ_S 표기와 괄호 표기를 모두 그대로 두며 본문에 새 조건을 넣지 않는다.

#### KO-ETALE-CHOICE-276

원문 표현: `Zariski sheafification already suffices`

선택한 번역: `자리스키 층화가 이미 tau-층화이다`

자리스키 층화의 국소 상수 함수 설명, 군 스킴에 의한 표현 가능성, tau-층 조건이라는 세 단계의 논리를 복원한다. 두 위상 자체가 같다고 주장하지 않는다.

#### KO-ETALE-CHOICE-277

원문 표현: `structure sheaf / sheaf of rings`

선택한 번역: `구조층 / 환의 층`

허락하다·그만큼이라는 어순 파편을 제거한다. 층이 놓이는 세 사이트 선택과 환 값 구조라는 뜻을 보존한다. 외부 한국어 학술 전거의 완비는 아직 주장하지 않는다.

#### KO-ETALE-CHOICE-278

원문 표현: `site indices and additive cohomology`

선택한 번역: `사이트 첨자와 가법군의 코호몰로지`

첨자는 사이트를 구별하기 위한 것이고, 끝의 fppf 표기는 큰 사이트의 구조층 코호몰로지이다. 공식 등식의 각 위상과 차수 범위를 그대로 유지한다.


