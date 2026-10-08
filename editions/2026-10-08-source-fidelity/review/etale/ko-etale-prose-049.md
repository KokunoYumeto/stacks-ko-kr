[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-049

`section-quasi-coherent`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1325)

환이 주어진 사이트를 고리 모양의 사이트로 옮긴 오역을 제거한다. 모든 대상에서의 피복 존재, 자유 가군 사상의 여핵, 네 가정, 큰 사이트와 작은 사이트의 구분을 전부 되살린다.

### 공식 원문

```tex
\section{Quasi-coherent sheaves}
\label{section-quasi-coherent}

\noindent
We can apply the descent of modules to study quasi-coherent sheaves.

\begin{proposition}
\label{proposition-quasi-coherent-sheaf-fpqc}
For any quasi-coherent sheaf $\mathcal{F}$ on $S$ the presheaf
$$
\begin{matrix}
\mathcal{F}^a : & \Sch/S & \to & \textit{Ab}\\
& (f: T \to S) & \mapsto & \Gamma(T, f^*\mathcal{F})
\end{matrix}
$$
is an $\mathcal{O}$-module which satisfies the sheaf condition for the
fpqc topology.
\end{proposition}

\begin{proof}
This is proved in
Descent, Lemma \ref{descent-lemma-sheaf-condition-holds}.
We indicate the proof here. As established in
Lemma \ref{lemma-fpqc-sheaves},
it is enough to check the sheaf property
on Zariski coverings and faithfully flat morphisms of affine schemes. The
sheaf property for Zariski coverings is standard scheme theory, since
$\Gamma(U, i^\ast \mathcal{F}) = \mathcal{F}(U)$ when
$i : U \hookrightarrow S$ is an open immersion.

\medskip\noindent
For $\left\{\Spec(B)\to \Spec(A)\right\}$ with $A\to B$ faithfully
flat and
$\mathcal{F}|_{\Spec(A)} = \widetilde{M}$
this corresponds to the fact that
$M = H^0\left((B/A)_\bullet \otimes_A M \right)$, i.e., that
\begin{align*}
0 \to M \to B \otimes_A M \to B \otimes_A B \otimes_A M
\end{align*}
is exact by
Lemma \ref{lemma-descent-modules}.
\end{proof}

\noindent
There is an abstract notion of a quasi-coherent sheaf on a ringed site.
We briefly introduce this here. For more information please consult
Modules on Sites, Section \ref{sites-modules-section-local}.
Let $\mathcal{C}$ be a category, and let $U$ be an object of $\mathcal{C}$.
Then $\mathcal{C}/U$ indicates the category of objects over $U$, see
Categories, Example \ref{categories-example-category-over-X}.
If $\mathcal{C}$ is a site, then $\mathcal{C}/U$ is a site as well, namely
the coverings of $V/U$ are families $\{V_i/U \to V/U\}$ of morphisms
of $\mathcal{C}/U$ with fixed target such that
$\{V_i \to V\}$ is a covering of $\mathcal{C}$. Moreover, given any
sheaf $\mathcal{F}$ on $\mathcal{C}$ the {\it restriction}
$\mathcal{F}|_{\mathcal{C}/U}$ (defined in the obvious manner)
is a sheaf as well. See
Sites, Section \ref{sites-section-localize}
for details.

\begin{definition}
\label{definition-ringed-site}
Let $\mathcal{C}$ be a {\it ringed site}, i.e., a site endowed with a
sheaf of rings $\mathcal{O}$. A sheaf of $\mathcal{O}$-modules $\mathcal{F}$ on
$\mathcal{C}$ is called {\it quasi-coherent} if for all
$U \in \Ob(\mathcal{C})$ there exists a covering
$\{U_i \to U\}_{i\in I}$ of $\mathcal{C}$ such that the restriction
$\mathcal{F}|_{\mathcal{C}/U_i}$ is isomorphic to the cokernel of
an $\mathcal{O}$-linear map of free $\mathcal{O}$-modules
$$
\bigoplus\nolimits_{k \in K} \mathcal{O}|_{\mathcal{C}/U_i}
\longrightarrow
\bigoplus\nolimits_{l \in L} \mathcal{O}|_{\mathcal{C}/U_i}.
$$
The direct sum over $K$ is the sheaf associated to the presheaf
$V \mapsto \bigoplus_{k \in K} \mathcal{O}(V)$ and similarly for the other.
\end{definition}

\noindent
Although it is useful to be able to give a general definition as above
this notion is not well behaved in general.

\begin{remark}
\label{remark-final-object}
In the case where $\mathcal{C}$ has a final object, e.g.\ $S$, it
suffices to check the condition of the definition for
$U = S$ in the above statement. See
Modules on Sites, Lemma \ref{sites-modules-lemma-local-final-object}.
\end{remark}

\begin{theorem}[Meta theorem on quasi-coherent sheaves]
\label{theorem-quasi-coherent}
Let $S$ be a scheme.
Let $\mathcal{C}$ be a site. Assume that
\begin{enumerate}
\item the underlying category $\mathcal{C}$ is a
full subcategory of $\Sch/S$,
\item any Zariski covering of $T \in \Ob(\mathcal{C})$
can be refined by a covering of $\mathcal{C}$,
\item $S/S$ is an object of $\mathcal{C}$,
\item every covering of $\mathcal{C}$ is an fpqc covering of schemes.
\end{enumerate}
Then the presheaf $\mathcal{O}$ is a sheaf on $\mathcal{C}$ and
any quasi-coherent $\mathcal{O}$-module on $(\mathcal{C}, \mathcal{O})$
is of the form $\mathcal{F}^a$ for some quasi-coherent sheaf
$\mathcal{F}$ on $S$.
\end{theorem}

\begin{proof}
After some formal arguments this is exactly Theorem
\ref{theorem-descent-quasi-coherent}. Details omitted. In
Descent, Proposition \ref{descent-proposition-equivalence-quasi-coherent}
we prove a more precise version of the theorem for the
big Zariski, fppf, \'etale, smooth, and syntomic sites of $S$,
as well as the small Zariski and \'etale sites of $S$.
\end{proof}

\noindent
In other words, there is no difference between quasi-coherent
modules on the scheme $S$ and quasi-coherent $\mathcal{O}$-modules
on sites $\mathcal{C}$ as in the theorem. More precise statements
for the big and small sites $(\Sch/S)_{fppf}$, $S_\etale$, etc
can be found in Descent, Sections
\ref{descent-section-quasi-coherent-sheaves},
\ref{descent-section-quasi-coherent-cohomology}, and
\ref{descent-section-quasi-coherent-sheaves-bis}.
In this chapter we will sometimes refer to a
``site as in Theorem \ref{theorem-quasi-coherent}''
in order to conveniently state results which hold in any of those
situations.







```

