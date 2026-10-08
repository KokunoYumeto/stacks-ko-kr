[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-008

`section-computation`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L236)

표준 열린집합, 고차 코호몰로지, 비자명한 피복, 분기 가능성, 사영 콤팩트화, 자유 작용과 원시근을 포함하는 절 전체를 다시 옮긴다. 기존 번역의 파급효과·무료·어떤 사람들에게는 등의 다의어 오역을 제거한다. canonical과 비표준적인 두 동일시의 구별, 독자에게 맡긴 확인, 소멸 증명의 유보를 보존한다.

### 공식 원문

```tex
\label{section-computation}

\noindent
How do we compute the cohomology of $\mathbf{P}^1_\mathbf{C}$ with coefficients
$\Lambda = \mathbf{Z}/n\mathbf{Z}$?
We use {\v C}ech cohomology. A covering of $\mathbf{P}^1_\mathbf{C}$ is given
by the two standard opens $U_0, U_1$, which are both
isomorphic to $\mathbf{A}^1_\mathbf{C}$, and whose intersection is isomorphic
to $\mathbf{A}^1_\mathbf{C} \setminus \{0\} = \mathbf{G}_{m, \mathbf{C}}$.
It turns out that the Mayer-Vietoris sequence holds in \'etale cohomology.
This gives an exact sequence
$$
H_\etale^{i-1}(U_0\cap U_1, \Lambda) \to
H_\etale^i(\mathbf{P}^1_\mathbf{C}, \Lambda) \to
H_\etale^i(U_0, \Lambda) \oplus
H_\etale^i(U_1, \Lambda) \to H_\etale^i(U_0\cap U_1,
\Lambda).
$$
To get the answer we expect, we would need to show that the direct sum in the
third term vanishes. In fact, it is true that, as for the usual topology,
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C}, \Lambda) = 0
\quad \text{ for } q \geq 1,
$$
and
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C} \setminus \{0\}, \Lambda) = \left\{
\begin{matrix}
\Lambda & \text{ if }q = 1\text{, and} \\
0 & \text{ for }q \geq 2.
\end{matrix}
\right.
$$
These results are already quite hard (what is an elementary proof?). Let us
explain how we would compute this once the machinery of \'etale cohomology is
at our disposal.

\medskip\noindent
{\bf Higher cohomology.} This is taken care of by the following general
fact: if $X$ is an affine curve over $\mathbf{C}$, then
$$
H_\etale^q (X, \mathbf{Z}/n\mathbf{Z}) = 0 \quad \text{ for } q \geq 2.
$$
This is proved by considering the generic point of the curve and doing some
Galois cohomology. So we only have to worry about the cohomology in degree 1.

\medskip\noindent
{\bf Cohomology in degree 1.} We use the following identifications:
\begin{eqnarray*}
H_\etale^1 (X, \mathbf{Z}/n\mathbf{Z}) = \left\{
\begin{matrix}
\text{sheaves of sets }\mathcal{F}\text{ on the \'etale site }X_\etale
\text{ endowed with an} \\
\text{action }\mathbf{Z}/n\mathbf{Z} \times \mathcal{F} \to \mathcal{F}
\text{ such that }\mathcal{F}\text{ is a }\mathbf{Z}/n\mathbf{Z}\text{-torsor.}
\end{matrix}
\right\}
\Big/ \cong
\\
 = \left\{
\begin{matrix}
\text{morphisms }Y \to X\text{ which are finite \'etale together} \\
\text{ with a free }\mathbf{Z}/n\mathbf{Z}\text{ action such that }
X = Y/(\mathbf{Z}/n\mathbf{Z}).
\end{matrix}
\right\}
\Big/ \cong.
\end{eqnarray*}
The first identification is very general (it is true for any cohomology theory
on a site) and has nothing to do with the \'etale topology. The second
identification is a consequence of descent theory. The last set describes a
collection of geometric objects on which we can get our hands.

\medskip\noindent
The curve $\mathbf{A}^1_\mathbf{C}$ has no nontrivial finite \'etale covering
and hence
$H_\etale^1 (\mathbf{A}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) = 0$.
This can be seen either topologically or by using the argument in the next
paragraph.

\medskip\noindent
Let us describe the finite \'etale coverings
$\varphi : Y \to \mathbf{A}^1_\mathbf{C} \setminus \{0\}$.
It suffices to consider the case where $Y$ is
connected, which we assume. We are going to find out what $Y$ can be
by applying the Riemann-Hurwitz formula (of course this is a bit silly, and
you can go ahead and skip the next section if you like).
Say that this morphism is $n$ to 1, and consider a
projective compactification
$$
\xymatrix{
{Y\ } \ar@{^{(}->}[r] \ar[d]^\varphi &
{\bar Y} \ar[d]^{\bar\varphi} \\
{\mathbf{A}^1_\mathbf{C} \setminus \{0\}} \ar@{^{(}->}[r] &
{\mathbf{P}^1_\mathbf{C}}
}
$$
Even though $\varphi$ is \'etale and does not ramify, $\bar{\varphi}$ may
ramify at 0 and $\infty$. Say that the preimages of 0 are the points $y_1,
\ldots, y_r$ with indices of ramification $e_1, \ldots e_r$, and that the
preimages of $\infty$ are the points $y_1', \ldots, y_s'$ with indices of
ramification $d_1, \ldots d_s$. In particular, $\sum e_i = n = \sum d_j$.
Applying the Riemann-Hurwitz formula, we get
$$
2 g_Y - 2 = -2n + \sum (e_i - 1) + \sum (d_j - 1)
$$
and therefore $g_Y = 0$, $r = s = 1$ and $e_1 = d_1 = n$.
Hence $Y \cong {\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$, and it is easy to
see that $\varphi(z) = \lambda z^n$ for some $\lambda \in \mathbf{C}^*$.
After reparametrizing $Y$ we may assume $\lambda = 1$. Thus our
covering is given by taking the $n$th root of the coordinate on
$\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$.

\medskip\noindent
Remember that we need to classify the coverings of
${\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$ together with free
$\mathbf{Z}/n\mathbf{Z}$-actions on them.
In our case any such action corresponds
to an automorphism of $Y$ sending $z$ to $\zeta_n z$, where $\zeta_n$ is a
primitive $n$th root of unity. There are $\phi(n)$ such actions
(here $\phi(n)$ means the Euler function). Thus there are exactly
$\phi(n)$ connected finite \'etale coverings with a given free
$\mathbf{Z}/n\mathbf{Z}$-action, each corresponding to a primitive
$n$th root of unity. We leave it to the reader to see that the
disconnected finite \'etale degree $n$ coverings of
$\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$ with a given free
$\mathbf{Z}/n\mathbf{Z}$-action correspond one-to-one with $n$th
roots of $1$ which are not primitive.
In other words, this computation shows that
$$
H_\etale^1 (\mathbf{A}^1_\mathbf{C} \setminus \{0\},
\mathbf{Z}/n\mathbf{Z}) =
\Hom(\mu_n(\mathbf{C}), \mathbf{Z}/n\mathbf{Z}) \cong \mathbf{Z}/n\mathbf{Z}.
$$
The first identification is canonical, the second isn't, see
Remark \ref{remark-normalize-H1-Gm}.
Since the proof of Riemann-Hurwitz does not use the computation of
cohomology, the above actually constitutes a proof (provided we
fill in the details on vanishing, etc).





```

