[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-064

`section-points-topologies`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3798)

점의 존재와 일부 점의 명시적 구성, 보수적 족이 되지 않는다는 부정, 국소 대수의 분할 조건과 역방향을 모두 복원한다.

### 공식 원문

```tex
\section{Points in other topologies}
\label{section-points-topologies}

\noindent
In this section we briefly discuss the existence of points for some
sites other than the \'etale site of a scheme. We refer to
Sites, Section \ref{sites-section-sites-enough-points}
and
Topologies, Section \ref{topologies-section-procedure} ff
for the terminology used in this section.
All of the geometric sites have enough points.

\begin{lemma}
\label{lemma-points-fppf}
Let $S$ be a scheme. All of the following sites have enough points
$S_{affine, Zar}$, $S_{Zar}$, $S_{affine, \etale}$, $S_\etale$,
$(\Sch/S)_{Zar}$, $(\textit{Aff}/S)_{Zar}$,
$(\Sch/S)_\etale$, $(\textit{Aff}/S)_\etale$,
$(\Sch/S)_{smooth}$, $(\textit{Aff}/S)_{smooth}$,
$(\Sch/S)_{syntomic}$, $(\textit{Aff}/S)_{syntomic}$,
$(\Sch/S)_{fppf}$, and $(\textit{Aff}/S)_{fppf}$.
\end{lemma}

\begin{proof}
For each of the big sites the associated topos is equivalent to the
topos defined by the site $(\textit{Aff}/S)_\tau$, see
Topologies, Lemmas \ref{topologies-lemma-affine-big-site-Zariski},
\ref{topologies-lemma-affine-big-site-etale},
\ref{topologies-lemma-affine-big-site-smooth},
\ref{topologies-lemma-affine-big-site-syntomic}, and
\ref{topologies-lemma-affine-big-site-fppf}.
The result for the sites $(\textit{Aff}/S)_\tau$ follows immediately
from Deligne's result
Sites, Lemma \ref{sites-lemma-criterion-points}.

\medskip\noindent
The result for $S_{Zar}$ is clear. The result for $S_{affine, Zar}$
follows from Deligne's result. The result for $S_\etale$
either follows from (the proof of)
Theorem \ref{theorem-exactness-stalks}
or from Topologies, Lemma \ref{topologies-lemma-alternative}
and Deligne's result applied to $S_{affine, \etale}$.
\end{proof}

\noindent
The lemma above guarantees the existence of points, but it doesn't
tell us what these points look like. We can explicitly construct
{\it some} points as follows.
Suppose $\overline{s} : \Spec(k) \to S$ is a geometric
point with $k$ algebraically closed. Consider the functor
$$
u : (\Sch/S)_{fppf} \longrightarrow \textit{Sets},
\quad
u(U) = U(k) = \Mor_S(\Spec(k), U).
$$
Note that $U \mapsto U(k)$ commutes with finite limits as
$S(k) = \{\overline{s}\}$ and
$(U_1 \times_U U_2)(k) = U_1(k) \times_{U(k)} U_2(k)$.
Moreover, if $\{U_i \to U\}$ is an fppf covering, then
$\coprod U_i(k) \to U(k)$ is surjective.
By
Sites, Proposition \ref{sites-proposition-point-limits}
we see that $u$ defines a point $p$ of $(\Sch/S)_{fppf}$ with
stalks
$$
\mathcal{F}_p = \colim_{(U, x)} \mathcal{F}(U)
$$
where the colimit is over pairs $U \to S$, $x \in U(k)$ as usual.
But... this category has an initial object, namely
$(\Spec(k), \text{id})$, hence we see that
$$
\mathcal{F}_p = \mathcal{F}(\Spec(k))
$$
which isn't terribly interesting! In fact, in general these points won't
form a conservative family of points. A more interesting type of point
is described in the following remark.

\begin{remark}
\label{remark-points-fppf-site}
\begin{reference}
This is discussed in \cite{Schroeer}.
\end{reference}
Let $S = \Spec(A)$ be an affine scheme. Let $(p, u)$ be a point of
the site $(\textit{Aff}/S)_{fppf}$, see
Sites, Sections \ref{sites-section-points} and
\ref{sites-section-construct-points}. Let $B = \mathcal{O}_p$ be the stalk
of the structure sheaf at the point $p$. Recall that
$$
B = \colim_{(U, x)} \mathcal{O}(U) =
\colim_{(\Spec(C), x_C)} C
$$
where $x_C \in u(\Spec(C))$. It can happen that
$\Spec(B)$ is an object of $(\textit{Aff}/S)_{fppf}$
and that there is an element $x_B \in u(\Spec(B))$ mapping to
the compatible system $x_C$. In this case the system of neighbourhoods
has an initial object and it follows that
$\mathcal{F}_p = \mathcal{F}(\Spec(B))$ for any sheaf $\mathcal{F}$
on $(\textit{Aff}/S)_{fppf}$. It is straightforward
to see that if $\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$ defines a point
of $\Sh((\textit{Aff}/S)_{fppf})$, then
$B$ has to be a local $A$-algebra such that for every faithfully flat,
finitely presented ring map $B \to B'$ there is a section $B' \to B$.
Conversely, for any such $A$-algebra $B$ the functor
$\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$ is the stalk functor
of a point. Details omitted. It is not clear what a general point of the
site $(\textit{Aff}/S)_{fppf}$ looks like.
\end{remark}












```

