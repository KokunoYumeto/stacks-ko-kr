[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-042

`section-sites`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L503)

고정 공역을 분명히 하고 세분, 국소성, 기저 변환, 크기 관례와 위상공간의 예를 복원한다. 각주와 양화사도 유지한다.

### 공식 원문

```tex
\section{Sites}
\label{section-sites}


\begin{definition}
\label{definition-family-morphisms-fixed-target}
Let $\mathcal{C}$ be a category. A {\it family of morphisms with fixed target}
$\mathcal{U} = \{\varphi_i : U_i \to U\}_{i\in I}$ is the data of
\begin{enumerate}
\item an object $U \in \mathcal{C}$,
\item a set $I$ (possibly empty), and
\item for all $i\in I$, a morphism $\varphi_i : U_i \to U$ of $\mathcal{C}$
with target $U$.
\end{enumerate}
\end{definition}

\noindent
There is a notion of a {\it morphism of families of morphisms with fixed
target}. A special case of that is the notion of a {\it refinement}.
A reference for this material is
Sites, Section \ref{sites-section-refinements}.

\begin{definition}
\label{definition-site}
A {\it site}\footnote{What we call a site is a called a category endowed with
a pretopology in \cite[Expos\'e II, D\'efinition 1.3]{SGA4}.
In \cite{ArtinTopologies} it is called a category with a Grothendieck
topology.} consists of a category $\mathcal{C}$ and a set
$\text{Cov}(\mathcal{C})$ consisting of families of morphisms with fixed target
called {\it coverings}, such that
\begin{enumerate}
\item (isomorphism) if $\varphi : V \to U$ is an isomorphism in $\mathcal{C}$,
then $\{\varphi : V \to U\}$ is a covering,
\item (locality) if $\{\varphi_i : U_i \to U\}_{i\in I}$ is a covering and
for all $i \in I$ we are given a covering
$\{\psi_{ij} : U_{ij} \to U_i \}_{j\in I_i}$, then
$$
\{
\varphi_i \circ \psi_{ij} : U_{ij} \to U
\}_{(i, j)\in \prod_{i\in I} \{i\} \times I_i}
$$
is also a covering, and
\item (base change) if $\{U_i \to U\}_{i\in I}$
is a covering and $V \to U$ is a morphism in $\mathcal{C}$, then
\begin{enumerate}
\item for all $i \in I$ the fibre product
$U_i \times_U V$ exists in $\mathcal{C}$, and
\item $\{U_i \times_U V \to V\}_{i\in I}$ is a covering.
\end{enumerate}
\end{enumerate}
\end{definition}

\noindent
For us the category underlying a site is always ``small'', i.e., its
collection of objects form a set, and the collection of coverings of
a site is a set as well (as in the definition above). We will mostly,
in this chapter, leave out the arguments that cut down the collection
of objects and coverings to a set. For further discussion, see
Sites, Remark \ref{sites-remark-no-big-sites}.

\begin{example}
\label{example-site-topological-space}
If $X$ is a topological space, then it has an associated site $X_{Zar}$
defined as follows: the objects of $X_{Zar}$ are the open subsets of $X$,
the morphisms between these are the inclusion mappings, and the coverings are
the usual topological (surjective) coverings. Observe that if
$U, V \subset W \subset X$ are open subsets then $U \times_W V = U \cap V$
exists: this category has fiber products. All the verifications are trivial and
everything works as expected.
\end{example}





```

### 이전 번역

