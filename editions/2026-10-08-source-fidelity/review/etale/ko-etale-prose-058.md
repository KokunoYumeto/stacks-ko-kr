[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-058

`section-etale-morphism`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2546)

매끄러움의 여러 기저에 대한 조건, 계수와 자유 가군, 축소성과 기약성의 차이, 표준 에탈의 인수분해 증명 및 국소화 조건을 복원한다.

### 공식 원문

```tex
\section{\'Etale morphisms}
\label{section-etale-morphism}

\noindent
For more details, see
Morphisms, Section \ref{morphisms-section-etale}
for the formal definition and
\'Etale Morphisms, Sections
\ref{etale-section-etale-morphisms},
\ref{etale-section-structure-etale-map},
\ref{etale-section-etale-smooth},
\ref{etale-section-topological-etale},
\ref{etale-section-functorial-etale}, and
\ref{etale-section-properties-permanence}
for a survey of interesting properties of \'etale morphisms.

\medskip\noindent
Recall that an algebra $A$ over an algebraically closed field $k$ is
{\it smooth} if it is of finite type and the module of differentials
$\Omega_{A/k}$ is finite locally free of rank equal to the dimension.
A scheme $X$ over $k$ is {\it smooth} over $k$ if it is locally of finite
type and each affine open is the spectrum of a smooth $k$-algebra.
If $k$ is not algebraically closed then a $k$-algebra $A$ is
a smooth $k$-algebra if $A \otimes_k \overline{k}$ is a smooth
$\overline{k}$-algebra. A ring map $A \to B$ is smooth if it is
flat, finitely presented, and for all primes $\mathfrak p \subset A$
the fibre ring $\kappa(\mathfrak p) \otimes_A B$ is smooth over the residue
field $\kappa(\mathfrak p)$. More generally, a morphism of schemes is
{\it smooth} if it is flat, locally of finite presentation, and the
geometric fibers are smooth.

\medskip\noindent
For these facts please see
Morphisms, Section \ref{morphisms-section-smooth}.
Using this we may define an \'etale morphism as follows.

\begin{definition}
\label{definition-etale-morphism}
A morphism of schemes is {\it \'etale} if it is smooth of relative dimension 0.
\end{definition}

\noindent
In particular, a morphism of schemes $X \to S$ is \'etale if it is smooth
and $\Omega_{X/S} = 0$.

\begin{proposition}
\label{proposition-etale-morphisms}
Facts on \'etale morphisms.
\begin{enumerate}
\item Let $k$ be a field. A morphism of schemes $U \to \Spec(k)$ is
\'etale if and only if $U \cong \coprod_{i \in I} \Spec(k_i)$
such that for each $i \in I$
the ring $k_i$ is a field which is a finite separable extension of $k$.
\item Let $\varphi : U \to S$ be a morphism of schemes. The following
conditions are equivalent:
\begin{enumerate}
\item $\varphi$ is \'etale,
\item $\varphi$ is locally finitely presented, flat, and all its fibres are
\'etale,
\item $\varphi$ is flat, unramified and locally of finite presentation.
\end{enumerate}
\item A ring map $A \to B$ is \'etale if and only if
$B \cong A[x_1, \ldots, x_n]/(f_1, \ldots, f_n)$
such that $\Delta = \det \left( \frac{\partial f_i}{\partial x_j} \right)$
is invertible in $B$.
\item The base change of an \'etale morphism is \'etale.
\item Compositions of \'etale morphisms are \'etale.
\item Fibre products and products of \'etale morphisms are \'etale.
\item An \'etale morphism has relative dimension 0.
\item Let $Y \to X$ be an \'etale morphism.
If $X$ is reduced (respectively regular) then so is $Y$.
\item \'Etale morphisms are open.
\item If $X \to S$ and $Y \to S$ are \'etale, then any
$S$-morphism $X \to Y$ is also \'etale.
\end{enumerate}
\end{proposition}

\begin{proof}
We have proved these facts (and more) in the preceding chapters.
Here is a list of references:
(1) Morphisms, Lemma \ref{morphisms-lemma-etale-over-field}.
(2) Morphisms, Lemmas \ref{morphisms-lemma-etale-flat-etale-fibres}
and \ref{morphisms-lemma-flat-unramified-etale}.
(3) Algebra, Lemma \ref{algebra-lemma-etale-standard-smooth}.
(4) Morphisms, Lemma \ref{morphisms-lemma-base-change-etale}.
(5) Morphisms, Lemma \ref{morphisms-lemma-composition-etale}.
(6) Follows formally from (4) and (5).
(7) Morphisms, Lemmas \ref{morphisms-lemma-etale-locally-quasi-finite}
and \ref{morphisms-lemma-locally-quasi-finite-rel-dimension-0}.
(8) See Algebra, Lemmas \ref{algebra-lemma-reduced-goes-up} and
\ref{algebra-lemma-Rk-goes-up}, see also more results of this kind
in \'Etale Morphisms, Section \ref{etale-section-properties-permanence}.
(9) See Morphisms, Lemma \ref{morphisms-lemma-fppf-open} and
\ref{morphisms-lemma-etale-flat}.
(10) See Morphisms, Lemma \ref{morphisms-lemma-etale-permanence}.
\end{proof}

\begin{definition}
\label{definition-standard-etale}
A ring map $A \to B$ is called {\it standard \'etale} if
$B \cong \left(A[t]/(f)\right)_g$ with $f, g \in A[t]$, with $f$ monic,
and $\text{d}f/\text{d}t$ invertible in $B$.
\end{definition}

\noindent
It is true that a standard \'etale ring map is \'etale. Namely, suppose
that $B = \left(A[t]/(f)\right)_g$ with $f, g \in A[t]$, with $f$ monic,
and $\text{d}f/\text{d}t$ invertible in $B$. Then $A[t]/(f)$ is a finite
free $A$-module of rank equal to the degree of the monic polynomial $f$.
Hence $B$, as a localization of this free algebra is finitely presented
and flat over $A$. To finish the proof that $B$ is \'etale it suffices
to show that the fibre rings
$$
\kappa(\mathfrak p) \otimes_A B
\cong
\kappa(\mathfrak p) \otimes_A (A[t]/(f))_g
\cong
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
$$
are finite products of finite separable field extensions.
Here $\overline{f}, \overline{g} \in \kappa(\mathfrak p)[t]$ are
the images of $f$ and $g$. Let
$$
\overline{f} = \overline{f}_1 \ldots \overline{f}_a
\overline{f}_{a + 1}^{e_1} \ldots \overline{f}_{a + b}^{e_b}
$$
be the factorization of $\overline{f}$ into powers of pairwise distinct
irreducible monic factors $\overline{f}_i$ with $e_1, \ldots, e_b > 1$.
By assumption $\text{d}\overline{f}/\text{d}t$ is invertible in
$\kappa(\mathfrak p)[t, 1/\overline{g}]$. Hence we see that
at least all the $\overline{f}_i$, $i > a$ are invertible. We conclude
that
$$
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
\cong
\prod\nolimits_{i \in I} \kappa(\mathfrak p)[t]/(\overline{f}_i)
$$
where $I \subset \{1, \ldots, a\}$ is the subset of indices $i$ such that
$\overline{f}_i$ does not divide $\overline{g}$. Moreover, the image of
$\text{d}\overline{f}/\text{d}t$ in the factor
$\kappa(\mathfrak p)[t]/(\overline{f}_i)$ is clearly equal to a
unit times $\text{d}\overline{f}_i/\text{d}t$. Hence we conclude that
$\kappa_i = \kappa(\mathfrak p)[t]/(\overline{f}_i)$ is a finite field
extension of $\kappa(\mathfrak p)$ generated by one element whose
minimal polynomial is separable, i.e., the field extension
$\kappa_i/\kappa(\mathfrak p)$ is finite separable as desired.

\medskip\noindent
It turns out that any \'etale ring map is locally standard \'etale.
To formulate this we introduce the following notation.
A ring map $A \to B$ is {\it \'etale at a prime $\mathfrak q$} of $B$ if there
exists $h \in B$, $h \not \in \mathfrak q$ such that $A \to B_h$ is \'etale.
Here is the result.

\begin{theorem}
\label{theorem-standard-etale}
A ring map $A \to B$ is \'etale at a prime $\mathfrak q$ if and only if there
exists $g \in B$, $g \not \in \mathfrak q$ such that $B_g$ is standard
\'etale over $A$.
\end{theorem}

\begin{proof}
See
Algebra, Proposition \ref{algebra-proposition-etale-locally-standard}.
\end{proof}






```

