[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-044

`section-G-sets`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L635)

군 작용·반변성·준역함자·궤도 분해·고정점 계산을 전체 논증으로 복원한다. 번역, 제품, 역수 등 다른 뜻으로 바뀐 수학 용어를 고친다.

### 공식 원문

```tex
\section{The example of G-sets}
\label{section-G-sets}

\noindent
Let $G$ be a group and define a site $\mathcal{T}_G$ as follows: the underlying
category is the category of $G$-sets, i.e., its objects are sets endowed
with a left $G$-action and the morphisms are equivariant maps; and the
coverings of $\mathcal{T}_G$ are the families
$\{\varphi_i : U_i \to U\}_{i\in I}$ satisfying
$U = \bigcup_{i\in I} \varphi_i(U_i)$.

\medskip\noindent
There is a special object in the site $\mathcal{T}_G$, namely the $G$-set $G$
endowed with its natural action by left translations. We denote it ${}_G G$.
Observe that there is a natural group isomorphism
$$
\begin{matrix}
\rho : & G^{opp} & \longrightarrow & \text{Aut}_{G\textit{-Sets}}({}_G G) \\
& g & \longmapsto & (h \mapsto hg).
\end{matrix}
$$
In particular, for any presheaf $\mathcal{F}$, the set $\mathcal{F}({}_G G)$
inherits a $G$-action via $\rho$. (Note that by contravariance of
$\mathcal{F}$, the set $\mathcal{F}({}_G G)$ is again a left $G$-set.) In fact,
the functor
$$
\begin{matrix}
\Sh(\mathcal{T}_G) & \longrightarrow & G\textit{-Sets} \\
\mathcal{F} & \longmapsto & \mathcal{F}({}_G G)
\end{matrix}
$$
is an equivalence of categories. Its quasi-inverse is the functor $X \mapsto
h_X$. Without giving the complete proof (which can be found in
Sites, Section \ref{sites-section-example-sheaf-G-sets})
let us try to explain why this is true.
\begin{enumerate}
\item
If $S$ is a $G$-set, we can decompose it into orbits $S = \coprod_{i\in I}
O_i$. The sheaf axiom for the covering $\{O_i \to S\}_{i\in I}$ says that
$$
\xymatrix{
\mathcal{F}(S) \ar[r] &
\prod_{i\in I} \mathcal{F}(O_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j)
}
$$
is an equalizer. Observing that fibered products in $G\textit{-Sets}$ are
induced from fibered products in $\textit{Sets}$, and using the fact that
$\mathcal{F}(\emptyset)$ is a $G$-singleton, we get that
$$
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j) = \prod_{i \in I}
\mathcal{F}(O_i)
$$
and the two maps above are in fact the same. Therefore the sheaf axiom merely
says that $\mathcal{F}(S) = \prod_{i\in I} \mathcal{F}(O_i)$.
\item
If $S$ is the $G$-set $S= G/H$ and $\mathcal{F}$ is a sheaf on $\mathcal{T}_G$,
then we claim that
$$
\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H
$$
and in particular $\mathcal{F}(\{*\}) = \mathcal{F}({}_G G)^G$. To see this,
let's use the sheaf axiom for the covering $\{ {}_G G \to G/H \}$ of $S$. We
have
\begin{eqnarray*}
{}_G G \times_{G/H} {}_G G & \cong & G \times H \\
(g_1, g_2) & \longmapsto & (g_1, g_1^{-1} g_2)
\end{eqnarray*}
is a disjoint union of copies of ${}_G G$ (as a $G$-set). Hence the sheaf axiom
reads
$$
\xymatrix{
\mathcal{F} (G/H) \ar[r] &
\mathcal{F}({}_G G) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{h\in H} \mathcal{F}({}_G G)
}
$$
where the two maps on the right are $s \mapsto (s)_{h \in H}$ and $s \mapsto
(hs)_{h \in H}$. Therefore $\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H$ as
claimed.
\end{enumerate}
This doesn't quite prove the claimed equivalence of categories, but it shows at
least that a sheaf $\mathcal{F}$ is entirely determined by its sections over
${}_G G$. Details (and set theoretical remarks) can be found in
Sites, Section \ref{sites-section-example-sheaf-G-sets}.





```

### 이전 번역