### 이전 번역

```tex
\section{준연접층}
\label{etale-cohomology-section-quasi-coherent}

\noindent 가군의 하강을 준연접층 연구에 적용할 수 있다.

\begin{proposition}
\label{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc}
누구에게나준연접층 $\mathcal{F}$~에$S$그만큼전층
$$
\begin{matrix}
\mathcal{F}^a : & \Sch/S & \to & \textit{Ab}\\
& (f: T \to S) & \mapsto & \Gamma(T, f^*\mathcal{F})
\end{matrix}
$$
은 층 조건을 만족하는 $\mathcal{O}$-가군이다.
fpqc 위상.
\end{proposition}

\begin{proof}
이는 다음에서 입증되었다.
하강, 보조정리 \ref{descent-lemma-sheaf-condition-holds}.
여기서는 증명을 표시한다. 에 설립된 바와 같이
보조정리 \ref{etale-cohomology-lemma-fpqc-sheaves},
층 성질을 확인하는 것으로 충분한다.
자리스키의 피복 및 충실히 평탄 사상 아핀 스킴. 그만큼
층 성질 Zariski에 대한 피복은 표준 스킴 이론이다.
$\Gamma(U, i^\ast \mathcal{F}) = \mathcal{F}(U)$ 때
$i : U \hookrightarrow S$은 열린 몰입이다.

\medskip\noindent
$\left\{\Spec(B)\to \Spec(A)\right\}$에 대해 $A\to B$를 충실히 사용
평평하고
$\mathcal{F}|_{\Spec(A)} = \widetilde{M}$
이는 다음 사실에 해당한다.
$M = H^0\left((B/A)_\bullet \otimes_A M \right)$ 즉,
\begin{align*}
0 \to M \to B \otimes_A M \to B \otimes_A B \otimes_A M
\end{align*}
에 의해 정확하다
보조정리 \ref{etale-cohomology-lemma-descent-modules}.
\end{proof}

\noindent
고리 모양의 사이트에는 준연접층라는 추상적 개념이 있다.
여기에 대해 간략하게 소개한다. 자세한 내용은 상담해 주세요
가군 사이트, 절 \ref{sites-modules-section-local}.
$\mathcal{C}$를 범주로 두고, $U$를 $\mathcal{C}$의 객체로 둡니다.
그런 다음 $\mathcal{C}/U$는 $U$에 대한 개체의 범주를 나타냅니다.
범주론, 예 \ref{categories-example-category-over-X}.
$\mathcal{C}$가 사이트이면 $\mathcal{C}/U$도 사이트이다.
$V/U$의 피복은 사상의 $\{V_i/U \to V/U\}$ 계열이다.
고정된 목표를 가진 $\mathcal{C}/U$의
$\{V_i \to V\}$은 $\mathcal{C}$의 피복이다. 게다가, 주어진 어떤
층 $\mathcal{F}$ $\mathcal{C}$ {\it 제한}
$\mathcal{F}|_{\mathcal{C}/U}$ (명확한 방식으로 정의됨)
층이기도 한다. 보다
사이트, 절 \ref{sites-section-localize}
자세한 내용은.

\begin{definition}
\label{etale-cohomology-definition-ringed-site}
$\mathcal{C}$를 {\it 고리형 사이트}, 즉 사이트로 지정한다.
환 $\mathcal{O}$의 층. $\mathcal{O}$-가군 $\mathcal{F}$의 층
$\mathcal{C}$는 {\it 준일관성}이라고 한다.
$U \in \Ob(\mathcal{C})$ 피복이 존재한다.
$\{U_i \to U\}_{i\in I}$의 $\mathcal{C}$ 제한은 다음과 같습니다.
$\mathcal{F}|_{\mathcal{C}/U_i}$는 다음의 여핵과 동형이다.
$\mathcal{O}$ 자유 $\mathcal{O}$-가군의 선형 맵
$$
\bigoplus\nolimits_{k \in K} \mathcal{O}|_{\mathcal{C}/U_i}
\longrightarrow
\bigoplus\nolimits_{l \in L} \mathcal{O}|_{\mathcal{C}/U_i}.
$$
$K$에 대한 직합은 전층과 연관된 층이다.
$V \mapsto \bigoplus_{k \in K} \mathcal{O}(V)$ 다른 쪽도 마찬가지이다.
\end{definition}

\noindent 위와 같이 일반적인 정의를 제공할 수 있으면 유용하지만 이 개념은 일반적으로 잘 작동하지 않습니다.

\begin{remark} \label{etale-cohomology-remark-final-object} $\mathcal{C}$에 최종 객체가 있는 경우(예: \ $S$)에 대해 정의의 조건을 확인하면 충분한다. $U = S$ 위의 진술에서. 사이트, 보조정리 \ref{sites-modules-lemma-local-final-object}의 가군을 참조하라. \end{remark}

\begin{theorem}[준연접층]의 메타 정리
\label{etale-cohomology-theorem-quasi-coherent}
$S$를 스킴으로 설정한다.
$\mathcal{C}$를 사이트로 설정한다. 가정
\begin{enumerate}
\item 기본 범주 $\mathcal{C}$는
$\Sch/S$의 전체 하위 카테고리,
\item 임의의 자리스키 피복 의 $T \in \Ob(\mathcal{C})$
$\mathcal{C}$의 피복으로 정제할 수 있다.
\item $S/S$는 $\mathcal{C}$의 객체이다.
\item $\mathcal{C}$의 피복마다 스킴의 fpqc 피복이다.
\end{enumerate}
그런 다음 전층 $\mathcal{O}$는 $\mathcal{C}$의 층이고
임의의 준일관성$\mathcal{O}$-가군~에$(\mathcal{C}, \mathcal{O})$
일부 준연접층의 경우 $\mathcal{F}^a$ 형식이다.
$\mathcal{F}$ - $S$.
\end{theorem}

\begin{proof} 몇 가지 공식적인 주장을 따르면 이는 정확히 정리 \ref{etale-cohomology-theorem-descent-quasi-coherent}이다. 자세한 내용은 생략했다. 강하에서는 명제 \ref{descent-proposition-equivalence-quasi-coherent} $S$의 큰 Zariski, fppf, 에탈, 부드럽고 신토믹한 사이트에 대한 정리의 더 정확한 버전을 증명한다. 사이트 중 $S$. \end{proof}

\noindent 즉, 스킴 $S$의 준 일관성 가군과 사이트의 준 일관성 $\mathcal{O}$-가군 사이에는 차이가 없다. $\mathcal{C}$는 정리와 같습니다. 크고 작은 사이트 $(\Sch/S)_{fppf}$, $S_\etale$ 등에 대한 더 정확한 설명은 강하, 절 \ref{descent-section-quasi-coherent-sheaves}, \ref{descent-section-quasi-coherent-cohomology} 및 \ref{descent-section-quasi-coherent-sheaves-bis}에서 찾을 수 있다. 이 장에서는 어떤 상황에서도 유지되는 결과를 편리하게 기술하기 위해 때때로 정리 \ref{etale-cohomology-theorem-quasi-coherent}''와 같이 ``사이트를 참조할 것이다.







```