### 이전 번역

```tex
\section{다른 위상의 점} \label{etale-cohomology-section-points-topologies}

\noindent 이 절에서는 스킴의 에탈 사이트 이외의 일부 사이트에 대한 포인트의 존재에 대해 간략하게 논의한다. 본 절에 사용된 용어는 사이트, 절 \ref{sites-section-sites-enough-points} 및 위상, 절 \ref{topologies-section-procedure} ff를 참조한다. 모든 기하학 사이트에는 충분한 점이 있다.

\begin{lemma}
\label{etale-cohomology-lemma-points-fppf}
$S$를 스킴으로 설정한다. 다음 사이트 모두 점수가 충분한다.
$S_{affine, Zar}$, $S_{Zar}$, $S_{affine, \etale}$, $S_\etale$,
$(\Sch/S)_{Zar}$, $(\textit{Aff}/S)_{Zar}$,
$(\Sch/S)_\etale$, $(\textit{Aff}/S)_\etale$,
$(\Sch/S)_{smooth}$, $(\textit{Aff}/S)_{smooth}$,
$(\Sch/S)_{syntomic}$, $(\textit{Aff}/S)_{syntomic}$,
$(\Sch/S)_{fppf}$ 및 $(\textit{Aff}/S)_{fppf}$.
\end{lemma}

\begin{proof} 각각의 큰 사이트에 대해 연관된 토포스는 사이트 $(\textit{Aff}/S)_\tau$에 의해 정의된 토포스와 동일한다. 위상, 기본 정리 \ref{topologies-lemma-affine-big-site-Zariski}를 참조하라. \ref{topologies-lemma-affine-big-site-etale}, \ref{topologies-lemma-affine-big-site-smooth}, \ref{topologies-lemma-affine-big-site-syntomic}, 그리고 \ref{topologies-lemma-affine-big-site-fppf}. 사이트 $(\textit{Aff}/S)_\tau$에 대한 결과는 Deligne의 결과 사이트, 보조정리 \ref{sites-lemma-criterion-points}에서 바로 이어집니다.

\medskip\noindent $S_{Zar}$에 대한 결과는 명확한다. $S_{affine, Zar}$에 대한 결과는 Deligne의 결과를 따릅니다. $S_\etale$에 대한 결과는 증명 의) 정리 \ref{etale-cohomology-theorem-exactness-stalks} 또는 위상에서 보조정리 \ref{topologies-lemma-alternative} 및 Deligne의 결과가 $S_{affine, \etale}$에 적용되었다. \end{proof}

\noindent
위의 보조정리는 포인트의 존재를 보장하지만 그렇지 않습니다.
이 점이 어떻게 생겼는지 알려주세요. 우리는 명시적으로 구성할 수 있다.
{\it 일부} 점은 다음과 같습니다.
$\overline{s} : \Spec(k) \to S$가 기하학이라고 가정한다.
$k$ 대수적으로 닫힌 점. 함자를 고려해보세요.
$$
u : (\Sch/S)_{fppf} \longrightarrow \textit{Sets},
\quad
u(U) = U(k) = \Mor_S(\Spec(k), U).
$$
$U \mapsto U(k)$는 다음과 같이 유한 극한으로 통근한다.
$S(k) = \{\overline{s}\}$ 그리고
$(U_1 \times_U U_2)(k) = U_1(k) \times_{U(k)} U_2(k)$.
게다가, $\{U_i \to U\}$가 fppf 피복라면,
$\coprod U_i(k) \to U(k)$는 전사이다.
에 의해
사이트, 명제 \ref{sites-proposition-point-limits}
우리는 그것을 본다$u$점을 정의합니다$p$~의$(\Sch/S)_{fppf}$~와 함께
줄기들
$$
\mathcal{F}_p = \colim_{(U, x)} \mathcal{F}(U)
$$
여기서 여극한은 평소와 같이 $U \to S$, $x \in U(k)$ 쌍 위에 있다.
하지만... 이 범주에는 초기 개체가 있다.
$(\Spec(k), \text{id})$, 따라서 우리는
$$
\mathcal{F}_p = \mathcal{F}(\Spec(k))
$$
별로 흥미롭지 않아요! 실제로 일반적으로 이러한 점은 그렇지 않습니다.
보수적인 포인트군을 형성한다. 좀 더 흥미로운 유형의 포인트
다음 비고에 설명되어 있다.

\begin{remark}
\label{etale-cohomology-remark-points-fppf-site}
\begin{reference}
이에 대해서는 \cite{Schroeer}에서 논의된다.
\end{reference}
$S = \Spec(A)$를 아핀 스킴으로 설정한다. $(p, u)$를 포인트로 삼자
사이트 $(\textit{Aff}/S)_{fppf}$, 참조
사이트, 절 \ref{sites-section-points} 및
\ref{sites-section-construct-points}. $B = \mathcal{O}_p$를 줄기로 설정한다.
$p$ 지점에서 구조층의 그것을 기억해
$$
B = \colim_{(U, x)} \mathcal{O}(U) =
\colim_{(\Spec(C), x_C)} C
$$
여기서 $x_C \in u(\Spec(C))$. 그런 일이 일어날 수 있어요
$\Spec(B)$는 $(\textit{Aff}/S)_{fppf}$의 객체이다.
그리고 다음에 매핑되는 요소 $x_B \in u(\Spec(B))$가 있다.
호환 시스템 $x_C$. 이 경우 이웃 시스템은
초기 객체가 있으며 다음과 같습니다.
$\mathcal{F}_p = \mathcal{F}(\Spec(B))$ 모든 층 $\mathcal{F}$에 대해
$(\textit{Aff}/S)_{fppf}$에 있다. 그것은 간단하다
$\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$가 점을 정의하는지 확인하려면
$\Sh((\textit{Aff}/S)_{fppf})$의 다음
$B$는 모든 충실히 평탄에 대해 로컬 $A$ 대수여야 한다.
유한하게 제시된 환 지도 $B \to B'$ 절 $B' \to B$가 있다.
반대로, $A$-대수 $B$의 경우 함자
$\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$는 줄기 함자이다.
한 점. 자세한 내용은 생략했다. 일반적인 내용이 무엇인지는 명확하지 않습니다.
사이트 $(\textit{Aff}/S)_{fppf}$ 처럼 보이다.
\end{remark}












```