```tex
\section{사이트}
\label{etale-cohomology-section-sites}


\begin{definition} \label{etale-cohomology-definition-family-morphisms-fixed-target} $\mathcal{C}$를 범주로 둡니다. {\it 고정 대상} $\mathcal{U} = \{\varphi_i : U_i \to U\}_{i\in I}$가 있는 사상 계열은 \begin{enumerate} \item 개체 $U \in \mathcal{C}$의 데이터이다. \item 집합 $I$ (비어 있을 수 있음) 및 \item 모든 $i\in I$에 대해, 사상 $\varphi_i : U_i \to U$ 대상이 있는 $\mathcal{C}$ $U$. \end{enumerate} \end{definition}

\noindent
사상 계열의 {\it 사상라는 개념이 있다.
대상}. 그 특별한 경우는 {\it 개선}의 개념이다.
해당 자료에 대한 참고자료는
사이트, 절 \ref{sites-section-refinements}.

\begin{definition}
\label{etale-cohomology-definition-site}
 {\it 사이트}\footnote{우리가 사이트라고 부르는 것은 범주라고 불리는 것이다.
\cite[Expos\'e II, D\'efinition 1.3]{SGA4}의 사전 위상.
\cite{ArtinTopologies}에서는 Grothendieck과 함께 범주라고 한다.
위상.}는 범주 $\mathcal{C}$ 및 집합으로 구성된다.
$\text{Cov}(\mathcal{C})$는 고정 대상이 있는 사상 계열로 구성된다.
{\it 피복}라고 한다.
\begin{enumerate}
\item (동형사상) $\varphi : V \to U$가 $\mathcal{C}$의 동형사상인 경우,
그러면 $\{\varphi : V \to U\}$는 피복이다.
\item (지역) $\{\varphi_i : U_i \to U\}_{i\in I}$가 피복이고
모든 $i \in I$에 대해 피복이 제공된다.
$\{\psi_{ij} : U_{ij} \to U_i \}_{j\in I_i}$, 그런 다음
$$
\{
\varphi_i \circ \psi_{ij} : U_{ij} \to U
\}_{(i, j)\in \prod_{i\in I} \{i\} \times I_i}
$$
또한 피복이며,
\item (기본 변경) 만약 $\{U_i \to U\}_{i\in I}$
는 피복이고 $V \to U$는 $\mathcal{C}$에서 사상이다.
\begin{enumerate}
\item 모든 $i \in I$에 대해 올곱
$U_i \times_U V$이 $\mathcal{C}$에 존재하며,
\item $\{U_i \times_U V \to V\}_{i\in I}$는 피복이다.
\end{enumerate}
\end{enumerate}
\end{definition}

\noindent 우리에게 사이트의 기초가 되는 범주는 항상 ``작은''이다. 즉, 객체의 컬렉션은 집합을 형성하고 피복의 컬렉션은 사이트는 집합이다. (위의 정의에서도 마찬가지) 이 장에서는 객체 컬렉션과 피복을 집합으로 줄이는 인수를 대부분 생략할 것이다. 자세한 내용은 사이트, 비고 \ref{sites-remark-no-big-sites}를 참조하라.

\begin{example} \label{etale-cohomology-example-site-topological-space} $X$가 위상 공간인 경우 연관된 사이트 $X_{Zar}$가 다음과 같이 정의된다. $X_{Zar}$의 객체는 열린 부분집합이다. $X$, 이들 사이의 사상은 포함 매핑이고 피복은 일반적인 위상(사사) 피복이다. $U, V \subset W \subset X$가 열린 부분집합인 경우 $U \times_W V = U \cap V$가 존재하는지 확인하세요. 이 범주에는 올곱이 있다. 모든 확인은 간단하며 모든 것이 예상대로 작동한다. \end{example}





```

### 수정 번역

