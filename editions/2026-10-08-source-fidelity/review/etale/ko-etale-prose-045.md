[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-045

`section-sheafification`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L724)

층화 정리 앞의 정의와 피복 사상의 독립성 증명을 복원한다. 이미 수정된 정리와 뒤의 문단은 바이트 그대로 보존한다.

### 공식 원문

```tex
\section{Sheafification}
\label{section-sheafification}

\begin{definition}
\label{definition-0-cech}
Let $\mathcal{F}$ be a presheaf on the site $\mathcal{C}$ and
$\mathcal{U} = \{U_i \to U\} \in \text{Cov} (\mathcal{C})$.
We define the {\it zeroth {\v C}ech cohomology group} of
$\mathcal{F}$ with respect to $\mathcal{U}$ by
$$
\check H^0 (\mathcal{U}, \mathcal{F}) =
\left\{
(s_i)_{i\in I} \in \prod\nolimits_{i\in I }\mathcal{F}(U_i)
\text{ such that }
s_i|_{U_i \times_U U_j} = s_j |_{U_i \times_U U_j}
\right\}.
$$
\end{definition}

\noindent
There is a canonical map
$\mathcal{F}(U) \to \check H^0 (\mathcal{U}, \mathcal{F})$,
$s \mapsto (s |_{U_i})_{i\in I}$.
We say that a {\it morphism of coverings} from a covering
$\mathcal{V} = \{V_j \to V\}_{j \in J}$ to $\mathcal{U}$ is a triple
$(\chi, \alpha, \chi_j)$, where
$\chi : V \to U$ is a morphism,
$\alpha : J \to I$ is a map of sets, and for all
$j \in J$ the morphism $\chi_j$ fits into a commutative diagram
$$
\xymatrix{
V_j \ar[rr]_{\chi_j} \ar[d] & & U_{\alpha(j)} \ar[d] \\
V \ar[rr]^\chi & & U.
}
$$
Given the data $\chi, \alpha, \{\chi_j\}_{j \in J}$ we define
\begin{eqnarray*}
\check H^0(\mathcal{U}, \mathcal{F}) & \longrightarrow &
\check H^0(\mathcal{V}, \mathcal{F}) \\
(s_i)_{i\in I} & \longmapsto &
\left(\chi_j^*\left(s_{\alpha(j)}\right)\right)_{j\in J}.
\end{eqnarray*}
We then claim that
\begin{enumerate}
\item the map is well-defined, and
\item depends only on $\chi$ and is independent of the choice of
$\alpha, \{\chi_j\}_{j \in J}$.
\end{enumerate}
We omit the proof of the first fact.
To see part (2), consider another triple $(\psi, \beta, \psi_j)$ with
$\chi = \psi$. Then we have the commutative diagram
$$
\xymatrix{
V_j \ar[rrr]_{(\chi_j, \psi_j)} \ar[dd] & & &
U_{\alpha(j)} \times_U U_{\beta(j)} \ar[dl] \ar[dr] \\
& & U_{\alpha(j)} \ar[dr] & &
U_{\beta(j)} \ar[dl] \\
V \ar[rrr]^{\chi = \psi} & & & U.
}
$$
Given a section $s \in \mathcal{F}(\mathcal{U})$, its image in
$\mathcal{F}(V_j)$ under the map given by
$(\chi, \alpha, \{\chi_j\}_{j \in J})$
is $\chi_j^*s_{\alpha(j)}$, and
its image under the map given by $(\psi, \beta, \{\psi_j\}_{j \in J})$
is $\psi_j^*s_{\beta(j)}$. These
two are equal since by assumption $s \in \check H^0(\mathcal{U}, \mathcal{F})$
and hence both are equal to the pullback of the common value
$$
s_{\alpha(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}} =
s_{\beta(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}}
$$
pulled back by the map $(\chi_j, \psi_j)$ in the diagram.


```

### 이전 번역