### 수정 번역

```tex
\section{준연접층}
\label{etale-cohomology-section-quasi-coherent}

\noindent
가군의 하강을 이용하여 준연접층을 연구할 수 있다.

\begin{proposition}
\label{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc}
$S$ 위의 임의의 준연접층 $\mathcal{F}$에 대해 전층
$$
\begin{matrix}
\mathcal{F}^a : & \Sch/S & \to & \textit{Ab}\\
& (f: T \to S) & \mapsto & \Gamma(T, f^*\mathcal{F})
\end{matrix}
$$
은 fpqc 위상에 대한 층 조건을 만족하는 $\mathcal{O}$-가군이다.
\end{proposition}

\begin{proof}
하강 장의 보조정리 \ref{descent-lemma-sheaf-condition-holds}에 증명이 있다.
여기서는 그 개요를 제시한다. 보조정리 \ref{etale-cohomology-lemma-fpqc-sheaves}에서 보았듯이,
자리스키 피복과 아핀 스킴 사이의 충실하게 평탄한 사상에 대해 층 조건을 확인하면 충분하다.
자리스키 피복에 대한 층 조건은 표준적인 스킴 이론으로부터 따른다.
실제로 $i : U \hookrightarrow S$가 열린 몰입이면
$\Gamma(U, i^\ast \mathcal{F}) = \mathcal{F}(U)$이기 때문이다.

\medskip\noindent
$A\to B$가 충실하게 평탄한 피복 $\left\{\Spec(B)\to \Spec(A)\right\}$에서
$\mathcal{F}|_{\Spec(A)} = \widetilde{M}$인 경우, 층 조건은
$M = H^0\left((B/A)_\bullet \otimes_A M \right)$이라는 사실에 해당한다.
즉, 다음 열의 완전성에 해당하며, 이는 보조정리 \ref{etale-cohomology-lemma-descent-modules}로부터 따른다.
\begin{align*}
0 \to M \to B \otimes_A M \to B \otimes_A B \otimes_A M
\end{align*}
\end{proof}

\noindent
환의 층이 주어진 사이트 위에서도 준연접층의 추상적인 개념을 정의할 수 있다.
여기서는 이를 간단히 소개한다. 더 자세한 내용은 사이트 위의 가군 장의 절
\ref{sites-modules-section-local}을 보라.
$\mathcal{C}$를 범주라 하고 $U$를 $\mathcal{C}$의 대상이라 하자.
그러면 $\mathcal{C}/U$는 $U$ 위의 대상들의 범주를 나타낸다.
범주론 장의 예 \ref{categories-example-category-over-X}를 보라.
$\mathcal{C}$가 사이트이면 $\mathcal{C}/U$도 사이트이다.
즉, $V/U$의 피복은 공역이 같은 $\mathcal{C}/U$의 사상들의 모임
$\{V_i/U \to V/U\}$ 중 $\{V_i \to V\}$가 $\mathcal{C}$의 피복인 것들이다.
또한 $\mathcal{C}$ 위의 임의의 층 $\mathcal{F}$에 대해,
자연스럽게 정의되는 {\it 제한} $\mathcal{F}|_{\mathcal{C}/U}$도 층이다.
자세한 내용은 사이트 장의 절 \ref{sites-section-localize}를 보라.

\begin{definition}
\label{etale-cohomology-definition-ringed-site}
$\mathcal{C}$를 {\it 환의 층이 주어진 사이트}, 즉 환의 층 $\mathcal{O}$를 갖춘 사이트라 하자.
$\mathcal{C}$ 위의 $\mathcal{O}$-가군의 층 $\mathcal{F}$가 다음 조건을 만족하면
{\it 준연접}이라고 한다. 모든 $U \in \Ob(\mathcal{C})$에 대해
$\mathcal{C}$의 피복 $\{U_i \to U\}_{i\in I}$가 존재하여,
제한 $\mathcal{F}|_{\mathcal{C}/U_i}$가 자유 $\mathcal{O}$-가군 사이의
$\mathcal{O}$-선형 사상
$$
\bigoplus\nolimits_{k \in K} \mathcal{O}|_{\mathcal{C}/U_i}
\longrightarrow
\bigoplus\nolimits_{l \in L} \mathcal{O}|_{\mathcal{C}/U_i}.
$$
의 여핵과 동형이다.
$K$에 대한 직합은 전층 $V \mapsto \bigoplus_{k \in K} \mathcal{O}(V)$에 대응하는 층이며,
다른 직합도 마찬가지이다.
\end{definition}

\noindent
위와 같은 일반적인 정의를 할 수 있다는 것은 유용하지만,
이 개념은 일반적으로 좋은 성질을 갖지는 않는다.

\begin{remark}
\label{etale-cohomology-remark-final-object}
$\mathcal{C}$가 끝 대상, 예를 들어 $S$를 갖는 경우에는
위 정의의 조건을 $U = S$에 대해서만 확인하면 충분하다.
사이트 위의 가군 장의 보조정리 \ref{sites-modules-lemma-local-final-object}를 보라.
\end{remark}

\begin{theorem}[준연접층에 관한 메타 정리]
\label{etale-cohomology-theorem-quasi-coherent}
$S$를 스킴이라 하고 $\mathcal{C}$를 사이트라 하자.
다음을 가정한다.
\begin{enumerate}
\item 기저 범주 $\mathcal{C}$는 $\Sch/S$의 충만 부분범주이다.
\item $T \in \Ob(\mathcal{C})$의 모든 자리스키 피복은
$\mathcal{C}$의 피복으로 세분할 수 있다.
\item $S/S$는 $\mathcal{C}$의 대상이다.
\item $\mathcal{C}$의 모든 피복은 스킴의 fpqc 피복이다.
\end{enumerate}
그러면 전층 $\mathcal{O}$는 $\mathcal{C}$ 위의 층이고,
$(\mathcal{C}, \mathcal{O})$ 위의 모든 준연접 $\mathcal{O}$-가군은
$S$ 위의 어떤 준연접층 $\mathcal{F}$에 대한 $\mathcal{F}^a$ 꼴이다.
\end{theorem}

\begin{proof}
몇 가지 형식적인 논증을 거치면 이는 바로 정리 \ref{etale-cohomology-theorem-descent-quasi-coherent}이다.
자세한 내용은 생략한다. 하강 장의 명제 \ref{descent-proposition-equivalence-quasi-coherent}에서는
$S$의 큰 자리스키, fppf, 에탈, 매끄러운, 신토믹 사이트와
$S$의 작은 자리스키 및 에탈 사이트에 대해 이 정리의 더 정확한 형태를 증명한다.
\end{proof}

\noindent
다시 말해, 스킴 $S$ 위의 준연접 가군과 정리의 조건을 만족하는 사이트
$\mathcal{C}$ 위의 준연접 $\mathcal{O}$-가군 사이에는 차이가 없다.
큰 사이트와 작은 사이트 $(\Sch/S)_{fppf}$, $S_\etale$ 등에 관한 더 정확한 진술은
하강 장의 절 \ref{descent-section-quasi-coherent-sheaves},
\ref{descent-section-quasi-coherent-cohomology},
\ref{descent-section-quasi-coherent-sheaves-bis}에 있다.
이 장에서는 이러한 모든 경우에 성립하는 결과를 편리하게 서술하기 위해
때때로 ``정리 \ref{etale-cohomology-theorem-quasi-coherent}에서와 같은 사이트''라는 표현을 사용한다.


```