### 이전 번역

```tex
\label{etale-cohomology-section-computation}

\noindent
계수를 사용하여 $\mathbf{P}^1_\mathbf{C}$의 코호몰로지를 어떻게 계산합니까?
$\Lambda = \mathbf{Z}/n\mathbf{Z}$?
우리는 Čech 코호몰로지를 사용한다. $\mathbf{P}^1_\mathbf{C}$의 피복이 주어집니다.
두 가지 표준에 따라 $U_0, U_1$이 열립니다. 둘 다
$\mathbf{A}^1_\mathbf{C}$와 동형이고 그 교차점이 동형이다
$\mathbf{A}^1_\mathbf{C} \setminus \{0\} = \mathbf{G}_{m, \mathbf{C}}$로 변경된다.
Mayer-Vietoris 수열은 에탈 코호몰로지에서 성립하는 것으로 나타났습니다.
이는 완전열을 제공한다.
$$
H_\etale^{i-1}(U_0\cap U_1, \Lambda) \to
H_\etale^i(\mathbf{P}^1_\mathbf{C}, \Lambda) \to
H_\etale^i(U_0, \Lambda) \oplus
H_\etale^i(U_1, \Lambda) \to H_\etale^i(U_0\cap U_1,
\Lambda).
$$
우리가 기대하는 답을 얻으려면, 직합
세 번째 용어가 사라집니다. 사실, 일반적인 위상의 경우,
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C}, \Lambda) = 0
\quad \text{임의의 } q \geq 1 \text{에 대하여},
$$
그리고
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C} \setminus \{0\}, \Lambda) = \left\{
\begin{matrix}
\Lambda & \text{(}q = 1\text{일 때)} \\
0 & \text{(}q \geq 2\text{일 때)}.
\end{matrix}
\right.
$$
이러한 결과는 이미 매우 어렵습니다(초급 증명이란 무엇입니까?). 우리를 보자
에탈 코호몰로지의 기계가 다음과 같을 때 이를 어떻게 계산하는지 설명하라.
우리 마음대로.

\medskip\noindent {\bf 더 높음 코호몰로지.} 이는 다음과 같은 일반적인 사실에 의해 처리된다. $X$가 아핀 곡선인 경우 $\mathbf{C}$, 그러면 $$
H_\etale^q (X, \mathbf{Z}/n\mathbf{Z}) = 0 \quad \text{임의의 } q \geq 2 \text{에 대하여}.
$$ 이는 곡선의 일반적인 점을 고려하고 Galois 코호몰로지를 수행하여 증명된다. 따라서 1 정도의 코호몰로지만 걱정하면 된다.

\medskip\noindent
{\bf 코호몰로지 정도 1.} 다음 식별을 사용한다.
\begin{eqnarray*}
H_\etale^1 (X, \mathbf{Z}/n\mathbf{Z}) = \left\{
\begin{matrix}
\text{집합의 층 }\mathcal{F}\text{이고 에탈 사이트 }X_\etale
\text{ 위에서 다음을 갖는 것} \\
\text{작용 }\mathbf{Z}/n\mathbf{Z} \times \mathcal{F} \to \mathcal{F}
\text{이고 }\mathcal{F}\text{가 }\mathbf{Z}/n\mathbf{Z}\text{-토서인 것}
\end{matrix}
\right\}
\Big/ \cong
\\
 = \left\{
\begin{matrix}
\text{유한 에탈 사상 }Y \to X\text{와 다음을 만족하는 자유로운} \\
\mathbf{Z}/n\mathbf{Z}\text{ 작용을 함께 갖는 것:}
X = Y/(\mathbf{Z}/n\mathbf{Z}).
\end{matrix}
\right\}
\Big/ \cong.
\end{eqnarray*}
첫 번째 식별은 매우 일반적입니다(모든 코호몰로지 이론에 해당됨).
사이트)에 있으며 에탈 위상과는 아무런 관련이 없다. 두 번째
식별은 하강 이론의 결과이다. 마지막 집합은
우리가 손에 넣을 수 있는 기하학적 물체의 모음이다.

\medskip\noindent 곡선 $\mathbf{A}^1_\mathbf{C}$에는 중요하지 않은 유한 에탈 피복이 없으므로 $H_\etale^1 (\mathbf{A}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) = 0$이다. 이는 위상적으로 또는 다음 단락의 인수를 사용하여 볼 수 있다.

\medskip\noindent
유한 에탈 피복
$\varphi : Y \to \mathbf{A}^1_\mathbf{C} \setminus \{0\}$.
$Y$이 다음과 같은 경우를 고려하면 충분한다.
연결로 가정한다. 우리는 $Y$가 무엇인지 알아볼 것이다.
Riemann-Hurwitz 공식을 적용함으로써(물론 이것은 약간 어리석은 일이다.
원한다면 다음 절을 건너뛸 수 있다.
이 사상은 $n$ ~ 1라고 가정하고
투영적 압축
$$
\xymatrix{
{Y\ } \ar@{^{(}->}[r] \ar[d]^\varphi &
{\bar Y} \ar[d]^{\bar\varphi} \\
{\mathbf{A}^1_\mathbf{C} \setminus \{0\}} \ar@{^{(}->}[r] &
{\mathbf{P}^1_\mathbf{C}}
}
$$
$\varphi$는 에탈이고 파급효과가 없더라도 $\bar{\varphi}$는
0 및 $\infty$에서 분기된다. 0의 사전 이미지가 $y_1,
\ldots, y_r$ 와 함께 indices 의 ramification $e_1, \ldots e_r$, 그리고
$\infty$의 사전 이미지는 인덱스가 있는 $y_1', \ldots, y_s'$ 점이다.
파급 효과 $d_1, \ldots d_s$. 특히, $\sum e_i = n = \sum d_j$.
Riemann-Hurwitz 공식을 적용하면 다음을 얻습니다.
$$
2 g_Y - 2 = -2n + \sum (e_i - 1) + \sum (d_j - 1)
$$
따라서 $g_Y = 0$, $r = s = 1$ 및 $e_1 = d_1 = n$이다.
그러므로 $Y \cong {\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$,
저것 좀 봐$\varphi(z) = \lambda z^n$어떤 사람들에게는$\lambda \in \mathbf{C}^*$.
$Y$를 다시 매개변수화한 후 $\lambda = 1$라고 가정할 수 있다. 따라서 우리의
피복은 좌표의 $n$번째 근을 취하여 주어집니다.
$\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$.

\medskip\noindent
피복을 분류해야 한다는 점을 기억하세요.
${\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$ 무료와 함께
$\mathbf{Z}/n\mathbf{Z}$-그들에 대한 조치.
우리의 경우 그러한 조치는 해당
$Y$의 자동형성으로 $z$을 $\zeta_n z$로 전송한다. 여기서 $\zeta_n$는
원시적 $n$번째 통일근. $\phi(n)$ 그러한 행위가 있습니다
(여기서 $\phi(n)$는 오일러 함수를 의미한다.) 따라서 정확하게는
$\phi(n)$ 연결 유한 에탈 피복 주어진 자유
$\mathbf{Z}/n\mathbf{Z}$-액션, 각각 기본 요소에 해당
$n$통일의 근원. 우리는 독자들에게 그것이 무엇인지 확인하도록 맡깁니다.
연결이 끊어진 유한 에탈 정도 $n$ 피복 의
$\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$ 주어진 무료
$\mathbf{Z}/n\mathbf{Z}$-동작은 $n$번째와 일대일로 대응된다.
원시적이지 않은 $1$의 루트이다.
즉, 이 계산은 다음을 보여줍니다.
$$
H_\etale^1 (\mathbf{A}^1_\mathbf{C} \setminus \{0\},
\mathbf{Z}/n\mathbf{Z}) =
\Hom(\mu_n(\mathbf{C}), \mathbf{Z}/n\mathbf{Z}) \cong \mathbf{Z}/n\mathbf{Z}.
$$
첫 번째 식별은 정식이고 두 번째 식별은 그렇지 않습니다.
비고 \ref{etale-cohomology-remark-normalize-H1-Gm}.
Riemann-Hurwitz의 증명은 다음의 계산을 사용하지 않으므로
코호몰로지, 위의 내용은 실제로 증명을 구성합니다(단,
소멸 등의 세부정보를 입력하세요.





```