```tex
\section{층화}
\label{etale-cohomology-section-sheafification}

\begin{definition}
\label{etale-cohomology-definition-0-cech}
$\mathcal{F}$를 사이트 $\mathcal{C}$에서 전층으로 설정하고
$\mathcal{U} = \{U_i \to U\} \in \text{Cov} (\mathcal{C})$.
{\it 0번째 Čech 코호몰로지 군}을 정의한다.
$\mathcal{F}$ $\mathcal{U}$에 대하여
$$
\check H^0 (\mathcal{U}, \mathcal{F}) =
\left\{
(s_i)_{i\in I} \in \prod\nolimits_{i\in I }\mathcal{F}(U_i)
\text{ }
s_i|_{U_i \times_U U_j} = s_j |_{U_i \times_U U_j}
\right\}.
$$
\end{definition}

\noindent
표준지도가 있습니다
$\mathcal{F}(U) \to \check H^0 (\mathcal{U}, \mathcal{F})$,
$s \mapsto (s |_{U_i})_{i\in I}$.
{\it 사상 의 피복} 로부터 피복
$\mathcal{V} = \{V_j \to V\}_{j \in J}$ ~ $\mathcal{U}$은 트리플이다.
$(\chi, \alpha, \chi_j)$, 여기서
$\chi : V \to U$은 사상이다.
$\alpha : J \to I$는 집합의 맵이며, 모든
$j \in J$ 사상 $\chi_j$는 가환 도식에 맞습니다.
$$
\xymatrix{
V_j \ar[rr]_{\chi_j} \ar[d] & & U_{\alpha(j)} \ar[d] \\
V \ar[rr]^\chi & & U.
}
$$
우리가 정의하는 데이터 $\chi, \alpha, \{\chi_j\}_{j \in J}$가 주어지면
\begin{eqnarray*}
\check H^0(\mathcal{U}, \mathcal{F}) & \longrightarrow &
\check H^0(\mathcal{V}, \mathcal{F}) \\
(s_i)_{i\in I} & \longmapsto &
\left(\chi_j^*\left(s_{\alpha(j)}\right)\right)_{j\in J}.
\end{eqnarray*}
그러면 우리는 주장
\begin{enumerate}
\item 지도가 잘 정의되어 있고
\item 이 사상은 $\chi$에만 의존하며 다음 선택과 무관하다.
$\alpha, \{\chi_j\}_{j \in J}$.
\end{enumerate}
첫 번째 사실의 증명을 생략한다.
(2) 부분을 보려면 다른 트리플 $(\psi, \beta, \psi_j)$을 고려하세요.
$\chi = \psi$. 그러면 가환 도식
$$
\xymatrix{
V_j \ar[rrr]_{(\chi_j, \psi_j)} \ar[dd] & & &
U_{\alpha(j)} \times_U U_{\beta(j)} \ar[dl] \ar[dr] \\
& & U_{\alpha(j)} \ar[dr] & &
U_{\beta(j)} \ar[dl] \\
V \ar[rrr]^{\chi = \psi} & & & U.
}
$$
절 $s \in \mathcal{F}(\mathcal{U})$가 주어지면 해당 이미지는
$\mathcal{F}(V_j)$ 제공한 지도 아래
$(\chi, \alpha, \{\chi_j\}_{j \in J})$
$\chi_j^*s_{\alpha(j)}$이며,
$(\psi, \beta, \{\psi_j\}_{j \in J})$에 의해 제공된 지도 아래의 이미지
$\psi_j^*s_{\beta(j)}$이다. 이것들
가정 $s \in \check H^0(\mathcal{U}, \mathcal{F})$에 의해 두 개는 동일한다.
따라서 둘 다 공통 가치의 하락과 동일한다.
$$
s_{\alpha(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}} =
s_{\beta(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}}
$$
다이어그램의 지도 $(\chi_j, \psi_j)$에 의해 뒤로 당겨졌습니다.


```

### 수정 번역

