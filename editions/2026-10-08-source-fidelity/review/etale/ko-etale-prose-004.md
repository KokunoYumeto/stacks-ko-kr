[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-004

`lemma-locally-constant-on-connected`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L10118)

프로유한은 유한과 다르다. 군의 위상 조건을 되살리고, 범주 동치가 곱을 보존하여 덧셈 구조를 옮긴다는 논증을 온전한 한국어 문장으로 다시 옮긴다. products와 addition을 상품과 추가 항목처럼 해석하지 않는다.

### 공식 원문

```tex
\label{lemma-locally-constant-on-connected}
Let $X$ be a connected scheme. Let $\overline{x}$ be a geometric point of $X$.
\begin{enumerate}
\item There is an equivalence of categories
$$
\left\{
\begin{matrix}
\text{finite locally constant}\\
\text{sheaves of sets on }X_\etale
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{finite }\pi_1(X, \overline{x})\text{-sets}
\end{matrix}
\right\}
$$
\item There is an equivalence of categories
$$
\left\{
\begin{matrix}
\text{finite locally constant}\\
\text{sheaves of abelian groups on }X_\etale
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{finite }\pi_1(X, \overline{x})\text{-modules}
\end{matrix}
\right\}
$$
\item Let $\Lambda$ be a finite ring. There is an equivalence of categories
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
\text{finite }\pi_1(X, \overline{x})\text{-modules endowed}\\
\text{with commuting }\Lambda\text{-module structure}
\end{matrix}
\right\}
$$
\end{enumerate}
\end{lemma}

\begin{proof}
We observe that $\pi_1(X, \overline{x})$ is a profinite
topological group, see Fundamental Groups, Definition
\ref{pione-definition-fundamental-group}.
The left hand categories are defined in
Section \ref{section-locally-constant}.
The notation used in the right hand categories is taken from
Fundamental Groups, Definition \ref{pione-definition-G-set-continuous}
for sets and
Definition \ref{definition-G-module-continuous} for abelian groups.
This explains the notation.

\medskip\noindent
Assertion (1) follows from
Lemma \ref{lemma-characterize-finite-locally-constant}
and Fundamental Groups, Theorem \ref{pione-theorem-fundamental-group}.
Parts (2) and (3) follow immediately from this by endowing the underlying
(sheaves of) sets with additional structure. For example, a finite
locally constant sheaf of abelian groups on $X_\etale$ is the same thing
as a finite locally constant sheaf of sets $\mathcal{F}$
together with a map $+ : \mathcal{F} \times \mathcal{F} \to \mathcal{F}$
satisfying the usual axioms. The equivalence in (1) sends products
to products and hence sends $+$ to an addition on the corresponding
finite $\pi_1(X, \overline{x})$-set. Since $\pi_1(X, \overline{x})$-modules
are the same thing as $\pi_1(X, \overline{x})$-sets with a compatible
abelian group structure we obtain (2). Part (3) is proved in
exactly the same way.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-locally-constant-on-connected} $X$를 연결 스킴으로 둡니다. $\overline{x}$를 $X$의 기하점으로 설정한다. \begin{enumerate} \item 범주의 동치 $$
\left\{
\begin{matrix}
\text{유한 국소상수인}\\
\text{집합의 층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 }\pi_1(X, \overline{x})\text{-집합}
\end{matrix}
\right\}
$$ \item 범주의 동치 $$
\left\{
\begin{matrix}
\text{유한 국소상수인}\\
\text{아벨 군의 층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 }\pi_1(X, \overline{x})\text{-가군}
\end{matrix}
\right\}
$$ \item $\Lambda$가 있다. 유한 환. 범주의 동치 $$
\left\{
\begin{matrix}
\text{유한형 국소상수인}\\
\Lambda\text{-가군층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 }\pi_1(X, \overline{x})\text{-가군이고,}\\
\text{가환하는 }\Lambda\text{-가군 구조를 갖는 것}
\end{matrix}
\right\}
$$ \end{enumerate} \end{lemma}가 있다.

\begin{proof}
우리는 $\pi_1(X, \overline{x})$가 유한한 것을 관찰한다.
위상 그룹, 기본 그룹, 정의 참조
\ref{pione-definition-fundamental-group}.
왼손 범주는 다음과 같이 정의된다.
절 \ref{etale-cohomology-section-locally-constant}.
오른손에 사용된 표기법 범주는
기본 그룹, 정의 \ref{pione-definition-G-set-continuous}
집합 및
정의 \ref{etale-cohomology-definition-G-module-continuous} - 아벨 군.
이것은 표기법을 설명한다.

\medskip\noindent 주장(1)은 보조정리 \ref{etale-cohomology-lemma-characterize-finite-locally-constant} 및 기본 그룹, 정리 \ref{pione-theorem-fundamental-group}에서 따릅니다. 부분 (2) 및 (3)는 기본 (층 의) 집합에 추가 구조를 부여하여 이로부터 즉시 이어집니다. 예의 경우, $X_\etale$에 있는 아벨 군의 유한 국소상수층은 집합 $\mathcal{F}$의 유한 국소상수층과 맵 $+ : \mathcal{F} \times \mathcal{F} \to \mathcal{F}$를 만족하는 것과 동일한다. 일반적인 공리. (1)의 등가는 제품을 제품으로 보내고 따라서 $+$을 해당 유한 $\pi_1(X, \overline{x})$-집합의 추가 항목으로 보냅니다. $\pi_1(X, \overline{x})$-가군은 호환되는 아벨 군 구조를 갖는 $\pi_1(X, \overline{x})$-집합과 동일하므로 (2)를 얻습니다. 부분(3)도 똑같은 방식으로 증명된다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-locally-constant-on-connected}
$X$를 연결 스킴이라 하고 $\overline{x}$를 $X$의 기하점이라 하자.
\begin{enumerate}
\item 다음 범주 동치가 존재한다.
$$
\left\{
\begin{matrix}
\text{유한 국소상수인}\\
\text{집합의 층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 }\pi_1(X, \overline{x})\text{-집합}
\end{matrix}
\right\}
$$
\item 다음 범주 동치가 존재한다.
$$
\left\{
\begin{matrix}
\text{유한 국소상수인}\\
\text{아벨 군의 층으로서 }X_\etale\text{ 위의 것}
\end{matrix}
\right\}
\longleftrightarrow
\left\{
\begin{matrix}
\text{유한 }\pi_1(X, \overline{x})\text{-가군}
\end{matrix}
\right\}
$$
\item $\Lambda$를 유한환이라 하자. 다음 범주 동치가 존재한다.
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
\text{유한 }\pi_1(X, \overline{x})\text{-가군이고,}\\
\text{가환하는 }\Lambda\text{-가군 구조를 갖는 것}
\end{matrix}
\right\}
$$
\end{enumerate}
\end{lemma}

\begin{proof}
$\pi_1(X, \overline{x})$는 프로유한 위상군이다.
기본군 장의 정의 \ref{pione-definition-fundamental-group}을 보라.
왼쪽 범주들은 \ref{etale-cohomology-section-locally-constant}절에서 정의했다.
오른쪽 범주에 쓰인 표기는 집합의 경우 기본군 장의
정의 \ref{pione-definition-G-set-continuous}에서, 아벨 군의 경우
정의 \ref{etale-cohomology-definition-G-module-continuous}에서 가져왔다.
이로써 표기의 뜻이 설명된다.

\medskip\noindent
(1)은 보조정리 \ref{etale-cohomology-lemma-characterize-finite-locally-constant}와
기본군 장의 정리 \ref{pione-theorem-fundamental-group}에서 따른다.
(2)와 (3)은 바탕 집합 또는 집합의 층에 추가 구조를 주면 곧바로 따른다.
예를 들어, $X_\etale$ 위의 아벨 군의 유한 국소상수층은 집합의 유한
국소상수층 $\mathcal{F}$에 통상적인 공리를 만족하는 사상
$+ : \mathcal{F} \times \mathcal{F} \to \mathcal{F}$를 준 것과 같다.
(1)의 동치는 곱을 곱으로 보내므로 $+$를 대응하는 유한
$\pi_1(X, \overline{x})$-집합 위의 덧셈으로 보낸다.
$\pi_1(X, \overline{x})$-가군은 호환되는 아벨 군 구조를 갖춘
$\pi_1(X, \overline{x})$-집합과 같으므로 (2)를 얻는다.
(3)도 정확히 같은 방식으로 증명한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-031

원문 표현: `profinite topological group`

선택한 번역: `프로유한 위상군`

유한군이라고 단정하면 다른 주장이다. 기본군에 부여된 프로유한 위상을 보존한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-032

원문 표현: `underlying (sheaves of) sets`

선택한 번역: `바탕 집합 또는 집합의 층`

추가하는 것은 아벨 군 또는 가군 구조이며, 기초 구조를 바꾸는 절차가 아니다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-033

원문 표현: `products / addition`

선택한 번역: `곱 / 덧셈`

범주적 곱과 군 연산을 뜻한다. 제품·추가 항목이라는 일상어 선택을 배제한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.