### 수정 번역

```tex
\label{etale-cohomology-section-computation}

\noindent
$\mathbf{P}^1_\mathbf{C}$의 코호몰로지를
$\Lambda = \mathbf{Z}/n\mathbf{Z}$를 계수로 하여 어떻게 계산할 수 있을까?
Čech 코호몰로지를 이용하자. $\mathbf{P}^1_\mathbf{C}$는 두 표준 열린집합
$U_0, U_1$로 피복된다. 둘 다 $\mathbf{A}^1_\mathbf{C}$와 동형이고,
그 교집합은 $\mathbf{A}^1_\mathbf{C} \setminus \{0\} = \mathbf{G}_{m, \mathbf{C}}$와
동형이다. 에탈 코호몰로지에서도 Mayer--Vietoris 열이 성립하며,
따라서 다음 완전열을 얻는다.
$$
H_\etale^{i-1}(U_0\cap U_1, \Lambda) \to
H_\etale^i(\mathbf{P}^1_\mathbf{C}, \Lambda) \to
H_\etale^i(U_0, \Lambda) \oplus
H_\etale^i(U_1, \Lambda) \to H_\etale^i(U_0\cap U_1,
\Lambda).
$$
예상하는 답을 얻으려면 세 번째 항의 직합이 소멸함을 보여야 한다.
실제로 통상적인 위상에서와 마찬가지로
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C}, \Lambda) = 0
\quad \text{임의의 } q \geq 1 \text{에 대하여},
$$
이고,
$$
H_\etale^q (\mathbf{A}^1_\mathbf{C} \setminus \{0\}, \Lambda) = \left\{
\begin{matrix}
\Lambda & \text{(}q = 1\text{일 때)} \\
0 & \text{(}q \geq 2\text{일 때)}.
\end{matrix}
\right.
$$
이다. 이 결과들 자체도 상당히 어렵다. 초등적인 증명은 무엇일까?
에탈 코호몰로지의 도구들을 사용할 수 있게 되면 이를 어떻게 계산하는지 설명하자.

\medskip\noindent
{\bf 고차 코호몰로지.} 다음 일반적인 사실로 처리된다.
$X$가 $\mathbf{C}$ 위의 아핀 곡선이면
$$
H_\etale^q (X, \mathbf{Z}/n\mathbf{Z}) = 0 \quad \text{임의의 } q \geq 2 \text{에 대하여}.
$$
이다. 곡선의 일반점을 살펴보고 갈루아 코호몰로지를 이용하여 이를 증명한다.
따라서 차수 1의 코호몰로지만 다루면 된다.

\medskip\noindent
{\bf 차수 1의 코호몰로지.} 다음 동일시를 이용한다.
\begin{eqnarray*}
H_\etale^1 (X, \mathbf{Z}/n\mathbf{Z}) = \left\{
\begin{matrix}
\text{집합의 층 }\mathcal{F}\text{이고 에탈 사이트 }X_\etale
\text{ 위에서 다음을 갖는 것} \\
\text{작용 }\mathbf{Z}/n\mathbf{Z} \times \mathcal{F} \to \mathcal{F}
\text{이고 }\mathcal{F}\text{가 }\mathbf{Z}/n\mathbf{Z}\text{-토서인 것}
\end{matrix}
\right\}
\Big/ \cong
\\
 = \left\{
\begin{matrix}
\text{유한 에탈 사상 }Y \to X\text{와 다음을 만족하는 자유로운} \\
\mathbf{Z}/n\mathbf{Z}\text{ 작용을 함께 갖는 것:}
X = Y/(\mathbf{Z}/n\mathbf{Z}).
\end{matrix}
\right\}
\Big/ \cong.
\end{eqnarray*}
첫 번째 동일시는 매우 일반적이다. 사이트 위의 어떤 코호몰로지 이론에서도
성립하며 에탈 위상에 특유한 것이 아니다. 두 번째 동일시는 하강 이론의 결과이다.
마지막 집합은 우리가 구체적으로 다룰 수 있는 기하학적 대상들의 모음을 나타낸다.

\medskip\noindent
곡선 $\mathbf{A}^1_\mathbf{C}$에는 비자명한 유한 에탈 피복이 없으므로
$H_\etale^1 (\mathbf{A}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) = 0$이다.
이는 위상적으로 볼 수도 있고 다음 문단의 논증을 이용할 수도 있다.

\medskip\noindent
유한 에탈 피복
$\varphi : Y \to \mathbf{A}^1_\mathbf{C} \setminus \{0\}$를 서술하자.
$Y$가 연결인 경우만 생각하면 충분하므로 그렇게 가정한다.
Riemann--Hurwitz 공식을 적용하여 $Y$가 어떤 곡선일 수 있는지 알아보자.
(물론 이는 다소 번거로운 방법이므로 원한다면 다음 절을 건너뛰어도 된다.)
이 사상이 $n$ 대 1이라고 하고, 다음 사영 콤팩트화를 생각하자.
$$
\xymatrix{
{Y\ } \ar@{^{(}->}[r] \ar[d]^\varphi &
{\bar Y} \ar[d]^{\bar\varphi} \\
{\mathbf{A}^1_\mathbf{C} \setminus \{0\}} \ar@{^{(}->}[r] &
{\mathbf{P}^1_\mathbf{C}}
}
$$
$\varphi$는 에탈이므로 분기하지 않지만 $\bar{\varphi}$는
0과 $\infty$에서 분기할 수 있다. 0의 역상이 점들 $y_1,
\ldots, y_r$이고 그 분기지수가 $e_1, \ldots e_r$라고 하자.
또한 $\infty$의 역상이 점들 $y_1', \ldots, y_s'$이고 그 분기지수가
$d_1, \ldots d_s$라고 하자. 특히 $\sum e_i = n = \sum d_j$이다.
Riemann--Hurwitz 공식을 적용하면
$$
2 g_Y - 2 = -2n + \sum (e_i - 1) + \sum (d_j - 1)
$$
를 얻는다. 따라서 $g_Y = 0$, $r = s = 1$이고 $e_1 = d_1 = n$이다.
그러므로 $Y \cong {\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$이다.
또한 어떤 $\lambda \in \mathbf{C}^*$에 대해
$\varphi(z) = \lambda z^n$임을 쉽게 알 수 있다.
$Y$의 매개변수를 바꾸어 $\lambda = 1$이라고 가정해도 된다.
따라서 이 피복은 $\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$ 위 좌표의
$n$제곱근을 취함으로써 주어진다.

\medskip\noindent
분류하려는 것은 ${\mathbf{A}^1_\mathbf{C} \setminus \{0\}}$의 피복과
그 위의 자유로운 $\mathbf{Z}/n\mathbf{Z}$-작용의 쌍임을 기억하자.
지금의 경우 그러한 작용은 $Y$의 자기동형사상 중 $z$를 $\zeta_n z$로
보내는 것에 대응한다. 여기서 $\zeta_n$은 1의 원시 $n$제곱근이다.
그러한 작용은 $\phi(n)$개 있다. (여기서 $\phi(n)$은 오일러 함수이다.)
따라서 자유로운 $\mathbf{Z}/n\mathbf{Z}$-작용이 주어진 연결 유한 에탈
피복은 정확히 $\phi(n)$개이며, 각각 1의 원시 $n$제곱근에 대응한다.
한편 $\mathbf{A}^1_{\mathbf{C}} \setminus \{0\}$의 차수 $n$인 비연결
유한 에탈 피복에 자유로운 $\mathbf{Z}/n\mathbf{Z}$-작용이 주어진 것들은,
원시근이 아닌 $1$의 $n$제곱근과 일대일로 대응한다. 이 확인은 독자에게 맡긴다.
다시 말해, 이 계산은 다음을 보여 준다.
$$
H_\etale^1 (\mathbf{A}^1_\mathbf{C} \setminus \{0\},
\mathbf{Z}/n\mathbf{Z}) =
\Hom(\mu_n(\mathbf{C}), \mathbf{Z}/n\mathbf{Z}) \cong \mathbf{Z}/n\mathbf{Z}.
$$
첫 번째 동일시는 표준적이지만 두 번째는 그렇지 않다.
주석 \ref{etale-cohomology-remark-normalize-H1-Gm}을 보라.
Riemann--Hurwitz 공식의 증명은 코호몰로지 계산을 사용하지 않으므로,
소멸 등에 관한 세부 사항을 채우면 위의 논증은 실제로 증명을 이룬다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-046

원문 표현: `standard opens / intersection`

선택한 번역: `표준 열린집합 / 교집합`

두 열린집합으로 이루어진 피복이라는 뜻이지 두 가지 표준에 따라 열린다는 뜻이 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-047

원문 표현: `third term / higher cohomology`

선택한 번역: `세 번째 항 / 고차 코호몰로지`

항과 차수를 복원한다. 소멸 결과는 도구가 마련되면 증명한다는 유보도 남긴다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-048

원문 표현: `nontrivial`

선택한 번역: `비자명한`

중요하지 않은이라는 가치판단이 아니라 자명 피복이 아닌이라는 수학적 성질이다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-049

원문 표현: `projective compactification`

선택한 번역: `사영 콤팩트화`

압축이 아니다. 표시 도식의 Y 및 그 콤팩트화를 구별한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-050

원문 표현: `may ramify / ramification indices`

선택한 번역: `분기할 수 있다 / 분기지수`

가능성을 필연적 분기로 바꾸지 않는다. 파급 효과는 이 문맥의 ramification이 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-051

원문 표현: `for some / reparametrizing`

선택한 번역: `어떤 ... 에 대해 / 매개변수를 바꾸어`

존재양화와 좌표 정규화 단계이며 어떤 사람들에게는이라는 표현은 삭제한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-052

원문 표현: `free action / automorphism`

선택한 번역: `자유 작용 / 자기동형사상`

비용이나 자동 형성에 관한 표현이 아니다. 군 작용과 피복의 분류라는 문맥을 따른다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-053

원문 표현: `primitive root of unity`

선택한 번역: `1의 원시 제곱근`

제곱근의 차수 n은 원문 그대로 매번 남긴다. 통일근이나 기본 요소라는 오역을 피한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-054

원문 표현: `canonical / is not canonical`

선택한 번역: `표준적 / 표준적이지 않음`

두 동일시의 표준성 차이를 보존한다. 원문의 수학적 동일시를 추가로 정정하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