### 이전 번역

```tex
\section{에탈 사상}
\label{etale-cohomology-section-etale-morphism}

\noindent
자세한 내용은 다음을 참조하라.
사상, 절 \ref{morphisms-section-etale}
형식적인 정의의 경우
에탈 사상, 절
\ref{etale-section-etale-morphisms},
\ref{etale-section-structure-etale-map},
\ref{etale-section-etale-smooth},
\ref{etale-section-topological-etale},
\ref{etale-section-functorial-etale} 그리고
\ref{etale-section-properties-permanence}
에탈 사상의 흥미로운 성질에 대한 설문 조사를 위해.

\medskip\noindent
대수학을 기억하세요$A$대수적으로 닫힌 것에 대해체 $k$~이다
{\it 유한 유형이고 미분의 가군인 경우 매끄럽게}
$\Omega_{A/k}$는 차원과 동일한 순위가 없는 유한 로컬이다.
 스킴 $X$ 위의 $k$는 로컬 유한인 경우 {\it 매끄러운} 위의 $k$이다.
유형과 각 아핀 오픈은 부드러운 $k$-대수학의 스펙트럼이다.
$k$가 대수적으로 닫혀 있지 않으면 $k$-대수 $A$는 다음과 같습니다.
매끄러운$k$-대수학 경우$A \otimes_k \overline{k}$매끄럽다
$\overline{k}$-대수학. 환 지도 $A \to B$는 다음과 같은 경우 매끄러워집니다.
평평하고 유한하게 제시되며 모든 소수에 대해 $\mathfrak p \subset A$
올 환 $\kappa(\mathfrak p) \otimes_A B$는 잔여물 위에 매끄러워집니다.
체 $\kappa(\mathfrak p)$. 보다 일반적으로 스킴의 사상은 다음과 같습니다.
{\it 매끄럽게} 평면적이고 국부적으로 유한하게 표현된 경우
기하학 올은 부드럽습니다.

\medskip\noindent 이러한 사실에 대해서는 사상, 절 \ref{morphisms-section-smooth}를 참조하라. 이를 이용하여 에탈 사상을 다음과 같이 정의할 수 있다.

\begin{definition}
\label{etale-cohomology-definition-etale-morphism}
에이사상~의스킴~이다{\it 에탈}상대적으로 원활하다면차원 0.
\end{definition}

\noindent 특히, 스킴 $X \to S$의 사상은 매끄럽고 $\Omega_{X/S} = 0$이면 에탈이다.

\begin{proposition} \label{etale-cohomology-proposition-etale-morphisms} 에탈 사상에 관하여 다음이 성립한다. \begin{enumerate} \item $k$를 체라 하자. 스킴의 사상 $U \to \Spec(k)$가 에탈일 필요충분조건은 $U \cong \coprod_{i \in I} \Spec(k_i)$로 쓸 수 있고, 각 $i \in I$에 대하여 $k_i$가 $k$의 유한 분리 확대인 체인 것이다. \item $\varphi : U \to S$를 스킴의 사상이라 하자. 다음 조건들은 동치이다. \begin{enumerate} \item $\varphi$는 에탈이다. \item $\varphi$는 국소 유한 표시이고 평탄하며, 모든 올이 에탈이다. \item $\varphi$는 평탄하고 비분기이며 국소 유한 표시이다. \end{enumerate} \item 환 준동형 $A \to B$가 에탈일 필요충분조건은 $B \cong A[x_1, \ldots, x_n]/(f_1, \ldots, f_n)$로 쓸 수 있고 $\Delta = \det \left( \frac{\partial f_i}{\partial x_j} \right)$가 $B$에서 가역인 것이다. \item 에탈 사상의 밑변환은 에탈이다. \item 에탈 사상의 합성은 에탈이다. \item 에탈 사상들의 올곱과 곱은 에탈이다. \item 에탈 사상의 상대차원은 0이다. \item $Y \to X$를 에탈 사상이라 하자. $X$가 기약이면(각각 정칙이면) $Y$도 그러하다. \item 에탈 사상은 열린 사상이다. \item $X \to S$와 $Y \to S$가 에탈이면 임의의 $S$-사상 $X \to Y$도 에탈이다. \end{enumerate} \end{proposition}

\begin{proof} 우리는 이전 장에서 이러한 사실과 그 이상을 증명했다. 다음은 참조 목록입니다: (1) 사상, 보조정리 \ref{morphisms-lemma-etale-over-field}. (2) 사상, 정리 \ref{morphisms-lemma-etale-flat-etale-fibres} 및 \ref{morphisms-lemma-flat-unramified-etale}. (3) 대수학, 보조정리 \ref{algebra-lemma-etale-standard-smooth}. (4) 사상, 보조정리 \ref{morphisms-lemma-base-change-etale}. (5) 사상, 보조정리 \ref{morphisms-lemma-composition-etale}. (6) (4) 및 (5)에서 형식적으로 따릅니다. (7) 사상, 정리 \ref{morphisms-lemma-etale-locally-quasi-finite} 및 \ref{morphisms-lemma-locally-quasi-finite-rel-dimension-0}. (8) 대수학, 정리 \ref{algebra-lemma-reduced-goes-up} 및 \ref{algebra-lemma-Rk-goes-up}를 참조하라. 에탈 사상, 절 \ref{etale-section-properties-permanence}에서 이러한 종류의 더 많은 결과도 참조하라. (9) 사상, 보조정리 \ref{morphisms-lemma-fppf-open} 및 \ref{morphisms-lemma-etale-flat}를 참조하라. (10) 사상, 보조정리 \ref{morphisms-lemma-etale-permanence}를 참조하라. \end{proof}

\begin{definition} \label{etale-cohomology-definition-standard-etale} 환 지도 $A \to B$는 {\it 표준 에탈} 만약 $B \cong \left(A[t]/(f)\right)_g$라고 한다. $f, g \in A[t]$, $f$ 모닉이 있고 $\text{d}f/\text{d}t$는 $B$에서 반전 가능한다. \end{definition}

\noindent
표준 에탈 환 지도는 에탈인 것이 사실이다. 즉, 가정해보자
$B = \left(A[t]/(f)\right)_g$와 $f, g \in A[t]$, $f$ 모닉과 함께,
및 $\text{d}f/\text{d}t$는 $B$에서 반전 가능한다. 그러면 $A[t]/(f)$는 유한이다.
무료$A$-가군모닉 다항식의 차수와 동일한 순위$f$.
따라서 $B$, 이 자유 대수학의 국소화는 유한하게 제시된다.
$A$ 위에는 평평한다. $B$인 증명을 끝내려면 에탈이면 충분한다.
올 환
$$
\kappa(\mathfrak p) \otimes_A B
\cong
\kappa(\mathfrak p) \otimes_A (A[t]/(f))_g
\cong
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
$$
유한 분리 가능한 체 확장의 유한 곱이다.
여기 $\overline{f}, \overline{g} \in \kappa(\mathfrak p)[t]$는
$f$ 및 $g$의 이미지. 허락하다
$$
\overline{f} = \overline{f}_1 \ldots \overline{f}_a
\overline{f}_{a + 1}^{e_1} \ldots \overline{f}_{a + b}^{e_b}
$$
$\overline{f}$을 쌍별 구별의 거듭제곱으로 인수분해한다.
기약 모닉 팩터 $\overline{f}_i$와 $e_1, \ldots, e_b > 1$.
가정 $\text{d}\overline{f}/\text{d}t$에 의해 반전 가능
$\kappa(\mathfrak p)[t, 1/\overline{g}]$. 그러므로 우리는
적어도 모든 $\overline{f}_i$, $i > a$는 되돌릴 수 있다. 우리는 결론을 내린다
저것
$$
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
\cong
\prod\nolimits_{i \in I} \kappa(\mathfrak p)[t]/(\overline{f}_i)
$$
여기서 $I \subset \{1, \ldots, a\}$는 인덱스 $i$의 하위 집합이다.
$\overline{f}_i$는 $\overline{g}$를 나누지 않습니다. 게다가, 그 이미지는
$\text{d}\overline{f}/\text{d}t$ 요인에
$\kappa(\mathfrak p)[t]/(\overline{f}_i)$는 분명히
단위 시간 $\text{d}\overline{f}_i/\text{d}t$. 따라서 우리는 다음과 같이 결론을 내립니다.
$\kappa_i = \kappa(\mathfrak p)[t]/(\overline{f}_i)$는 유한한 체이다.
하나의 요소에 의해 생성된 $\kappa(\mathfrak p)$의 확장
최소 다항식은 분리 가능한다. 즉, 체 확장
$\kappa_i/\kappa(\mathfrak p)$은 원하는 대로 유한하게 분리 가능한다.

\medskip\noindent
에탈 환 지도는 지역적으로 표준인 에탈인 것으로 밝혀졌습니다.
이를 공식화하기 위해 다음 표기법을 도입한다.
환 준동형 $A \to B$가 소아이디얼 $\mathfrak q$ 중 $B$의 것에서 {\it 에탈}이라고 함은 다음 조건을 뜻한다.
$h \in B$, $h \not \in \mathfrak q$가 존재하므로 $A \to B_h$는 에탈이다.
결과는 다음과 같습니다.

\begin{theorem} \label{etale-cohomology-theorem-standard-etale} 환 지도 $A \to B$는 소수 $\mathfrak q$ 필요충분조건은에서 에탈이다. $g \in B$, $g \not \in \mathfrak q$가 존재한다. $B_g$은 $A$에 대한 표준 에탈이다. \end{theorem}

\begin{proof} 대수학, 명제 \ref{algebra-proposition-etale-locally-standard}를 참조하라. \end{proof}






```