### 수정 번역

```tex
\section{다른 위상의 점}
\label{etale-cohomology-section-points-topologies}

\noindent
이 절에서는 스킴의 에탈 사이트 이외의 몇 가지 사이트에서 점이 존재하는지를 간단히 논의한다.
여기서 사용하는 용어는 사이트 장의 절 \ref{sites-section-sites-enough-points}와
위상 장의 절 \ref{topologies-section-procedure} 및 그 뒤의 절들을 보라.
모든 기하적 사이트는 충분한 점을 갖는다.

\begin{lemma}
\label{etale-cohomology-lemma-points-fppf}
$S$를 스킴이라 하자. 다음 사이트들은 모두 충분한 점을 갖는다.
$S_{affine, Zar}$, $S_{Zar}$, $S_{affine, \etale}$, $S_\etale$,
$(\Sch/S)_{Zar}$, $(\textit{Aff}/S)_{Zar}$,
$(\Sch/S)_\etale$, $(\textit{Aff}/S)_\etale$,
$(\Sch/S)_{smooth}$, $(\textit{Aff}/S)_{smooth}$,
$(\Sch/S)_{syntomic}$, $(\textit{Aff}/S)_{syntomic}$,
$(\Sch/S)_{fppf}$ 및 $(\textit{Aff}/S)_{fppf}$.
\end{lemma}

\begin{proof}
각 큰 사이트에 대응하는 토포스는 사이트 $(\textit{Aff}/S)_\tau$로 정의되는 토포스와 동치이다.
위상 장의 보조정리 \ref{topologies-lemma-affine-big-site-Zariski},
\ref{topologies-lemma-affine-big-site-etale}, \ref{topologies-lemma-affine-big-site-smooth},
\ref{topologies-lemma-affine-big-site-syntomic}, \ref{topologies-lemma-affine-big-site-fppf}를 보라.
사이트 $(\textit{Aff}/S)_\tau$에 대한 결과는 들리뉴의 결과인
사이트 장의 보조정리 \ref{sites-lemma-criterion-points}에서 바로 따른다.

\medskip\noindent
$S_{Zar}$에 대한 결과는 명백하다. $S_{affine, Zar}$에 대한 결과는 들리뉴의 결과에서 따른다.
$S_\etale$에 대한 결과는 정리 \ref{etale-cohomology-theorem-exactness-stalks}(의 증명)에서 따르거나,
위상 장의 보조정리 \ref{topologies-lemma-alternative}와 $S_{affine, \etale}$에 적용한 들리뉴의 결과에서 따른다.
\end{proof}

\noindent
위 보조정리는 점의 존재를 보장하지만, 그 점들이 구체적으로 어떤 것인지는 알려 주지 않는다.
다음과 같이 {\it 일부} 점을 명시적으로 구성할 수 있다.
$\overline{s} : \Spec(k) \to S$를 $k$가 대수적으로 닫힌 기하점이라 하자.
다음 함자를 생각하자.
$$
u : (\Sch/S)_{fppf} \longrightarrow \textit{Sets},
\quad
u(U) = U(k) = \Mor_S(\Spec(k), U).
$$
$S(k) = \{\overline{s}\}$이고 $(U_1 \times_U U_2)(k) = U_1(k) \times_{U(k)} U_2(k)$이므로
$U \mapsto U(k)$는 유한 극한과 가환한다.
또한 $\{U_i \to U\}$가 fppf 피복이면 $\coprod U_i(k) \to U(k)$는 전사이다.
사이트 장의 명제 \ref{sites-proposition-point-limits}에 의해 $u$는 $(\Sch/S)_{fppf}$의 점 $p$를 정의하며,
그 줄기는 다음과 같다.
$$
\mathcal{F}_p = \colim_{(U, x)} \mathcal{F}(U)
$$
여기서 여극한은 평소와 같이 쌍 $U \to S$, $x \in U(k)$를 따라 취한다.
그런데 이 범주에는 시초 대상 $(\Spec(k), \text{id})$가 있으므로 다음을 얻는다.
$$
\mathcal{F}_p = \mathcal{F}(\Spec(k))
$$
이는 그다지 흥미로운 예가 아니다! 실제로 이 점들은 일반적으로 보수적인 점들의 족을 이루지 않는다.
더 흥미로운 종류의 점을 다음 비고에서 설명한다.

\begin{remark}
\label{etale-cohomology-remark-points-fppf-site}
\begin{reference}
이에 대해서는 \cite{Schroeer}에서 논의한다.
\end{reference}
$S = \Spec(A)$를 아핀 스킴이라 하고, $(p, u)$를 사이트 $(\textit{Aff}/S)_{fppf}$의 점이라 하자.
사이트 장의 절 \ref{sites-section-points}와 \ref{sites-section-construct-points}를 보라.
$B = \mathcal{O}_p$를 점 $p$에서의 구조층의 줄기라 하자. 다음을 상기하자.
$$
B = \colim_{(U, x)} \mathcal{O}(U) =
\colim_{(\Spec(C), x_C)} C
$$
여기서 $x_C \in u(\Spec(C))$이다.
$\Spec(B)$가 $(\textit{Aff}/S)_{fppf}$의 대상이고, 호환되는 원소계 $x_C$로 보내지는 원소
$x_B \in u(\Spec(B))$가 존재하는 경우가 있을 수 있다.
이 경우 근방계에는 시초 대상이 있으며, $(\textit{Aff}/S)_{fppf}$ 위의 임의의 층 $\mathcal{F}$에 대해
$\mathcal{F}_p = \mathcal{F}(\Spec(B))$가 성립한다.
$\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$가 $\Sh((\textit{Aff}/S)_{fppf})$의 점을 정의하면,
$B$는 다음 조건을 만족하는 국소 $A$-대수여야 함을 쉽게 알 수 있다.
모든 충실 평탄하고 유한 표시인 환 사상 $B \to B'$에 대해 절단 $B' \to B$가 존재한다.
반대로 이러한 $A$-대수 $B$에 대해서는 함자 $\mathcal{F} \mapsto \mathcal{F}(\Spec(B))$가 한 점의 줄기 함자이다.
자세한 내용은 생략한다. 사이트 $(\textit{Aff}/S)_{fppf}$의 일반적인 점이 어떤 것인지는 명확하지 않다.
\end{remark}












```

