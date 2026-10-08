[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-037

`section-etale-topology`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L112)

유한 사상의 조건과 열린 상에 대한 빠진 결론을 되살린다. 피복의 공동 전사성, 제한 사상의 함자성, 모든 피복의 동등자 공리를 문장으로 정확히 연결한다.

### 공식 원문

```tex
\section{The \'etale topology}
\label{section-etale-topology}

\noindent
It is very hard to simply ``add'' extra open sets to refine the Zariski
topology. One efficient way to define a topology is to consider not only open
sets, but also some schemes that lie over them. To define the \'etale topology,
one considers all morphisms $\varphi : U \to X$ which are \'etale. If
$X$ is a smooth projective variety over $\mathbf{C}$, then this means
\begin{enumerate}
\item $U$ is a disjoint union of smooth varieties, and
\item $\varphi$ is (analytically) locally an isomorphism.
\end{enumerate}
The word ``analytically'' refers to the usual (transcendental) topology over
$\mathbf{C}$. So the second condition means that the derivative of $\varphi$
has full rank everywhere (and in particular all the components of $U$
have the same dimension as $X$).

\medskip\noindent
A double cover -- loosely defined as a finite degree $2$ map between varieties
-- for example
$$
\Spec(\mathbf{C}[t])
\longrightarrow
\Spec(\mathbf{C}[t]),
\quad t \longmapsto t^2
$$
will not be an \'etale morphism if it has a fibre consisting of a single point.
In the example this happens when $t = 0$. For a finite map between varieties
over $\mathbf{C}$ to be \'etale all the fibers should have the same number of
points. Removing the point $t = 0$ from the source of the map in the example
will make the morphism \'etale. But we can remove other points from the source
of the morphism also, and the morphism will still be \'etale.  To consider the
\'etale topology, we have to look at all such morphisms. Unlike the Zariski
topology, these need not be merely open subsets of $X$, even though their
images always are.

\begin{definition}
\label{definition-etale-covering-initial}
A family of morphisms $\{ \varphi_i : U_i \to X\}_{i \in I}$ is
called an {\it \'etale covering} if each $\varphi_i$ is an \'etale morphism
and their images cover $X$, i.e.,
$X = \bigcup_{i \in I} \varphi_i(U_i)$.
\end{definition}

\noindent
This ``defines'' the \'etale topology. In other words, we can now say what the
sheaves are. An {\it \'etale sheaf} $\mathcal{F}$ of sets
(resp.\ abelian groups, vector spaces, etc) on $X$ is the data:
\begin{enumerate}
\item for each \'etale morphism $\varphi : U \to X$ a set
(resp.\ abelian group, vector space, etc) $\mathcal{F}(U)$,
\item for each pair $U, \ U'$ of \'etale schemes over $X$,
and each morphism $U \to U'$ over $X$ (which is
automatically \'etale) a restriction map
$\rho^{U'}_U : \mathcal{F}(U') \to \mathcal{F}(U)$
\end{enumerate}
These data have to satisfy the condition that $\rho^U_U = \text{id}$
in case of the identity morphism $U \to U$
and that $\rho^{U'}_U \circ \rho^{U''}_{U'} = \rho^{U''}_U$
when we have morphisms $U \to U' \to U''$ of schemes \'etale over $X$
as well as the following {\it sheaf axiom}:
\begin{itemize}
\item[(*)] for every \'etale covering $\{ \varphi_i : U_i \to U\}_{i \in
I}$, the diagram
$$
\xymatrix{
\mathcal{F} (U) \ar[r] &
\Pi_{i \in I} \mathcal{F} (U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\Pi_{i, j \in I} \mathcal{F} (U_i \times_U U_j)
}
$$
is an equalizer diagram in the category of sets
(resp.\ abelian groups, vector spaces, etc).
\end{itemize}

\begin{remark}
\label{remark-i-is-j}
In the last statement, it is essential not to forget the case where $i = j$
which is in general a highly nontrivial condition (unlike in the Zariski
topology). In fact, frequently important coverings have only one element.
\end{remark}

\noindent
Since the identity is an \'etale morphism, we can compute the global sections
of an \'etale sheaf, and cohomology will simply be the corresponding
right-derived functors. In other words, once more theory has been developed and
statements have been made precise, there will be no obstacle to defining
cohomology.





```

### 이전 번역