### 수정 번역

```tex
\section{에탈 사상}
\label{etale-cohomology-section-etale-morphism}

\noindent
정확한 정의는 사상 장의 절 \ref{morphisms-section-etale}를 참조하라.
에탈 사상의 여러 흥미로운 성질에 대한 개관은 에탈 사상 장의 절
\ref{etale-section-etale-morphisms},
\ref{etale-section-structure-etale-map},
\ref{etale-section-etale-smooth},
\ref{etale-section-topological-etale},
\ref{etale-section-functorial-etale},
\ref{etale-section-properties-permanence}를 참조하라.

\medskip\noindent
대수적으로 닫힌 체 $k$ 위의 대수 $A$가 {\it 매끄럽다}는 것은,
유한형이고 미분 가군 $\Omega_{A/k}$가 유한 국소 자유이며 그 계수가 차원과 같다는 뜻임을 상기하자.
$k$ 위의 스킴 $X$가 $k$ 위에서 {\it 매끄럽다}는 것은,
국소 유한형이고 각 아핀 열린 부분이 매끄러운 $k$-대수의 스펙트럼이라는 뜻이다.
$k$가 대수적으로 닫혀 있지 않으면, $k$-대수 $A$가 매끄러운 $k$-대수라는 것은
$A \otimes_k \overline{k}$가 매끄러운 $\overline{k}$-대수라는 뜻이다.
환 사상 $A \to B$가 매끄럽다는 것은, 평탄하고 유한표현이며 모든 소아이디얼
$\mathfrak p \subset A$에 대해 올 환 $\kappa(\mathfrak p) \otimes_A B$가
잉여체 $\kappa(\mathfrak p)$ 위에서 매끄럽다는 뜻이다.
더 일반적으로 스킴 사상이 {\it 매끄럽다}는 것은, 평탄하고 국소 유한표현이며 기하학적 올들이 매끄럽다는 뜻이다.

\medskip\noindent
이러한 사실에 대해서는 사상 장의 절 \ref{morphisms-section-smooth}를 보라.
이를 이용하여 에탈 사상을 다음과 같이 정의할 수 있다.

\begin{definition}
\label{etale-cohomology-definition-etale-morphism}
스킴 사상이 {\it 에탈}이라는 것은 상대차원이 0인 매끄러운 사상이라는 뜻이다.
\end{definition}

\noindent
특히 스킴 사상 $X \to S$가 매끄럽고 $\Omega_{X/S} = 0$이면 에탈이다.

\begin{proposition}
\label{etale-cohomology-proposition-etale-morphisms}
에탈 사상에 대해 다음 사실들이 성립한다.
\begin{enumerate}
\item $k$를 체라 하자. 스킴 사상 $U \to \Spec(k)$가 에탈일 필요충분조건은
$U \cong \coprod_{i \in I} \Spec(k_i)$이고,
각 $i \in I$에 대해 환 $k_i$가 $k$의 유한 분리 확대인 체라는 것이다.
\item $\varphi : U \to S$를 스킴 사상이라 하자. 다음 조건들은 동치이다.
\begin{enumerate}
\item $\varphi$는 에탈이다.
\item $\varphi$는 국소 유한표현이고 평탄하며 모든 올이 에탈이다.
\item $\varphi$는 평탄하고 비분기이며 국소 유한표현이다.
\end{enumerate}
\item 환 사상 $A \to B$가 에탈일 필요충분조건은
$B \cong A[x_1, \ldots, x_n]/(f_1, \ldots, f_n)$이고
$\Delta = \det \left( \frac{\partial f_i}{\partial x_j} \right)$가 $B$에서 가역이라는 것이다.
\item 에탈 사상의 밑변환은 에탈이다.
\item 에탈 사상들의 합성은 에탈이다.
\item 에탈 사상들의 올곱과 곱은 에탈이다.
\item 에탈 사상의 상대차원은 0이다.
\item $Y \to X$를 에탈 사상이라 하자.
$X$가 축소되어 있으면(각각, 정칙이면) $Y$도 그러하다.
\item 에탈 사상은 열린 사상이다.
\item $X \to S$와 $Y \to S$가 에탈이면, 임의의 $S$-사상 $X \to Y$도 에탈이다.
\end{enumerate}
\end{proposition}

\begin{proof}
앞선 장들에서 이 사실들과 그 밖의 성질들을 증명하였다. 해당 참조는 다음과 같다.
(1) 사상 장의 보조정리 \ref{morphisms-lemma-etale-over-field}.
(2) 사상 장의 보조정리 \ref{morphisms-lemma-etale-flat-etale-fibres}와 \ref{morphisms-lemma-flat-unramified-etale}.
(3) 대수 장의 보조정리 \ref{algebra-lemma-etale-standard-smooth}.
(4) 사상 장의 보조정리 \ref{morphisms-lemma-base-change-etale}.
(5) 사상 장의 보조정리 \ref{morphisms-lemma-composition-etale}.
(6) (4)와 (5)로부터 형식적으로 따른다.
(7) 사상 장의 보조정리 \ref{morphisms-lemma-etale-locally-quasi-finite}와 \ref{morphisms-lemma-locally-quasi-finite-rel-dimension-0}.
(8) 대수 장의 보조정리 \ref{algebra-lemma-reduced-goes-up}와 \ref{algebra-lemma-Rk-goes-up}를 보라.
같은 종류의 다른 결과들은 에탈 사상 장의 절 \ref{etale-section-properties-permanence}를 보라.
(9) 사상 장의 보조정리 \ref{morphisms-lemma-fppf-open}와 \ref{morphisms-lemma-etale-flat}를 보라.
(10) 사상 장의 보조정리 \ref{morphisms-lemma-etale-permanence}를 보라.
\end{proof}

\begin{definition}
\label{etale-cohomology-definition-standard-etale}
환 사상 $A \to B$가 {\it 표준 에탈}이라는 것은,
$B \cong \left(A[t]/(f)\right)_g$이고 $f, g \in A[t]$이며,
$f$의 최고차항 계수가 1이고 $\text{d}f/\text{d}t$가 $B$에서 가역이라는 뜻이다.
\end{definition}

\noindent
표준 에탈 환 사상은 에탈이다. 실제로 $B = \left(A[t]/(f)\right)_g$이고
$f, g \in A[t]$이며, $f$의 최고차항 계수가 1이고 $\text{d}f/\text{d}t$가 $B$에서 가역이라고 하자.
그러면 $A[t]/(f)$는 유한 자유 $A$-가군이며, 그 계수는 최고차항 계수가 1인 다항식 $f$의 차수와 같다.
따라서 이 자유 대수의 국소화인 $B$는 $A$ 위에서 유한표현이고 평탄하다.
$B$가 에탈이라는 증명을 마치려면, 올 환들
$$
\kappa(\mathfrak p) \otimes_A B
\cong
\kappa(\mathfrak p) \otimes_A (A[t]/(f))_g
\cong
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
$$
이 유한 분리 체 확대들의 유한 곱임을 보이면 된다.
여기서 $\overline{f}, \overline{g} \in \kappa(\mathfrak p)[t]$는 각각 $f$와 $g$의 상이다.
다음 식을
$$
\overline{f} = \overline{f}_1 \ldots \overline{f}_a
\overline{f}_{a + 1}^{e_1} \ldots \overline{f}_{a + b}^{e_b}
$$
$\overline{f}$의 서로 다른 기약 다항식들의 거듭제곱으로의 인수분해라 하자.
각 인수 $\overline{f}_i$의 최고차항 계수는 1이고 $e_1, \ldots, e_b > 1$이다.
가정에 의해 $\text{d}\overline{f}/\text{d}t$는 $\kappa(\mathfrak p)[t, 1/\overline{g}]$에서 가역이다.
따라서 적어도 $i > a$인 모든 $\overline{f}_i$는 가역이다. 그러므로
$$
\kappa(\mathfrak p)[t, 1/\overline{g}]/(\overline{f})
\cong
\prod\nolimits_{i \in I} \kappa(\mathfrak p)[t]/(\overline{f}_i)
$$
이다. 여기서 $I \subset \{1, \ldots, a\}$는 $\overline{f}_i$가 $\overline{g}$를 나누지 않는 첨자 $i$들의 부분집합이다.
또한 인자 $\kappa(\mathfrak p)[t]/(\overline{f}_i)$에서
$\text{d}\overline{f}/\text{d}t$의 상은 분명히 어떤 단원과 $\text{d}\overline{f}_i/\text{d}t$의 곱이다.
따라서 $\kappa_i = \kappa(\mathfrak p)[t]/(\overline{f}_i)$는
$\kappa(\mathfrak p)$의 유한 체 확대이며, 최소다항식이 분리적인 한 원소로 생성된다.
즉, 체 확대 $\kappa_i/\kappa(\mathfrak p)$는 원하는 대로 유한 분리 확대이다.

\medskip\noindent
모든 에탈 환 사상은 국소적으로 표준 에탈이라는 사실이 성립한다.
이를 서술하기 위해 다음 용어를 도입하자.
환 사상 $A \to B$가 $B$의 {\it 소아이디얼 $\mathfrak q$에서 에탈}이라는 것은,
$h \in B$, $h \not \in \mathfrak q$가 존재하여 $A \to B_h$가 에탈이라는 뜻이다.
결과는 다음과 같다.

\begin{theorem}
\label{etale-cohomology-theorem-standard-etale}
환 사상 $A \to B$가 소아이디얼 $\mathfrak q$에서 에탈일 필요충분조건은,
$g \in B$, $g \not \in \mathfrak q$가 존재하여 $B_g$가 $A$ 위에서 표준 에탈이라는 것이다.
\end{theorem}

\begin{proof}
대수 장의 명제 \ref{algebra-proposition-etale-locally-standard}를 보라.
\end{proof}


```