### 원문의 표기와 구별할 사항

- 원문의 마지막 문장은 일반적인 fppf 사이트의 점이 명확하지 않다고 말한다. 이를 최신 연구의 현황으로 갱신하지 않고 고정 원문의 진술로 보존한다.
- 국소 A-대수에 대한 분할 조건의 양방향 확인은 원문처럼 생략한다. 점의 존재만으로 보수적인 족이 된다고 강화하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-363

원문 표현: `ff`

선택한 번역: `그 뒤의 절들`

참조 뒤의 ff는 명칭 일부가 아니라 뒤따르는 절들을 뜻한다. 삭제하거나 영어 약어로 방치하지 않는다.

이전 표현과의 비교: `ff를 참조`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 원문 참조 범위를 그대로 설명한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-364

원문 표현: `is equivalent to`

선택한 번역: `동치이다`

두 사이트의 토포스가 문자 그대로 동일하다는 강화 대신 범주적 동치를 옮긴다.

이전 표현과의 비교: `동일한다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 원문 등가의 종류를 보존한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-365

원문 표현: `All of the following sites`

선택한 번역: `다음 사이트들은 모두`

나열된 열네 사이트를 빠짐없이 유지한다. 일부는 작은 사이트이고 일부는 큰 사이트임을 임의로 통합하지 않는다.

이전 표현과의 비교: `점수가 충분한다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 첨자 목록과 증명의 두 부분을 함께 확인했다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-366