### 원문의 표기와 구별할 사항

- 명제의 전층 표시에서 공식 원문은 Sch/S에 반대범주 표시를 붙이지 않는다. 이 수식은 고치지 않으며, 원문의 별도 검토 사항으로 남긴다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-203

원문 표현: `quasi-coherent sheaf on a scheme`

선택한 번역: `스킴 위의 준연접층`

누구에게나라는 인간 대상 표현을 제거한다. 임의의 층에 대한 전칭과 전층의 fpqc 층 조건을 보존한다.

#### KO-ETALE-CHOICE-204

원문 표현: `fpqc sheaf proof`

선택한 번역: `자리스키 및 충실 평탄 아핀 피복의 층 조건`

원문의 두 검사와 M의 0차 코호몰로지 계산을 모두 유지한다. 완전열은 바이트 그대로 보존하며 ref의 순서도 유지한다.

#### KO-ETALE-CHOICE-205

원문 표현: `ringed site`

선택한 번역: `환의 층이 주어진 사이트`

고리 모양이라는 공간적 뜻을 제거한다. 짧은 용어의 외부 전거를 확보하지 못했으므로, 원문이 즉시 주는 정의 자체를 한국어로 풀어 쓴다. 이 표현은 정의적 설명이며 별도의 정리를 추가하지 않는다.