```tex
\section{층화}
\label{etale-cohomology-section-sheafification}

\begin{definition}
\label{etale-cohomology-definition-0-cech}
$\mathcal{F}$를 사이트 $\mathcal{C}$ 위의 전층이라 하고,
$\mathcal{U} = \{U_i \to U\} \in \text{Cov} (\mathcal{C})$라 하자.
$\mathcal{U}$에 대한 $\mathcal{F}$의 {\it 0차 Čech 코호몰로지 군}을 다음과 같이 정의한다.
$$
\check H^0 (\mathcal{U}, \mathcal{F}) =
\left\{
(s_i)_{i\in I} \in \prod\nolimits_{i\in I }\mathcal{F}(U_i)
\text{ 단, }
s_i|_{U_i \times_U U_j} = s_j |_{U_i \times_U U_j}
\right\}.
$$
\end{definition}

\noindent
표준 사상 $\mathcal{F}(U) \to \check H^0 (\mathcal{U}, \mathcal{F})$,
$s \mapsto (s |_{U_i})_{i\in I}$가 있다.
피복 $\mathcal{V} = \{V_j \to V\}_{j \in J}$에서 $\mathcal{U}$로 가는
{\it 피복의 사상}이란 세 항의 자료 $(\chi, \alpha, \chi_j)$로서 다음을 만족하는 것이다.
$\chi : V \to U$는 사상이고, $\alpha : J \to I$는 집합의 사상이며,
모든 $j \in J$에 대해 사상 $\chi_j$는 다음 가환그림에 들어간다.
$$
\xymatrix{
V_j \ar[rr]_{\chi_j} \ar[d] & & U_{\alpha(j)} \ar[d] \\
V \ar[rr]^\chi & & U.
}
$$
자료 $\chi, \alpha, \{\chi_j\}_{j \in J}$가 주어지면 다음 사상을 정의한다.
\begin{eqnarray*}
\check H^0(\mathcal{U}, \mathcal{F}) & \longrightarrow &
\check H^0(\mathcal{V}, \mathcal{F}) \\
(s_i)_{i\in I} & \longmapsto &
\left(\chi_j^*\left(s_{\alpha(j)}\right)\right)_{j\in J}.
\end{eqnarray*}
이 사상에 대해 다음을 주장한다.
\begin{enumerate}
\item 잘 정의되어 있다.
\item $\chi$에만 의존하며 $\alpha, \{\chi_j\}_{j \in J}$의 선택에는 의존하지 않는다.
\end{enumerate}
첫 번째 주장의 증명은 생략한다.
(2)를 보이기 위해 $\chi = \psi$인 다른 세 항의 자료 $(\psi, \beta, \psi_j)$를 생각하자.
그러면 다음 가환그림을 얻는다.
$$
\xymatrix{
V_j \ar[rrr]_{(\chi_j, \psi_j)} \ar[dd] & & &
U_{\alpha(j)} \times_U U_{\beta(j)} \ar[dl] \ar[dr] \\
& & U_{\alpha(j)} \ar[dr] & &
U_{\beta(j)} \ar[dl] \\
V \ar[rrr]^{\chi = \psi} & & & U.
}
$$
절단 $s \in \mathcal{F}(\mathcal{U})$가 주어졌을 때,
$(\chi, \alpha, \{\chi_j\}_{j \in J})$가 정하는 사상에 의한
$\mathcal{F}(V_j)$에서의 상은 $\chi_j^*s_{\alpha(j)}$이고,
$(\psi, \beta, \{\psi_j\}_{j \in J})$가 정하는 사상에 의한 상은 $\psi_j^*s_{\beta(j)}$이다.
가정에 의해 $s \in \check H^0(\mathcal{U}, \mathcal{F})$이므로 이 두 원소는 같다.
실제로 둘 다 다음의 공통값을 그림의 사상 $(\chi_j, \psi_j)$로 당긴 것이다.
$$
s_{\alpha(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}} =
s_{\beta(j)}|_{U_{\alpha(j)} \times_U U_{\beta(j)}}
$$


```

### 원문의 표기와 구별할 사항

- 원문은 집합 값 전층에도 0차 코호몰로지 group이라고 부르고, proof에서 F(U-family)라는 표기를 사용한다. 두 표기는 원문대로 둔다.
- 뒤의 이미 복원된 공식 문장은 자연사상 자체를 왼쪽 수반이라고 부른다. 그 유형상 문제를 함자로 조용히 고쳐 쓰지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-174

원문 표현: `zeroth Cech cohomology / such that`

선택한 번역: `0차 Čech 코호몰로지 / 단,`

등식이 선택 조건이라는 such that가 식에서 공백으로 사라졌었다. 단,을 복원하며 조건식이나 인덱스를 바꾸지 않는다.

#### KO-ETALE-CHOICE-175

원문 표현: `morphism of coverings`

선택한 번역: `피복의 사상`

기저 사상, 지표 사상, 각 성분 사상이라는 세 자료를 구분한다. family의 각 성분을 한 개의 사상으로 잘못 축약하지 않는다.

#### KO-ETALE-CHOICE-176

원문 표현: `independence of choices`

선택한 번역: `선택에 무관함`

정의된 사상이 chi에만 의존한다는 진술과 두 선택의 pullback이 일치하는 증명을 연결한다.

#### KO-ETALE-CHOICE-177

원문 표현: `pullback of common value`

선택한 번역: `공통값을 당긴 것`

가치의 하락이 아니라 같은 절단을 같은 올곱에서 당긴 것이다. KMS의 가환그림 및 앞서 읽은 제한 사상 정의를 제한적으로 참고한다.

#### KO-ETALE-CHOICE-178

원문 표현: `previously repaired theorem`

선택한 번역: `이전 수정 그대로 유지`

이번 범위는 정리 앞에서 끝난다. 이미 증거가 있는 정리와 그 뒤의 원문 대조 문장은 다시 쓰지 않는다.