```tex
\section{G-집합} \label{etale-cohomology-section-G-sets}의 예

\noindent
$G$을 그룹으로 두고 사이트 $\mathcal{T}_G$를 다음과 같이 정의한다.
범주는 $G$-집합의 범주이다. 즉, 해당 개체에는 집합이 부여된다.
왼쪽 $G$ 동작과 사상은 등변 맵이다. 그리고
$\mathcal{T}_G$ 중 피복은 가족이다.
$\{\varphi_i : U_i \to U\}_{i\in I}$ 만족스럽다
$U = \bigcup_{i\in I} \varphi_i(U_i)$.

\medskip\noindent
사이트 $\mathcal{T}_G$에는 특수 객체가 있다. 즉, $G$-집합 $G$이다.
왼쪽 번역에 따라 자연스러운 동작이 부여된다. ${}_G G$로 표시한다.
자연 그룹 동형사상이 있음을 관찰하라.
$$
\begin{matrix}
\rho : & G^{opp} & \longrightarrow & \text{Aut}_{G\textit{-Sets}}({}_G G) \\
& g & \longmapsto & (h \mapsto hg).
\end{matrix}
$$
특히, 전층 $\mathcal{F}$에 대해 집합 $\mathcal{F}({}_G G)$
상속받는다$G$-액션을 통해$\rho$. (반공변성(반공변성)에 의해
$\mathcal{F}$, 집합 $\mathcal{F}({}_G G)$는 다시 왼쪽 $G$-집합이다.) 실제로,
함자
$$
\begin{matrix}
\Sh(\mathcal{T}_G) & \longrightarrow & G\textit{-Sets} \\
\mathcal{F} & \longmapsto & \mathcal{F}({}_G G)
\end{matrix}
$$
범주의 동치이다. 준역수는 함자 $X \mapsto
h_X$. 완전한 증명을 제공하지 않고(다음에서 찾을 수 있음)
사이트, 절 \ref{sites-section-example-sheaf-G-sets})
이것이 왜 사실인지 설명해 보자.
\begin{enumerate}
\item
$S$가 $G$-집합인 경우 궤도로 분해할 수 있다. $S = \coprod_{i\in I}
O_i$. 층 axiom 에 대하여 피복 $\{O_i \to S\}_{i\in I}$가 다음과 같이 말한다.
$$
\xymatrix{
\mathcal{F}(S) \ar[r] &
\prod_{i\in I} \mathcal{F}(O_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j)
}
$$
이퀄라이저이다. $G\textit{-Sets}$에 있는 섬유제품이
$\textit{Sets}$의 섬유제품에서 유도되었으며,
$\mathcal{F}(\emptyset)$는 $G$-싱글턴이다.
$$
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j) = \prod_{i \in I}
\mathcal{F}(O_i)
$$
위의 두 지도는 실제로 동일한다. 그러므로 층 공리는 단지
$\mathcal{F}(S) = \prod_{i\in I} \mathcal{F}(O_i)$라고 한다.
\item
$S$가 $G$-집합 $S= G/H$이고 $\mathcal{F}$가 $\mathcal{T}_G$에서 층인 경우,
그러면 우리는 주장
$$
\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H
$$
특히 $\mathcal{F}(\{*\}) = \mathcal{F}({}_G G)^G$. 이것을 보려면,
를 사용하자층에 대한 공리피복 $\{ {}_G G \to G/H \}$~의$S$. 우리
가지다
\begin{eqnarray*}
{}_G G \times_{G/H} {}_G G & \cong & G \times H \\
(g_1, g_2) & \longmapsto & (g_1, g_1^{-1} g_2)
\end{eqnarray*}
는 ${}_G G$ 복사본의 분리된 결합입니다($G$-집합). 따라서 층 공리는
읽다
$$
\xymatrix{
\mathcal{F} (G/H) \ar[r] &
\mathcal{F}({}_G G) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{h\in H} \mathcal{F}({}_G G)
}
$$
여기서 오른쪽의 두 지도는 $s \mapsto (s)_{h \in H}$ 및 $s \mapsto
(hs)_{h \in H}$. 따라서 $\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H$
주장했다.
\end{enumerate}
이것은 주장된 범주의 동치를 완전히 증명하지는 않지만 다음과 같이 표시된다.
적어도 층 $\mathcal{F}$는 절에 의해 완전히 결정된다.
${}_G G$. 세부 사항(및 집합 이론적 설명)은 다음에서 찾을 수 있다.
사이트, 절 \ref{sites-section-example-sheaf-G-sets}.





```

### 수정 번역

