[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-005

`lemma-locally-constant-on-connected-geom-unibranch`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L10200)

보편 위상동형사상과 동형사상을 구별하고, 연속 전사·일반점·줄기·자명한 관성 작용·인수분해의 흐름을 복원한다. finite module은 이 문맥에서 유한 생성 가군이며 바탕 집합의 유한성과 다르다. 원문이 N_i를 도입하고 곧 H_i를 쓰는 불일치는 원문 충실성 때문에 그대로 두고 아래에서 분리해 지적한다.

### 공식 원문

```tex
\label{lemma-locally-constant-on-connected-geom-unibranch}
Let $X$ be an irreducible, geometrically unibranch scheme.
Let $\overline{x}$ be a geometric point of $X$.
Let $\Lambda$ be a ring. There is an equivalence of categories
$$
\left\{
\begin{matrix}
\text{finite type, locally constant}\\
\text{sheaves of }\Lambda\text{-modules on }X_\etale
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{finite }\Lambda\text{-modules }M\text{ endowed}\\
\text{with a continuous }\pi_1(X, \overline{x})\text{-action}
\end{matrix}
\right\}
$$
\end{lemma}

\begin{proof}
The proof given in Lemma \ref{lemma-locally-constant-on-connected}
does not work as a finite $\Lambda$-module $M$ may not have a finite
underlying set.

\medskip\noindent
Let $\nu : X^\nu \to X$ be the normalization morphism. By Morphisms, Lemma
\ref{morphisms-lemma-normalization-geom-unibranch-univ-homeo}
this is a universal homeomorphism. By
Fundamental Groups, Proposition \ref{pione-proposition-universal-homeomorphism}
this induces an isomorphism
$\pi_1(X^\nu, \overline{x}) \to \pi_1(X, \overline{x})$
and by Theorem \ref{theorem-topological-invariance} we get
an equivalence of category between finite type, locally constant
$\Lambda$-modules on $X_\etale$ and on $X^\nu_\etale$.
This reduces us to the case where $X$ is an integral normal scheme.

\medskip\noindent
Assume $X$ is an integral normal scheme. Let $\eta \in X$ be the generic point.
Let $\overline{\eta}$ be a geometric point lying over $\eta$.
By Fundamental Groups, Proposition \ref{pione-proposition-normal}
have a continuous surjection
$$
\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta)) = \pi_1(\eta, \overline{\eta})
\longrightarrow
\pi_1(X, \overline{\eta})
$$
whose kernel is described in Fundamental Groups, Lemma
\ref{pione-lemma-normal-pione-quotient-inertia}.
Let $\mathcal{F}$ be a finite type, locally constant sheaf of $\Lambda$-modules
on $X_\etale$. Let $M = \mathcal{F}_{\overline{\eta}}$
be the stalk of $\mathcal{F}$ at $\overline{\eta}$.
We obtain a continuous action of $\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta))$
on $M$ by Section \ref{section-galois-action-stalks}.
Our goal is to show that this action factors through the
displayed surjection.
Since $\mathcal{F}$ is of finite type, $M$ is a finite $\Lambda$-module.
Since $\mathcal{F}$ is locally constant, for every $x \in X$
the restriction of $\mathcal{F}$ to $\Spec(\mathcal{O}_{X, x}^{sh})$
is constant. Hence the action of $\text{Gal}(K^{sep}/K_x^{sh})$
(with notation as in Fundamental Groups, Lemma
\ref{pione-lemma-normal-pione-quotient-inertia})
on $M$ is trivial. We conclude we have the factorization as desired.

\medskip\noindent
On the other hand, suppose we have a finite $\Lambda$-module $M$
with a continuous action of $\pi_1(X, \overline{\eta})$.
We are going to construct an $\mathcal{F}$ such that
$M \cong \mathcal{F}_{\overline{\eta}}$ as
$\Lambda[\pi_1(X, \overline{\eta})]$-modules.
Choose generators $m_1, \ldots, m_r \in M$.
Since the action of $\pi_1(X, \overline{\eta})$ on $M$ is
continuous, for each $i$ there exists an open subgroup
$N_i$ of the profinite group $\pi_1(X, \overline{\eta})$
such that every $\gamma \in H_i$ fixes $m_i$. We conclude that
every element of the open subgroup $H = \bigcap_{i = 1, \ldots, r} H_i$
fixes every element of $M$. After shrinking $H$ we may assume $H$
is an open normal subgroup of $\pi_1(X, \overline{\eta})$.
Set $G = \pi_1(X, \overline{\eta})/H$. Let $f : Y \to X$ be the
corresponding Galois finite \'etale $G$-cover.
We can view $f_*\underline{\mathbf{Z}}$ as a sheaf of
$\mathbf{Z}[G]$-modules on $X_\etale$. Then we just take
$$
\mathcal{F} =
f_*\underline{\mathbf{Z}} \otimes_{\underline{\mathbf{Z}[G]}} \underline{M}
$$
We leave it to the reader to compute
$\mathcal{F}_{\overline{\eta}}$.
We also omit the verification that this construction
is the inverse to the construction in the previous paragraph.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-locally-constant-on-connected-geom-unibranch} $X$를 기약, 기하학적으로 단일 가지 스킴라고 가정한다. $\overline{x}$를 $X$의 기하점으로 설정한다. $\Lambda$를 환으로 설정한다. 범주의 동치 $$
\left\{
\begin{matrix}
\text{유한형 국소상수인}\\
\Lambda\text{-가군층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 생성 }\Lambda\text{-가군 }M\text{이고 연속적인}\\
\pi_1(X, \overline{x})\text{-작용을 갖는 것}
\end{matrix}
\right\}
$$ \end{lemma}가 있다.

\begin{proof} 보조정리 \ref{etale-cohomology-lemma-locally-constant-on-connected}에 제공된 증명은 유한 $\Lambda$-가군 $M$가 유한 기본 집합으로 작동하지 않을 수 있다.

\medskip\noindent $\nu : X^\nu \to X$를 정규화 사상으로 둡니다. 사상, 보조정리 \ref{morphisms-lemma-normalization-geom-unibranch-univ-homeo}에 의해 이것은 보편적인 동형이다. 기본 그룹에 따라 명제 \ref{pione-proposition-universal-homeomorphism} 이는 동형사상 $\pi_1(X^\nu, \overline{x}) \to \pi_1(X, \overline{x})$를 유도하고 정리 \ref{etale-cohomology-theorem-topological-invariance}에 의해 유한 유형, 로컬 상수 사이에서 범주의 동등성을 얻습니다. $\Lambda$-가군 $X_\etale$ 및 $X^\nu_\etale$에 있다. 이는 $X$가 정역 정규 스킴인 경우로 축소된다.

\medskip\noindent
$X$는 정역 정규 스킴라고 가정한다. $\eta \in X$를 일반적인 지점으로 둡니다.
$\overline{\eta}$는 $\eta$ 위에 놓여 있는 기하점라고 가정한다.
기본 그룹별, 명제 \ref{pione-proposition-normal}
계속해서 추측을 하다
$$
\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta)) = \pi_1(\eta, \overline{\eta})
\longrightarrow
\pi_1(X, \overline{\eta})
$$
핵은 기본 그룹, 보조정리에 설명되어 있다.
\ref{pione-lemma-normal-pione-quotient-inertia}.
$\mathcal{F}$를 유한 유형으로 두고, $\Lambda$-가군의 국소상수층
$X_\etale$에 있다. $M = \mathcal{F}_{\overline{\eta}}$
될줄기~의$\mathcal{F}$~에$\overline{\eta}$.
$\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta))$의 연속 동작을 얻습니다.
$M$에 의해 절 \ref{etale-cohomology-section-galois-action-stalks}에 의해.
우리의 목표는 이러한 행동이 다음을 통해 영향을 미친다는 것을 보여주는 것이다.
표시되는 추측.
$\mathcal{F}$는 유한 유형이므로 $M$는 유한 $\Lambda$-가군이다.
$\mathcal{F}$는 지역적으로 일정하므로 모든 $x \in X$에 대해
$\mathcal{F}$를 $\Spec(\mathcal{O}_{X, x}^{sh})$로 제한
일정한다. 따라서 $\text{Gal}(K^{sep}/K_x^{sh})$의 동작은 다음과 같습니다.
(기본 그룹과 같은 표기법 사용, 보조정리
\ref{pione-lemma-normal-pione-quotient-inertia})
$M$에서는 사소한 일이다. 우리는 원하는 대로 인수분해를 했다고 결론을 내렸습니다.

\medskip\noindent
반면에 유한 $\Lambda$-가군 $M$
$\pi_1(X, \overline{\eta})$의 연속 동작으로.
우리는 $\mathcal{F}$를 다음과 같이 구성할 것이다.
$M \cong \mathcal{F}_{\overline{\eta}}$
$\Lambda[\pi_1(X, \overline{\eta})]$-가군.
생성기 $m_1, \ldots, m_r \in M$를 선택한다.
의 행동 이후$\pi_1(X, \overline{\eta})$~에$M$~이다
연속, 각 $i$에 대해 열린 하위 그룹이 존재한다.
$N_i$ 유한 그룹 $\pi_1(X, \overline{\eta})$의
모든 $\gamma \in H_i$는 $m_i$을 수정한다. 우리는 다음과 같이 결론을 내립니다.
열린 하위 그룹 $H = \bigcap_{i = 1, \ldots, r} H_i$의 모든 요소
$M$의 모든 요소를 ​​수정한다. $H$를 축소한 후 $H$라고 가정할 수 있다.
$\pi_1(X, \overline{\eta})$의 열린 정규 하위 그룹이다.
집합 $G = \pi_1(X, \overline{\eta})/H$. $f : Y \to X$를
상응하는 갈루아 유한 에탈 $G$-피복.
$f_*\underline{\mathbf{Z}}$을 층으로 볼 수 있다.
$\mathbf{Z}[G]$-가군 $X_\etale$에 있다. 그럼 그냥 가져가자
$$
\mathcal{F} =
f_*\underline{\mathbf{Z}} \otimes_{\underline{\mathbf{Z}[G]}} \underline{M}
$$
계산은 독자에게 맡깁니다.
$\mathcal{F}_{\overline{\eta}}$.
우리는 또한 이 건설에 대한 검증을 생략한다.
이전 단락의 구성과 반대이다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-locally-constant-on-connected-geom-unibranch}
$X$를 기약이고 기하학적으로 단일 가지인 스킴이라 하자.
$\overline{x}$를 $X$의 기하점이라 하고 $\Lambda$를 환이라 하자.
다음 범주 동치가 존재한다.
$$
\left\{
\begin{matrix}
\text{유한형 국소상수인}\\
\Lambda\text{-가군층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 생성 }\Lambda\text{-가군 }M\text{이고 연속적인}\\
\pi_1(X, \overline{x})\text{-작용을 갖는 것}
\end{matrix}
\right\}
$$
\end{lemma}

\begin{proof}
유한 생성 $\Lambda$-가군 $M$의 바탕 집합은 유한하지 않을 수 있으므로,
보조정리 \ref{etale-cohomology-lemma-locally-constant-on-connected}의 증명은 여기서 쓸 수 없다.

\medskip\noindent
$\nu : X^\nu \to X$를 정규화 사상이라 하자.
사상 장의 보조정리 \ref{morphisms-lemma-normalization-geom-unibranch-univ-homeo}에
의하면 이는 보편 위상동형사상이다. 기본군 장의 명제
\ref{pione-proposition-universal-homeomorphism}에 의해 동형사상
$\pi_1(X^\nu, \overline{x}) \to \pi_1(X, \overline{x})$가 유도된다.
또한 정리 \ref{etale-cohomology-theorem-topological-invariance}에 의해
$X_\etale$ 위의 유한형 국소상수 $\Lambda$-가군층과
$X^\nu_\etale$ 위의 그러한 층 사이에 범주 동치가 생긴다.
따라서 $X$가 정역 정규 스킴인 경우로 귀착된다.

\medskip\noindent
$X$가 정역 정규 스킴이라고 가정하자. $\eta \in X$를 일반점이라 하고,
$\overline{\eta}$를 $\eta$ 위에 놓인 기하점이라 하자.
기본군 장의 명제 \ref{pione-proposition-normal}에 의해 연속 전사
$$
\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta)) = \pi_1(\eta, \overline{\eta})
\longrightarrow
\pi_1(X, \overline{\eta})
$$
를 얻는다. 그 핵은 기본군 장의 보조정리
\ref{pione-lemma-normal-pione-quotient-inertia}에 서술되어 있다.
$\mathcal{F}$를 $X_\etale$ 위의 유한형 국소상수 $\Lambda$-가군층이라 하고,
$M = \mathcal{F}_{\overline{\eta}}$를 $\overline{\eta}$에서의
$\mathcal{F}$의 줄기라 하자.
\ref{etale-cohomology-section-galois-action-stalks}절에 의해
$\text{Gal}(\kappa(\eta)^{sep}/\kappa(\eta))$의 $M$ 위 연속 작용을 얻는다.
이 작용이 위의 전사를 통해 인수분해됨을 보이는 것이 목표이다.
$\mathcal{F}$가 유한형이므로 $M$은 유한 생성 $\Lambda$-가군이다.
$\mathcal{F}$가 국소상수이므로, 모든 $x \in X$에 대해
$\mathcal{F}$를 $\Spec(\mathcal{O}_{X, x}^{sh})$에 제한한 층은 상수층이다.
따라서 $\text{Gal}(K^{sep}/K_x^{sh})$의 $M$ 위 작용은 자명하다.
(표기는 기본군 장의 보조정리
\ref{pione-lemma-normal-pione-quotient-inertia}와 같다.)
이로써 원하는 인수분해를 얻는다.

\medskip\noindent
반대로, 유한 생성 $\Lambda$-가군 $M$에
$\pi_1(X, \overline{\eta})$의 연속 작용이 주어졌다고 하자.
$\Lambda[\pi_1(X, \overline{\eta})]$-가군으로서
$M \cong \mathcal{F}_{\overline{\eta}}$가 되도록 $\mathcal{F}$를 구성하겠다.
생성원 $m_1, \ldots, m_r \in M$을 택하자.
$\pi_1(X, \overline{\eta})$의 $M$ 위 작용이 연속이므로,
각 $i$에 대해 프로유한군 $\pi_1(X, \overline{\eta})$의 열린 부분군
$N_i$가 존재하여 모든 $\gamma \in H_i$가 $m_i$를 고정한다.
따라서 열린 부분군 $H = \bigcap_{i = 1, \ldots, r} H_i$의 모든 원소는
$M$의 모든 원소를 고정한다. $H$를 더 작게 잡아 $H$가
$\pi_1(X, \overline{\eta})$의 열린 정규부분군이라고 가정해도 된다.
$G = \pi_1(X, \overline{\eta})/H$로 놓고, $f : Y \to X$를 이에 대응하는
갈루아 유한 에탈 $G$-피복이라 하자.
$f_*\underline{\mathbf{Z}}$를 $X_\etale$ 위의
$\mathbf{Z}[G]$-가군층으로 볼 수 있다. 이제
$$
\mathcal{F} =
f_*\underline{\mathbf{Z}} \otimes_{\underline{\mathbf{Z}[G]}} \underline{M}
$$
로 놓으면 된다. $\mathcal{F}_{\overline{\eta}}$의 계산은 독자에게 맡긴다.
또한 이 구성이 앞 문단의 구성의 역이라는 확인도 생략한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-034

원문 표현: `finite module`

선택한 번역: `유한 생성 가군`

문단 첫 문장 자체가 바탕 집합은 유한하지 않을 수 있다고 설명한다. 유한 집합이라는 뜻으로 읽지 않는다. 생성원 m_1,...,m_r를 택하는 후속 논증과도 일치한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-035

원문 표현: `universal homeomorphism`

선택한 번역: `보편 위상동형사상`

정규화 사상에 주어진 위상적 조건이다. 스킴 동형이라는 더 강한 주장으로 바꾸지 않는다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-036

원문 표현: `generic point / stalk`

선택한 번역: `일반점 / 줄기`

일반적인 장소·될줄기 같은 비문이 아니라 지정된 점과 그 기하점에서의 층의 줄기이다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-037

원문 표현: `continuous surjection / factors through`

선택한 번역: `연속 전사 / 통해 인수분해된다`

위상군 사이의 전사와 그 몫을 통해 내려가는 작용을 구별한다. 추측이나 영향이라는 뜻이 아니다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-038

원문 표현: `fixes`

선택한 번역: `고정한다`

군의 원소가 점을 바꾸지 않는다는 뜻이다. 수정한다는 원래 번역은 반대 의미다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-039

원문 표현: `N_i / H_i`

선택한 번역: `N_i / H_i 그대로`

원문에서 열린 부분군 N_i를 도입한 뒤 H_i를 사용하는 기호 불일치를 조용히 수정하지 않는다. 이는 번역이 아닌 원문 교정의 별도 제안 대상이다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-040

원문 표현: `inverse construction`

선택한 번역: `구성의 역`

두 대응이 서로 역이라는 확인을 생략한다는 원문의 범위를 보존한다. 증명을 덧붙이지 않는다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.