### 원문의 표기와 구별할 사항

- 에탈의 전역적인 다항식 표시를 주장하는 명제 (3)은 원문 그대로 유지한다. locally를 몰래 추가하지 않는다.
- 미분이 몫환이 아닌 국소화 다항식환에서 가역이라는 원문의 문장을 그대로 유지한다. 의심되는 환을 다른 환으로 교체하지 않는다.
- 대수적으로 닫힌 체 위에서 매끄러움을 미분 가군의 계수와 차원으로 표현한 원문의 조건을 더 정밀한 정리로 대체하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-282

원문 표현: `survey of properties`

선택한 번역: `성질에 대한 개관`

설문 조사라는 뜻이 아니다. 정의를 주는 장과 성질들을 개관하는 장들을 각각의 정확한 참조와 연결한다.

#### KO-ETALE-CHOICE-283

원문 표현: `algebra over a field / module of differentials`

선택한 번역: `체 위의 대수 / 미분 가군`

학문인 대수학이 아니라 대수 대상이다. 유한형 조건과 미분 가군의 유한 국소 자유 조건을 분리하여 분명하게 서술한다.

#### KO-ETALE-CHOICE-284

원문 표현: `finite locally free of rank equal to dimension`

선택한 번역: `계수가 차원과 같은 유한 국소 자유 가군`