#### KO-ETALE-CHOICE-206

원문 표현: `localized site / restriction`

선택한 번역: `국소화한 사이트 / 제한`

C/U의 피복이 원래 C의 피복으로 주어진다는 조건과 층의 제한이 다시 층이라는 사실을 문장으로 복원한다. 범주와 그 대상의 관계를 바꾸지 않는다.

#### KO-ETALE-CHOICE-207

원문 표현: `for every object there exists a cover / cokernel`

선택한 번역: `모든 대상에 대해 피복이 존재 / 여핵`

준연접성의 양화, 제한된 자유 가군들 사이의 선형 사상, 직합이 층화라는 의미를 전부 유지한다. 소실된 모든이라는 조건을 복원한다.

#### KO-ETALE-CHOICE-208

원문 표현: `final object`

선택한 번역: `끝 대상`

대상의 최종 버전이 아니라 terminal object이다. S에서만 검사하면 충분하다는 원문 결론과 참조를 유지한다.

#### KO-ETALE-CHOICE-209

원문 표현: `meta theorem / full subcategory / refinement`

선택한 번역: `메타 정리 / 충만 부분범주 / 세분`

깨진 정리 제목 괄호를 고친다. 네 개의 가정을 합치지 않으며, 자리스키 피복에서 C의 피복으로 가는 세분 방향을 보존한다.

#### KO-ETALE-CHOICE-210

원문 표현: `big and small sites`

선택한 번역: `큰 사이트와 작은 사이트`

공개 번역에서 사라진 작은 자리스키·에탈 사이트를 되살린다. 큰 사이트에 해당하는 다섯 위상과 작은 사이트의 두 위상을 구별한다.

#### KO-ETALE-CHOICE-211

원문 표현: `site as in the theorem`

선택한 번역: `정리에서와 같은 사이트`

최종 문장은 어떤 사이트에서도 성립한다는 뜻이 아니다. 정리의 가정을 만족하는 사이트들의 상황에 대한 말임을 명시한다.


