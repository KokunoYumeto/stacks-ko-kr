[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-041

`section-presheaves`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L414)

전층의 반변 함자 정의, 절단과 제한, 합성·항등 조건, 작은 범주 관례, 표현 가능성과 요네다 전단사를 빠짐없이 복원한다.

### 공식 원문

```tex
\section{Presheaves}
\label{section-presheaves}

\noindent
A reference for this section is
Sites, Section \ref{sites-section-presheaves}.

\begin{definition}
\label{definition-presheaf}
Let $\mathcal{C}$ be a category. A {\it presheaf of sets} (respectively, an
{\it abelian presheaf}) on $\mathcal{C}$ is a functor $\mathcal{C}^{opp} \to
\textit{Sets}$ (resp.\ $\textit{Ab}$).
\end{definition}

\noindent
{\bf Terminology.} If $U \in \Ob(\mathcal{C})$, then elements of
$\mathcal{F}(U)$ are called {\it sections} of $\mathcal{F}$ over
$U$. For $\varphi : V \to U$ in $\mathcal{C}$, the
map $\mathcal{F}(\varphi) : \mathcal{F}(U) \to \mathcal{F}(V)$
is called the {\it restriction map} and is often denoted $s \mapsto s|_V$
or sometimes $s \mapsto \varphi^*s$. The notation $s|_V$ is ambiguous
since the restriction map depends on $\varphi$, but it is a standard
abuse of notation. We also use the notation
$\Gamma(U, \mathcal{F}) = \mathcal{F}(U)$.

\medskip\noindent
Saying that $\mathcal{F}$ is a functor means that if
$W \to V \to U$ are morphisms in $\mathcal{C}$ and
$s \in \Gamma(U, \mathcal{F})$ then
$(s|_V)|_W = s |_W$, with the abuse of
notation just seen. Moreover, the restriction mappings corresponding to
the identity morphisms $\text{id}_U : U \to U$ are the identity.

\medskip\noindent
The category of presheaves of sets (respectively of abelian presheaves) on
$\mathcal{C}$ is denoted $\textit{PSh} (\mathcal{C})$ (resp. $\textit{PAb}
(\mathcal{C})$). It is the category of functors from $\mathcal{C}^{opp}$ to
$\textit{Sets}$ (resp. $\textit{Ab}$), which is to say that the morphisms of
presheaves are natural transformations of functors. We only consider the
categories $\textit{PSh}(\mathcal{C})$ and $\textit{PAb}(\mathcal{C})$
when the category $\mathcal{C}$ is small. (Our convention is that a category
is small unless otherwise mentioned, and if it isn't small it should be
listed in Categories, Remark \ref{categories-remark-big-categories}.)

\begin{example}
\label{example-representable-presheaf}
Given an object $X \in \Ob(\mathcal{C})$, we consider the rule
$$
\begin{matrix}
U & \longmapsto & h_X(U) = \Mor_\mathcal{C}(U, X) \\
V \xrightarrow{\varphi} U & \longmapsto &
(\psi \mapsto \psi \circ \varphi) : h_X(U) \to h_X(V).
\end{matrix}
$$
This defines a functor $h_X : \mathcal{C}^{opp} \to \textit{Sets}$
and hence a presheaf. This is called the
{\it representable presheaf associated to $X$.}
It is not true that representable presheaves are sheaves in every topology on
every site.
\end{example}

\begin{lemma}[Yoneda]
\label{lemma-yoneda}
\begin{slogan}
Morphisms between objects are in bijection with natural transformations
between the functors they represent.
\end{slogan}
Let $\mathcal{C}$ be a category, and $X, Y \in
\Ob(\mathcal{C})$. There is a natural bijection
$$
\begin{matrix}
\Mor_\mathcal{C}(X, Y) &
\longrightarrow &
\Mor_{\textit{PSh}(\mathcal{C})} (h_X, h_Y) \\
\psi &
\longmapsto &
h_\psi = \psi \circ - : h_X \to h_Y.
\end{matrix}
$$
\end{lemma}

\begin{proof}
See
Categories, Lemma \ref{categories-lemma-yoneda}.
\end{proof}





```

### 이전 번역