```tex
\section{G-집합의 예}
\label{etale-cohomology-section-G-sets}

\noindent
$G$를 군이라 하고, 사이트 $\mathcal{T}_G$를 다음과 같이 정의하자.
기저 범주는 $G$-집합의 범주이다. 즉, 대상은 왼쪽 $G$-작용이 주어진 집합들이며
사상은 그 작용과 양립하는 사상들이다.
$\mathcal{T}_G$의 피복은 $U = \bigcup_{i\in I} \varphi_i(U_i)$를 만족하는 모임
$\{\varphi_i : U_i \to U\}_{i\in I}$이다.

\medskip\noindent
사이트 $\mathcal{T}_G$에는 특별한 대상이 있다.
바로 왼쪽 평행이동에 의한 자연스러운 작용을 갖는 $G$-집합 $G$이며,
이를 ${}_G G$로 나타낸다. 다음과 같은 자연스러운 군 동형사상이 있음을 주목하자.
$$
\begin{matrix}
\rho : & G^{opp} & \longrightarrow & \text{Aut}_{G\textit{-Sets}}({}_G G) \\
& g & \longmapsto & (h \mapsto hg).
\end{matrix}
$$
특히 임의의 전층 $\mathcal{F}$에 대해 집합 $\mathcal{F}({}_G G)$는
$\rho$를 통해 $G$-작용을 갖게 된다.
$\mathcal{F}$의 반변성 때문에 $\mathcal{F}({}_G G)$는 다시 왼쪽 $G$-집합이 됨에 주목하자.
실제로 함자
$$
\begin{matrix}
\Sh(\mathcal{T}_G) & \longrightarrow & G\textit{-Sets} \\
\mathcal{F} & \longmapsto & \mathcal{F}({}_G G)
\end{matrix}
$$
는 범주의 동치이며, 그 준역함자는 $X \mapsto h_X$이다.
완전한 증명은 사이트 장의 절 \ref{sites-section-example-sheaf-G-sets}에 있으므로,
여기서는 왜 그런지 설명해 보자.
\begin{enumerate}
\item
$S$가 $G$-집합이면 이를 궤도들로 분해하여 $S = \coprod_{i\in I} O_i$로 쓸 수 있다.
피복 $\{O_i \to S\}_{i\in I}$에 대한 층 공리는 다음 그림이 동등자 그림이라는 뜻이다.
$$
\xymatrix{
\mathcal{F}(S) \ar[r] &
\prod_{i\in I} \mathcal{F}(O_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j)
}
$$
$G\textit{-Sets}$에서의 올곱은 $\textit{Sets}$에서의 올곱으로부터 유도되며,
$\mathcal{F}(\emptyset)$는 원소가 하나인 $G$-집합이다. 따라서
$$
\prod_{i, j \in I} \mathcal{F}(O_i \times_S O_j) = \prod_{i \in I}
\mathcal{F}(O_i)
$$
이고 위의 두 사상은 실제로 같다.
그러므로 층 공리는 단지 $\mathcal{F}(S) = \prod_{i\in I} \mathcal{F}(O_i)$임을 뜻한다.
\item
$S$가 $G$-집합 $S= G/H$이고 $\mathcal{F}$가 $\mathcal{T}_G$ 위의 층이면,
다음이 성립한다고 주장한다.
$$
\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H
$$
특히 $\mathcal{F}(\{*\}) = \mathcal{F}({}_G G)^G$이다.
이를 보기 위해 $S$의 피복 $\{ {}_G G \to G/H \}$에 층 공리를 적용하자.
다음 동형을 통해 이 올곱은 $G$-집합으로서 ${}_G G$의 복사본들의 서로소 합임을 알 수 있다.
\begin{eqnarray*}
{}_G G \times_{G/H} {}_G G & \cong & G \times H \\
(g_1, g_2) & \longmapsto & (g_1, g_1^{-1} g_2)
\end{eqnarray*}
따라서 층 공리는 다음 그림이 동등자 그림이라는 뜻이다.
$$
\xymatrix{
\mathcal{F} (G/H) \ar[r] &
\mathcal{F}({}_G G) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{h\in H} \mathcal{F}({}_G G)
}
$$
여기서 오른쪽 두 사상은 $s \mapsto (s)_{h \in H}$와 $s \mapsto (hs)_{h \in H}$이다.
따라서 주장한 대로 $\mathcal{F}(G/H) = \mathcal{F}({}_G G)^H$이다.
\end{enumerate}
이것만으로 주장한 범주의 동치가 완전히 증명되지는 않지만,
적어도 층 $\mathcal{F}$가 ${}_G G$ 위의 절단들로 완전히 결정된다는 것을 보여 준다.
자세한 내용과 집합론에 관한 주의사항은 사이트 장의 절
\ref{sites-section-example-sheaf-G-sets}에 있다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-169

원문 표현: `left translation / equivariant`

선택한 번역: `왼쪽 평행이동 / 작용과 양립하는 사상`

번역이라는 언어 행위가 아니라 군의 곱셈 작용이다. equivariant는 바로 앞 G-작용과의 양립성으로 설명한다.

#### KO-ETALE-CHOICE-170

원문 표현: `contravariance / opposite group`

선택한 번역: `반변성 / 원문의 반대군 표기`

오른쪽 곱셈과 전층의 반변성이 합쳐져 다시 왼쪽 작용이 된다는 이유를 보존한다. 작용 방향을 임의로 바꾸지 않는다.

#### KO-ETALE-CHOICE-171

원문 표현: `quasi-inverse`

선택한 번역: `준역함자`

역수는 수의 역원이라는 잘못된 뜻이다. 범주 동치의 역방향 함자이며 원문 X에서 h_X로의 대응을 유지한다.

#### KO-ETALE-CHOICE-172

원문 표현: `orbits / fiber products / singleton`

선택한 번역: `궤도 / 올곱 / 한 원소 집합`

섬유제품이라는 일반어를 제거한다. 궤도 분해가 곱 공식으로 이어지는 논증과 두 평행 사상이 같다는 이유를 전부 보존한다.

#### KO-ETALE-CHOICE-173

원문 표현: `fixed points and partial proof`

선택한 번역: `고정점 공식과 증명의 한계`

H-불변 부분을 계산하는 두 번째 단계와 완전한 동치 증명은 아니라는 마지막 단서를 함께 보존한다. 독자에게 과도한 증명 완료를 주장하지 않는다.