```tex
\section{에탈 위상} \label{etale-cohomology-section-etale-topology}

\noindent 자리스키 위상을 세분하기 위해 열린집합을 단순히 더 ``추가''하는 일은 매우 어렵다. 위상을 정의하는 효율적인 방법 하나는 열린집합뿐 아니라 그 위에 놓인 몇몇 스킴도 함께 고려하는 것이다. 에탈 위상을 정의할 때에는 에탈 사상 $\varphi : U \to X$를 모두 고려한다. $X$가 $\mathbf{C}$ 위의 매끄러운 사영다양체이면, 이는 다음을 뜻한다. \begin{enumerate} \item $U$는 매끄러운 다양체들의 서로소 합이다. \item $\varphi$는 (해석적으로) 국소 동형사상이다. \end{enumerate} 여기서 ``해석적으로''란 $\mathbf{C}$ 위의 통상적인 (초월적) 위상에 관한 말이다. 따라서 두 번째 조건은 $\varphi$의 미분이 모든 점에서 최대 계수를 갖는다는 뜻이다(특히 $U$의 모든 연결성분은 $X$와 같은 차원을 갖는다).

\medskip\noindent 이중 표지 -- 다양체 사이의 유한 차수 $2$ 맵으로 느슨하게 정의됨 -- 예에 대해 $$
\Spec(\mathbf{C}[t])
\longrightarrow
\Spec(\mathbf{C}[t]),
\quad t \longmapsto t^2
$$는 에탈 사상이 아닌 경우 올 단일 점으로 구성된다. 예에서 $t = 0$일 때 이런 일이 발생한다. 다양체와 $\mathbf{C}$ 사이의 유한 맵이 에탈이 되려면 모든 올의 포인트 수가 동일해야 한다. 예의 지도 소스에서 $t = 0$ 지점을 제거하면 사상 에탈이 된다. 하지만 사상의 소스에서 다른 점도 제거할 수 있으며 사상은 여전히 에탈이다. 에탈 위상을 고려하려면 그러한 사상을 모두 살펴봐야 한다. 자리스키 위상와는 달리, 이것들은 항상 $X$의 열린 부분집합일 필요는 없다.

\begin{definition} \label{etale-cohomology-definition-etale-covering-initial} 사상 $\{ \varphi_i : U_i \to X\}_{i \in I}$의 계열은 {\it 에탈 피복}라고 한다. $\varphi_i$는 에탈 사상이고 그 이미지는 $X$, 즉 $X = \bigcup_{i \in I} \varphi_i(U_i)$를 포함한다. \end{definition}

\noindent 이는 에탈 위상을 ``정의''한다. 즉, 이제 층이 무엇인지 말할 수 있다. {\it 에탈 층} $\mathcal{F}$ 의 집합 (각각.\ 아벨 군, 벡터공간, 등) 위의 $X$는 데이터이다: \begin{enumerate} \item 각 에탈 사상 $\varphi : U \to X$ 집합 (각각.\ 아벨 군, 벡터공간 등) $\mathcal{F}(U)$, \item 에탈의 각 쌍 $U, \ U'$에 대해 스킴 위의 $X$, 사상 $U \to U'$ 위의 $X$ (자동으로 에탈) 제한 사상 $\rho^{U'}_U : \mathcal{F}(U') \to \mathcal{F}(U)$ \end{enumerate} 이러한 데이터는 조건, 즉 $\rho^U_U = \text{id}$를 만족해야 한다. 사상 $U \to U$ 그리고 $\rho^{U'}_U \circ \rho^{U''}_{U'} = \rho^{U''}_U$ 사상 $U \to U' \to U''$ 의 스킴의 에탈이 $X$ 위에 있을 때 다음과 같습니다. {\it 층 공리}: \begin{itemize} \item[(*)] 매 에탈 피복 $\{ \varphi_i : U_i \to U\}_{i \in I}$, 다이어그램 $$
\xymatrix{
\mathcal{F} (U) \ar[r] &
\Pi_{i \in I} \mathcal{F} (U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\Pi_{i, j \in I} \mathcal{F} (U_i \times_U U_j)
}
$$은 집합의 범주에 있는 등화자 도식입니다(관련:\ 아벨 군, 벡터공간 등). \end{itemize}

\begin{remark} \label{etale-cohomology-remark-i-is-j} 마지막 진술에서 $i = j$가 일반적으로 매우 사소하지 않은 조건인 경우를 잊지 않는 것이 중요합니다(Zariski 위상과 달리). 실제로 중요한 피복에는 요소가 하나만 있는 경우가 많습니다. \end{remark}

\noindent 항등식은 에탈 사상이므로 에탈 층의 대역 절단을 계산할 수 있으며, 코호몰로지는 단순히 해당 오른쪽-유도 함자가 된다. 즉, 일단 이론이 더 발전되고 진술이 정확해지면 코호몰로지를 정의하는 데 아무런 장애가 없을 것이다.





```