```tex
\section{사이트}
\label{etale-cohomology-section-sites}

\begin{definition}
\label{etale-cohomology-definition-family-morphisms-fixed-target}
$\mathcal{C}$를 범주라 하자. {\it 공역이 고정된 사상들의 모임}
$\mathcal{U} = \{\varphi_i : U_i \to U\}_{i\in I}$란 다음 자료로 이루어진다.
\begin{enumerate}
\item 대상 $U \in \mathcal{C}$.
\item 집합 $I$. 공집합이어도 된다.
\item 모든 $i\in I$에 대해, 공역이 $U$인 $\mathcal{C}$의 사상 $\varphi_i : U_i \to U$.
\end{enumerate}
\end{definition}

\noindent
{\it 공역이 고정된 사상들의 모임 사이의 사상}이라는 개념이 있다.
그 특수한 경우가 {\it 세분}이라는 개념이다.
이 내용의 참고 문헌은 사이트 장의 절 \ref{sites-section-refinements}이다.

\begin{definition}
\label{etale-cohomology-definition-site}
{\it 사이트}\footnote{여기서 사이트라 부르는 것은
\cite[Expos\'e II, D\'efinition 1.3]{SGA4}에서는 전위상이 주어진 범주라 하고,
\cite{ArtinTopologies}에서는 Grothendieck 위상이 주어진 범주라 한다.}란
범주 $\mathcal{C}$와, 공역이 고정된 사상들의 모임들로 이루어진 집합
$\text{Cov}(\mathcal{C})$로 구성된다.
이 집합의 원소들을 {\it 피복}이라 하며, 다음 조건들을 만족해야 한다.
\begin{enumerate}
\item (동형사상) $\varphi : V \to U$가 $\mathcal{C}$의 동형사상이면
$\{\varphi : V \to U\}$는 피복이다.
\item (국소성) $\{\varphi_i : U_i \to U\}_{i\in I}$가 피복이고,
모든 $i \in I$에 대해 피복 $\{\psi_{ij} : U_{ij} \to U_i \}_{j\in I_i}$가 주어지면,
$$
\{
\varphi_i \circ \psi_{ij} : U_{ij} \to U
\}_{(i, j)\in \prod_{i\in I} \{i\} \times I_i}
$$
도 피복이다.
\item (기저 변환) $\{U_i \to U\}_{i\in I}$가 피복이고
$V \to U$가 $\mathcal{C}$의 사상이면 다음이 성립한다.
\begin{enumerate}
\item 모든 $i \in I$에 대해 올곱 $U_i \times_U V$가 $\mathcal{C}$에 존재한다.
\item $\{U_i \times_U V \to V\}_{i\in I}$는 피복이다.
\end{enumerate}
\end{enumerate}
\end{definition}

\noindent
여기서 사이트의 기저 범주는 항상 ``작다''.
즉, 그 대상들의 모임은 집합이며, 사이트의 피복들의 모임 역시 위의 정의에서처럼 집합이다.
이 장에서는 대상들과 피복들의 모임을 집합으로 줄이는 논증을 대체로 생략할 것이다.
더 자세한 논의는 사이트 장의 비고 \ref{sites-remark-no-big-sites}를 보라.

\begin{example}
\label{etale-cohomology-example-site-topological-space}
$X$가 위상공간이면 이에 대응하는 사이트 $X_{Zar}$를 다음과 같이 정의한다.
$X_{Zar}$의 대상은 $X$의 열린 부분집합들이고, 그 사이의 사상은 포함 사상들이며,
피복은 통상적인 위상적 피복, 즉 전사인 피복이다.
$U, V \subset W \subset X$가 열린 부분집합이면
$U \times_W V = U \cap V$가 존재함에 주목하자.
즉, 이 범주에는 올곱이 있다. 모든 조건은 쉽게 확인되며 예상한 대로 성립한다.
\end{example}


```

### 원문의 표기와 구별할 사항

- 국소성 공리의 표시식에서 원문은 지표에 합집합 대신 prod를 쓴다. 수학적으로 의심스러운 이 표기는 공식 텍스트의 증거로 보존하고 수정 제안은 별도로 둔다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-162

원문 표현: `fixed target / family / refinement`

선택한 번역: `고정 공역 / 모임 / 세분`

공역이 같다는 조건을 분명히 한다. refinement는 품질 개선 일반이 아니라 피복 모임의 세분이다. 전거 미확보의 특정 어형은 잠정적이다.

#### KO-ETALE-CHOICE-163

원문 표현: `locality / base change`

선택한 번역: `국소성 / 기저 변환`

지역이나 기본 변경 같은 일반어가 아니라 바로 열거된 사이트 공리의 이름이다. 모든 지표와 올곱 존재 조건을 유지한다.

#### KO-ETALE-CHOICE-164

원문 표현: `smallness and coverings / surjective`

선택한 번역: `크기 관례와 피복 / 전사`

arguments를 인수가 아니라 논증으로, 잘못된 사사를 전사로 고친다. 위상공간 예의 포함 사상과 교집합 올곱을 완전한 문장으로 유지한다.