```tex
\section{전층}
\label{etale-cohomology-section-presheaves}

\noindent 이 절에 대한 참조는 사이트, 절 \ref{sites-section-presheaves}이다.

\begin{definition} \label{etale-cohomology-definition-presheaf} $\mathcal{C}$를 범주로 둡니다. {\it 전층 의 집합} (각각 {\it 아벨리안 전층}) 위의 $\mathcal{C}$는 함자 $\mathcal{C}^{opp} \to
\textit{Sets}$ (관련:\ $\textit{Ab}$)이다. \end{definition}

\noindent
{\bf 용어.} $U \in \Ob(\mathcal{C})$인 경우 다음 요소는
$\mathcal{F}(U)$는 {\it 절}의 $\mathcal{F}$라고 불립니다.
$U$. 을 위한$\varphi : V \to U$~에$\mathcal{C}$,
지도 $\mathcal{F}(\varphi) : \mathcal{F}(U) \to \mathcal{F}(V)$
{\it 제한 사상}라고 하며 종종 $s \mapsto s|_V$로 표시된다.
또는 때로는 $s \mapsto \varphi^*s$. $s|_V$ 표기가 모호한다.
제한 사상은 $\varphi$에 의존하지만 이는 표준이므로
표기법 남용. 우리는 또한 표기법을 사용합니다
$\Gamma(U, \mathcal{F}) = \mathcal{F}(U)$.

\medskip\noindent $\mathcal{F}$가 함자라는 것은 $W \to V \to U$가 $\mathcal{C}$ 및 $s \in \Gamma(U, \mathcal{F})$에서 사상인 경우를 의미한다. $(s|_V)|_W = s |_W$, 방금 본 표기법의 남용이 있다. 또한, ID 사상 $\text{id}_U : U \to U$에 해당하는 제한 매핑이 ID이다.

\medskip\noindent
범주의 전층의 집합 (각각 아벨 전층)에
$\mathcal{C}$는 $\textit{PSh} (\mathcal{C})$로 표시된다. (관련 $\textit{PAb}
(\mathcal{C})$). It 이다 범주 의 함자 로부터 $\mathcal{C}^{opp}$ ~
$\textit{Sets}$ (관련 $\textit{Ab}$), 즉 사상
전층은 함자의 자연변환이다. 우리는 단지
범주 $\textit{PSh}(\mathcal{C})$ 및 $\textit{PAb}(\mathcal{C})$
범주 $\mathcal{C}$가 작을 때. (우리의 관례는 범주
달리 언급하지 않는 한 작습니다. 작지 않다면 작아야 한다.
범주, 비고 \ref{categories-remark-big-categories}에 나열되어 있다.)

\begin{example}
\label{etale-cohomology-example-representable-presheaf}
객체 $X \in \Ob(\mathcal{C})$가 주어지면 규칙을 고려한다.
$$
\begin{matrix}
U & \longmapsto & h_X(U) = \Mor_\mathcal{C}(U, X) \\
V \xrightarrow{\varphi} U & \longmapsto &
(\psi \mapsto \psi \circ \varphi) : h_X(U) \to h_X(V).
\end{matrix}
$$
이는 함자 $h_X : \mathcal{C}^{opp} \to \textit{Sets}$를 정의한다.
따라서 전층이 된다. 이것을
{\it $X$에 연결된 전층을 표현할 수 있다.}
모든 위상에서 표현 가능한 전층이 층라는 것은 사실이 아닙니다.
사이트마다.
\end{example}

\begin{lemma}[요네다]
\label{etale-cohomology-lemma-yoneda}
\begin{slogan}
사상 객체 사이는 자연변환으로 전단사된다.
함자 사이에 표시된다.
\end{slogan}
$\mathcal{C}$를 범주로 하고 $X, Y \in
\Ob(\mathcal{C})$. 자연스러운 전향이 있다
$$
\begin{matrix}
\Mor_\mathcal{C}(X, Y) &
\longrightarrow &
\Mor_{\textit{PSh}(\mathcal{C})} (h_X, h_Y) \\
\psi &
\longmapsto &
h_\psi = \psi \circ - : h_X \to h_Y.
\end{matrix}
$$
\end{lemma}

\begin{proof} 범주, 보조정리 \ref{categories-lemma-yoneda}를 참조하라. \end{proof}





```

### 수정 번역