### 수정 번역

```tex
\section{에탈 위상}
\label{etale-cohomology-section-etale-topology}

\noindent
자리스키 위상을 더 섬세하게 만들기 위해 열린집합을 단순히 더 ``추가''하는 것은 매우 어렵다.
위상을 정의하는 한 가지 효과적인 방법은 열린집합뿐 아니라 그 위에 놓인 스킴들도 고려하는 것이다.
에탈 위상을 정의할 때에는 에탈인 모든 사상 $\varphi : U \to X$를 고려한다.
$X$가 $\mathbf{C}$ 위의 매끄러운 사영다양체이면, 이는 다음을 뜻한다.
\begin{enumerate}
\item $U$는 매끄러운 다양체들의 서로소 합이다.
\item $\varphi$는 해석적으로 국소 동형사상이다.
\end{enumerate}
여기서 ``해석적으로''는 $\mathbf{C}$ 위의 통상적인 초월적 위상을 가리킨다.
따라서 두 번째 조건은 $\varphi$의 미분이 모든 점에서 최대 계수를 갖는다는 뜻이다.
특히 $U$의 모든 성분은 $X$와 같은 차원을 갖는다.

\medskip\noindent
이중 피복을 대략 다양체 사이의 차수가 $2$인 유한 사상으로 생각하자. 예를 들어
$$
\Spec(\mathbf{C}[t])
\longrightarrow
\Spec(\mathbf{C}[t]),
\quad t \longmapsto t^2
$$
를 들 수 있다. 이러한 사상에 단 하나의 점으로 이루어진 올이 있으면 에탈 사상이 아니다.
위의 예에서는 $t = 0$일 때 그런 일이 일어난다.
$\mathbf{C}$ 위의 다양체 사이의 유한 사상이 에탈이려면 모든 올의 점의 개수가 같아야 한다.
위의 예에서 사상의 정의역으로부터 점 $t = 0$을 제거하면 에탈 사상이 된다.
정의역에서 다른 점들을 더 제거해도 사상은 여전히 에탈이다.
에탈 위상을 다루기 위해서는 그러한 사상들을 모두 고려해야 한다.
자리스키 위상의 경우와 달리, 이 사상들의 정의역은 단순히 $X$의 열린 부분집합일 필요가 없다.
다만 그 상은 언제나 열린 부분집합이다.

\begin{definition}
\label{etale-cohomology-definition-etale-covering-initial}
사상들의 모임 $\{ \varphi_i : U_i \to X\}_{i \in I}$에서
각 $\varphi_i$가 에탈 사상이고 그 상들이 $X$를 덮을 때,
즉 $X = \bigcup_{i \in I} \varphi_i(U_i)$일 때,
이 모임을 {\it 에탈 피복}이라 한다.
\end{definition}

\noindent
이것으로 에탈 위상이 ``정의''된다. 다시 말해 이제 층이 무엇인지 말할 수 있다.
$X$ 위의 집합들로 이루어진 {\it 에탈 층} $\mathcal{F}$
(각각 아벨 군들, 벡터공간들 등으로 이루어진 에탈 층)은 다음 자료로 주어진다.
\begin{enumerate}
\item 각 에탈 사상 $\varphi : U \to X$에 대해 집합
(각각 아벨 군, 벡터공간 등) $\mathcal{F}(U)$.
\item $X$ 위에서 에탈인 스킴들의 각 쌍 $U, \ U'$와
$X$ 위의 각 사상 $U \to U'$ (이 사상은 자동으로 에탈이다)에 대해 제한 사상
$\rho^{U'}_U : \mathcal{F}(U') \to \mathcal{F}(U)$.
\end{enumerate}
이 자료는 항등사상 $U \to U$의 경우 $\rho^U_U = \text{id}$를 만족해야 하며,
$X$ 위에서 에탈인 스킴들의 사상 $U \to U' \to U''$에 대해
$\rho^{U'}_U \circ \rho^{U''}_{U'} = \rho^{U''}_U$를 만족해야 한다.
또한 다음 {\it 층 공리}를 만족해야 한다.
\begin{itemize}
\item[(*)] 모든 에탈 피복 $\{ \varphi_i : U_i \to U\}_{i \in I}$에 대해 그림
$$
\xymatrix{
\mathcal{F} (U) \ar[r] &
\Pi_{i \in I} \mathcal{F} (U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\Pi_{i, j \in I} \mathcal{F} (U_i \times_U U_j)
}
$$
은 집합의 범주에서, 각각 아벨 군이나 벡터공간 등의 범주에서, 동등자 그림이다.
\end{itemize}

\begin{remark}
\label{etale-cohomology-remark-i-is-j}
마지막 조건에서 $i = j$인 경우를 빠뜨리지 않는 것이 중요하다.
자리스키 위상에서와는 달리, 이 경우의 조건은 일반적으로 결코 자명하지 않다.
실제로 중요한 피복이 원소 하나만으로 이루어지는 경우가 흔하다.
\end{remark}

\noindent
항등사상은 에탈이므로 에탈 층의 대역 절단을 구할 수 있으며,
코호몰로지는 이에 대응하는 오른쪽 유도 함자로 정의될 것이다.
다시 말해 이론을 좀 더 전개하고 진술들을 정확하게 만든 뒤에는
코호몰로지를 정의하는 데 장애가 없을 것이다.


```

