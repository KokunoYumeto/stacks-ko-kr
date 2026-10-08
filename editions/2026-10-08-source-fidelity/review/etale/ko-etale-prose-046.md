[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-046

`section-cohomology`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L835)

충분한 단사 대상, 절단 함자의 오른쪽 유도, 단사 분해와 왼쪽 완전성의 역할을 모두 복원한다. 참조 장 이름도 더 이상 분사나 사이트의 가군으로 오해되지 않게 한다.

### 공식 원문

```tex
\section{Cohomology}
\label{section-cohomology}

\noindent
The following is the basic result that makes it possible to define cohomology
for abelian sheaves on sites.

\begin{theorem}
\label{theorem-enough-injectives}
The category of abelian sheaves on a site is an abelian category
which has enough injectives.
\end{theorem}

\begin{proof}
See
Modules on Sites, Lemma \ref{sites-modules-lemma-abelian-abelian} and
Injectives, Theorem \ref{injectives-theorem-sheaves-injectives}.
\end{proof}

\noindent
So we can define cohomology as the right-derived functors of the
sections functor: if $U \in \Ob(\mathcal{C})$ and
$\mathcal{F} \in \textit{Ab}(\mathcal{C})$,
$$
H^p(U, \mathcal{F}) :=
R^p\Gamma(U, \mathcal{F}) =
H^p(\Gamma(U, \mathcal{I}^\bullet))
$$
where $\mathcal{F} \to \mathcal{I}^\bullet$ is an injective resolution. To do
this, we should check that the functor $\Gamma(U, -)$ is left exact. This is
true and is part of why the category $\textit{Ab}(\mathcal{C})$ is abelian,
see
Modules on Sites, Lemma \ref{sites-modules-lemma-abelian-abelian}.
For more general discussion of cohomology on sites (including the
global sections functor and its right derived functors), see
Cohomology on Sites, Section \ref{sites-cohomology-section-cohomology-sheaves}.




```

### 이전 번역

```tex
\section{코호몰로지}
\label{etale-cohomology-section-cohomology}

\noindent 사이트에서 아벨 층에 대해 코호몰로지를 정의할 수 있는 기본 결과는 다음과 같습니다.

\begin{theorem} \label{etale-cohomology-theorem-enough-injectives} 사이트에 있는 아벨 층의 범주는 충분한 단사를 갖는 아벨 범주이다. \end{theorem}

\begin{proof} 사이트, 보조정리 \ref{sites-modules-lemma-abelian-abelian} 및 분사, 정리 \ref{injectives-theorem-sheaves-injectives}에 대한 가군을 참조하라. \end{proof}

\noindent
따라서 코호몰로지를 오른쪽 유도 함자로 정의할 수 있다.
절 함자: $U \in \Ob(\mathcal{C})$인 경우
$\mathcal{F} \in \textit{Ab}(\mathcal{C})$,
$$
H^p(U, \mathcal{F}) :=
R^p\Gamma(U, \mathcal{F}) =
H^p(\Gamma(U, \mathcal{I}^\bullet))
$$
여기서 $\mathcal{F} \to \mathcal{I}^\bullet$는 단사 분해이다. 해야 할 일
이를 위해서는 함자 $\Gamma(U, -)$가 왼쪽 완전인지 확인해야 한다. 이것은
참이고 범주 $\textit{Ab}(\mathcal{C})$가 아벨인 이유의 일부이다.
보다
가군 사이트, 보조정리 \ref{sites-modules-lemma-abelian-abelian}.
사이트의 코호몰로지에 대한 보다 일반적인 논의는 다음을 포함한다.
대역 절단 함자 그리고 오른쪽 유도 함자), 참조
코호몰로지 사이트, 절 \ref{sites-cohomology-section-cohomology-sheaves}.




```

### 수정 번역

```tex
\section{코호몰로지}
\label{etale-cohomology-section-cohomology}

\noindent
다음은 사이트 위의 아벨 층에 대해 코호몰로지를 정의할 수 있게 해 주는 기본 결과이다.

\begin{theorem}
\label{etale-cohomology-theorem-enough-injectives}
사이트 위의 아벨 층들의 범주는 충분한 단사 대상을 갖는 아벨 범주이다.
\end{theorem}

\begin{proof}
사이트 위의 가군 장의 보조정리 \ref{sites-modules-lemma-abelian-abelian}와
단사 대상 장의 정리 \ref{injectives-theorem-sheaves-injectives}를 보라.
\end{proof}

\noindent
따라서 절단 함자의 오른쪽 유도 함자로 코호몰로지를 정의할 수 있다.
즉, $U \in \Ob(\mathcal{C})$이고 $\mathcal{F} \in \textit{Ab}(\mathcal{C})$이면
$$
H^p(U, \mathcal{F}) :=
R^p\Gamma(U, \mathcal{F}) =
H^p(\Gamma(U, \mathcal{I}^\bullet))
$$
로 정의한다. 여기서 $\mathcal{F} \to \mathcal{I}^\bullet$는 단사 분해이다.
이를 위해서는 함자 $\Gamma(U, -)$가 왼쪽 완전임을 확인해야 한다.
이는 참이며, 범주 $\textit{Ab}(\mathcal{C})$가 아벨 범주인 이유의 일부이기도 하다.
사이트 위의 가군 장의 보조정리 \ref{sites-modules-lemma-abelian-abelian}를 보라.
대역 절단 함자와 그 오른쪽 유도 함자를 포함하여 사이트 위의 코호몰로지를 더 일반적으로 다루는 논의는
사이트 위의 코호몰로지 장의 절 \ref{sites-cohomology-section-cohomology-sheaves}를 보라.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-179

원문 표현: `enough injectives`

선택한 번역: `충분한 단사 대상`

단사 사상이 충분하다는 뜻이 아니다. 단사 대상과 그 분해를 이용한다는 다음 정의를 명시적으로 연결한다.

#### KO-ETALE-CHOICE-180

원문 표현: `sections / right derived / left exact`

선택한 번역: `절단 / 오른쪽 유도 / 왼쪽 완전`

절 함자와 분사라는 오역을 고친다. 단사 분해를 취하는 이유와 왼쪽 완전성 확인이 필요한 이유를 생략하지 않는다.

#### KO-ETALE-CHOICE-181

원문 표현: `chapter citations`

선택한 번역: `참조 장의 정확한 한국어 관계`

Modules on Sites는 사이트 위의 가군이고 Injectives는 단사 대상이다. 식별자는 모두 원문 그대로 보존한다.