```tex
\section{전층}
\label{etale-cohomology-section-presheaves}

\noindent
이 절의 참고 문헌은 사이트 장의 절 \ref{sites-section-presheaves}이다.

\begin{definition}
\label{etale-cohomology-definition-presheaf}
$\mathcal{C}$를 범주라 하자.
$\mathcal{C}$ 위의 {\it 집합의 전층}, 각각 {\it 아벨 전층}이란
함자 $\mathcal{C}^{opp} \to \textit{Sets}$, 각각 $\textit{Ab}$로 가는 함자이다.
\end{definition}

\noindent
{\bf 용어.} $U \in \Ob(\mathcal{C})$일 때, $\mathcal{F}(U)$의 원소들을
$U$ 위에서의 $\mathcal{F}$의 {\it 절단}이라 한다.
$\mathcal{C}$의 사상 $\varphi : V \to U$에 대해 사상
$\mathcal{F}(\varphi) : \mathcal{F}(U) \to \mathcal{F}(V)$를
{\it 제한 사상}이라 하며, 흔히 $s \mapsto s|_V$로,
때로는 $s \mapsto \varphi^*s$로 나타낸다.
제한 사상은 $\varphi$에 의존하므로 표기 $s|_V$는 모호하지만,
이는 통상적으로 허용하는 표기의 남용이다.
또한 $\Gamma(U, \mathcal{F}) = \mathcal{F}(U)$라는 표기도 사용한다.

\medskip\noindent
$\mathcal{F}$가 함자라는 것은, $\mathcal{C}$의 사상 $W \to V \to U$와
$s \in \Gamma(U, \mathcal{F})$에 대해 $(s|_V)|_W = s |_W$가 성립한다는 뜻이다.
여기서는 방금 설명한 표기의 남용을 사용하였다.
또한 항등사상 $\text{id}_U : U \to U$에 대응하는 제한 사상은 항등사상이다.

\medskip\noindent
$\mathcal{C}$ 위의 집합의 전층들의 범주, 각각 아벨 전층들의 범주를
$\textit{PSh} (\mathcal{C})$, 각각 $\textit{PAb}(\mathcal{C})$로 나타낸다.
이는 $\mathcal{C}^{opp}$에서 $\textit{Sets}$, 각각 $\textit{Ab}$로 가는 함자들의 범주이다.
즉, 전층의 사상은 함자들의 자연변환이다.
범주 $\mathcal{C}$가 작은 경우에만 범주 $\textit{PSh}(\mathcal{C})$와
$\textit{PAb}(\mathcal{C})$를 고려한다.
우리의 관례상 별도로 언급하지 않는 한 범주는 작으며,
작지 않은 범주는 범주론 장의 비고 \ref{categories-remark-big-categories}에 나열되어 있어야 한다.

\begin{example}
\label{etale-cohomology-example-representable-presheaf}
대상 $X \in \Ob(\mathcal{C})$가 주어졌을 때, 다음 대응을 생각하자.
$$
\begin{matrix}
U & \longmapsto & h_X(U) = \Mor_\mathcal{C}(U, X) \\
V \xrightarrow{\varphi} U & \longmapsto &
(\psi \mapsto \psi \circ \varphi) : h_X(U) \to h_X(V).
\end{matrix}
$$
이 대응은 함자 $h_X : \mathcal{C}^{opp} \to \textit{Sets}$를 정의하므로 전층을 정의한다.
이를 {\it $X$에 대응하는 표현 가능 전층}이라 한다.
표현 가능 전층이라고 해서 모든 사이트의 모든 위상에서 층인 것은 아니다.
\end{example}

\begin{lemma}[요네다]
\label{etale-cohomology-lemma-yoneda}
\begin{slogan}
대상들 사이의 사상은 그 대상들이 표현하는 함자들 사이의 자연변환과 일대일로 대응한다.
\end{slogan}
$\mathcal{C}$를 범주라 하고 $X, Y \in \Ob(\mathcal{C})$라 하자.
다음과 같은 자연스러운 전단사가 있다.
$$
\begin{matrix}
\Mor_\mathcal{C}(X, Y) &
\longrightarrow &
\Mor_{\textit{PSh}(\mathcal{C})} (h_X, h_Y) \\
\psi &
\longmapsto &
h_\psi = \psi \circ - : h_X \to h_Y.
\end{matrix}
$$
\end{lemma}

\begin{proof}
범주론 장의 보조정리 \ref{categories-lemma-yoneda}를 보라.
\end{proof}


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-156

원문 표현: `presheaf of sets / abelian presheaf`

선택한 번역: `집합의 전층 / 아벨 전층`

함자의 공역을 가리키는 정의이다. KMS는 presheaf에 준다발을 싣지만, 같은 판본의 전층을 여기서 섞어 쓰지 않고 정의와 함께 유지한다. 전층 자체를 KMS가 증명한다고 주장하지 않는다.

#### KO-ETALE-CHOICE-157

원문 표현: `section over U / restriction`

선택한 번역: `U 위의 절단 / 제한`

책의 절이나 지도라는 오역을 고친다. 전층 값의 원소와 반변 사상이 무엇인지 원문의 모든 변수를 통해 명시한다.

#### KO-ETALE-CHOICE-158

원문 표현: `functoriality and identity`

선택한 번역: `합성 및 항등의 보존`

원문의 두 조건을 각각 완전한 문장으로 만든다. 표시식 일치만으로 훼손된 문장을 승인하지 않는다.

#### KO-ETALE-CHOICE-159

원문 표현: `small unless otherwise mentioned`

선택한 번역: `별도로 언급하지 않는 한 작다`

작지 않으면 작아야 한다는 모순을 제거한다. 큰 범주가 지정된 비고에 나열되어야 한다는 원문 관례를 보존한다.

#### KO-ETALE-CHOICE-160

원문 표현: `representable / not necessarily a sheaf`

선택한 번역: `표현 가능 / 언제나 층인 것은 아님`

표현 가능 전층의 이름을 능력이나 가능성을 서술하는 문장으로 바꾸지 않는다. KMS의 다른 분야 representable 항목을 범주론의 직접 전거로 쓰지 않는다.

#### KO-ETALE-CHOICE-161

원문 표현: `natural bijection`

선택한 번역: `자연스러운 전단사`

KMS bijection(일대일 대응함수, 전단사함수)을 실제 참조했다. 전향이라는 잘못된 뜻을 제거하고 슬로건의 대상-함자 대응도 복원한다.