순위가 없다는 오역을 제거한다. free를 무료라고 하지 않고 rank와 다항식의 차수를 혼동하지 않는다. 계수는 앞선 장의 rank 용례와 일치시키는 잠정 번역이다.

#### KO-ETALE-CHOICE-285

원문 표현: `smoothness under field extension and in fibers`

선택한 번역: `체 확대 후의 매끄러움과 올의 매끄러움`

대수적 폐포로의 밑변환, 각 소아이디얼에서의 잉여체, 기하학적 올이라는 서로 다른 층위와 모든이라는 양화를 보존한다.

#### KO-ETALE-CHOICE-286

원문 표현: `locally finite type versus finite presentation`

선택한 번역: `국소 유한형과 유한표현`

두 조건을 같은 말로 합치지 않는다. 환 사상은 유한표현, 일반 스킴 사상은 국소 유한표현이라는 원문의 차이를 유지한다.

#### KO-ETALE-CHOICE-287

원문 표현: `etale relative dimension zero`

선택한 번역: `상대차원 0인 매끄러운 사상`

원활함이라는 일상어가 아니라 스킴 사상의 매끄러움이다. 상대차원 조건과 미분 가군의 소멸을 원문의 두 문장대로 보존한다.

#### KO-ETALE-CHOICE-288