### 원문의 표기와 구별할 사항

- 예시의 t에서 t^2로 가는 표기와 이중 피복에 대한 비엄밀한 소개는 공식 원문 그대로이다. 번역에서 다른 정리나 새 가정으로 교체하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-143

원문 표현: `full rank everywhere`

선택한 번역: `모든 점에서 최대 계수`

KMS rank(계수, 차수) 가운데 선형사상에 맞는 계수를 택하고 어디에서나라는 범위를 유지한다. 모든 성분의 차원 조건도 함께 보존한다.

#### KO-ETALE-CHOICE-144

원문 표현: `double cover / finite degree two map`

선택한 번역: `이중 피복 / 차수가 2인 유한 사상`

finite가 차수 2를 뜻하는 것만으로 흡수되지 않게 유한 사상 조건을 별도로 유지한다. cover를 표지로 옮기지 않는다.

#### KO-ETALE-CHOICE-145

원문 표현: `varieties over C / source / image`

선택한 번역: `C 위의 다양체 / 정의역 / 상`

C와 다양체 사이의 사상으로 바뀐 문장을 바로잡고, 정의역이 열린 부분집합일 필요는 없지만 상은 열린 부분집합이라는 빠진 대조를 복원한다.

#### KO-ETALE-CHOICE-146

원문 표현: `each / images cover X`

선택한 번역: `각 사상 / 상들이 X를 덮는다`

하나의 상이 X를 포함한다는 서술이 아니다. 각 사상의 에탈성과 상들의 합집합이 X라는 두 조건을 모두 유지한다.

#### KO-ETALE-CHOICE-147

원문 표현: `sheaf of sets and restriction maps`

선택한 번역: `집합의 층과 제한 사상`

층들의 집합이 아니라 집합 값을 갖는 층이다. 아벨 군·벡터공간의 경우도 병행하고, 모든 X-사상에 대한 제한의 방향을 보존한다.

#### KO-ETALE-CHOICE-148

원문 표현: `equalizer diagram / i=j`

선택한 번역: `동등자 그림 / 대각 지표도 포함`

그림의 두 평행 사상에 대한 동등자 조건이다. i=j가 자명하다는 식으로 약화하지 않는다. 동등자 어형은 기존 범주론 표기와 정의에 따른 잠정 선택이다.

#### KO-ETALE-CHOICE-149

원문 표현: `identity / global sections / right-derived`

선택한 번역: `항등사상 / 대역 절단 / 오른쪽 유도`

identity는 등식이나 신분증이 아니다. KMS의 global section(대역적인 절단)을 참고하고, 그 함자의 오른쪽 유도로 코호몰로지를 정의한다는 논리를 보존한다.