원문 표현: `the existence of points`

선택한 번역: `점의 존재`

존재 정리와 구체적 점의 기술은 다른 문제이다. 일부 점만 구성한다고 한 강조를 유지한다.

이전 표현과의 비교: `포인트군`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 정의와 논증에 근거한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-367

원문 표현: `commutes with finite limits`

선택한 번역: `유한 극한과 가환한다`

유한 극한과 피복의 전사성이라는 점의 조건을 각각 보존한다.

이전 표현과의 비교: `유한 극한으로 통근한다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: KMS 가환그림의 제한된 어휘 근거와 원문 함자 조건을 사용한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-368

원문 표현: `an initial object`

선택한 번역: `시초 대상`

첨자 범주의 시초 대상 때문에 줄기가 그 대상에서의 값으로 계산된다는 논증을 보존한다. 극한과 여극한을 혼동해 종말 대상으로 바꾸지 않는다.

이전 표현과의 비교: `초기 개체`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 독립적인 한국어 학술 용례는 이번 단계에서 확보하지 못했으며 원문 정의와 함자의 반변 방향을 기준으로 선택했다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-369

원문 표현: `won't form a conservative family`

선택한 번역: `보수적인 점들의 족을 이루지 않는다`

충분한 점이 존재한다는 사실과 지금 구성한 족이 보수적이지 않다는 사실을 구별한다. 원문의 부정을 온전한 문장으로 만든다.

이전 표현과의 비교: `일반적으로 이러한 점은 그렇지 않습니다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 앞서 읽은 sites.tex의 보수적 족 정의를 적용한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-370

원문 표현: `compatible system`

선택한 번역: `호환되는 원소계`

x_B가 각 x_C로 보내지는 호환성을 잃지 않게 옮긴다. 임의의 원소가 항상 존재한다고 강화하지 않는다.

이전 표현과의 비교: `호환 시스템`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 존재 가능성을 말하는 조건문을 유지한다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-371

원문 표현: `local $A$-algebra`

선택한 번역: `국소 $A$-대수`

로컬을 국소로 옮기고, 모든 충실 평탄 유한 표시 사상에 대한 절단 존재 조건을 분리하여 읽기 쉽게 한다.

이전 표현과의 비교: `로컬 대수와 끊긴 환 지도`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 유한 표시를 유한형으로 약화하지 않는다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.

#### KO-ETALE-CHOICE-372

원문 표현: `Conversely`

선택한 번역: `반대로`

조건의 필요성만 남기지 않고 충분성도 보존한다. 생략된 세부 증명과 일반적인 점에 대한 마지막 유보도 그대로 둔다.

이전 표현과의 비교: `일반적인 내용이 무엇인지`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH19_CONSULTED_CANON.json)

근거의 한계: 고정 원문의 역사적 진술이며 현재 학문 상태의 주장이 아니다.

원문에 근거한 편집 판단이며 보정된 확률이나 인간 검수 결과가 아니다.