원문 표현: `reduced versus irreducible`

선택한 번역: `축소됨과 기약임을 구별`

명제 (8)의 reduced가 기약이라고 번역되어 서로 다른 성질이 되었다. 공식 schemes.tex의 definition-reduced와 lemma-reduced에서 국소환·열린 부분의 환에 영 아닌 멱영원이 없다는 의미를 읽고 축소됨으로 복원했다. KMS reduced ring 조회는 비어 있어 축소라는 외부 전거가 확보되었다고 주장하지 않는다.

#### KO-ETALE-CHOICE-289

원문 표현: `regular / open / morphisms over S`

선택한 번역: `정칙 / 열린 사상 / S-사상`

정칙성과 축소성의 병렬 결론을 유지하고, 에탈 사상의 상이 열린다는 의미와 마지막 항의 S 위 사상이라는 조건을 빠뜨리지 않는다.

#### KO-ETALE-CHOICE-290

원문 표현: `global presentation in official proposition`

선택한 번역: `공식 명제의 전역 표시 보존`

명제 (3)은 원문 자체의 주장이며, 더 타당한 국소 진술로 몰래 수정하지 않는다. 기준 번역과 원문에 대한 수학적 비평을 분리한다.

#### KO-ETALE-CHOICE-291

원문 표현: `lemma citations`

선택한 번역: `보조정리 인용`

보조정리들을 정리로 부르던 인용 종류를 원문대로 복원한다. 식별자와 열 개 항목의 대응 및 (6)의 두 참조는 그대로 남긴다.

#### KO-ETALE-CHOICE-292

원문 표현: `monic polynomial`

선택한 번역: `최고차항의 계수가 1인 다항식`

실제 읽은 KMS monic polynomial 항목의 명시적 풀이를 따른다. 모닉이라는 미설명 음역 대신 동일 조건을 한국어로 풀어 쓴다.

#### KO-ETALE-CHOICE-293

원문 표현: `localization of a finite free algebra`

선택한 번역: `유한 자유 대수의 국소화`

무료와 평평하다는 오역을 고친다. 국소화한 대수 자체가 반드시 유한 자유라고 강화하지 않고 원문대로 유한표현·평탄이라는 결론을 보존한다.

#### KO-ETALE-CHOICE-294

원문 표현: `distinct irreducible factors / separable extensions`

선택한 번역: `서로 다른 기약 인수 / 분리 확대`

KMS 기약다항식 용례와 대조했다. separable의 사전에는 분해가능한이라는 대안도 있으나 인수분해 가능성과 혼동하지 않도록 이 판본의 분리 확대를 유지한다. 가분 위상공간의 의미를 섞지 않는다.

#### KO-ETALE-CHOICE-295

원문 표현: `derivative invertibility and index subset`

선택한 번역: `도함수의 가역성과 첨자 부분집합`

원문의 가역성을 주장하는 환 자체는 그대로 유지한다. 살아남는 인수가 g를 나누지 않는다는 부정과 i>a인 인수의 가역성이라는 두 조건을 뒤집지 않는다.

#### KO-ETALE-CHOICE-296

원문 표현: `unit times derivative`

선택한 번역: `단원과 도함수의 곱`

단위 시간이라는 오역은 체의 최소다항식에 대한 논증을 끊는다. 곱셈을 정확히 표현하고 유한·한 원소 생성·최소다항식 분리성이라는 결론을 모두 남긴다.

#### KO-ETALE-CHOICE-297

원문 표현: `etale at a prime`

선택한 번역: `소아이디얼에서 에탈`

소수나 지역적으로라는 일반어로 바꾸지 않는다. 소아이디얼 밖의 원소를 골라 국소화한다는 존재 조건과 정리의 양방향을 보존한다.


