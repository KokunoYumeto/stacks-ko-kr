[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-027

`section-blow-up-h`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23527)

거의 블로업은 폭발할 뻔했다는 뜻이 아니라 네 조건으로 정의된 개념이다. 국소 주아이디얼, 지지, 고유성·유한 표시, 충만충실성과 본질적 상을 각각 복원한다.

### 공식 원문

```tex
\section{Almost blow up squares and the h topology}
\label{section-blow-up-h}

\noindent
In this section we continue the discussion in
More on Flatness, Section \ref{flat-section-blow-up-h}.
For the convenience of the reader we recall that an
almost blow up square is a commutative diagram
\begin{equation}
\label{equation-almost-blow-up-square}
\vcenter{
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
}
\end{equation}
of schemes satisfying the following conditions:
\begin{enumerate}
\item $Z \to X$ is a closed immersion of finite presentation,
\item $E = b^{-1}(Z)$ is a locally principal closed subscheme of $X'$,
\item $b$ is proper and of finite presentation,
\item the closed subscheme $X'' \subset X'$ cut out by the quasi-coherent
ideal of sections of $\mathcal{O}_{X'}$ supported on $E$
(Properties, Lemma \ref{properties-lemma-sections-supported-on-closed-subset})
is the blow up of $X$ in $Z$.
\end{enumerate}
It follows that the morphism $b$ induces an isomorphism
$X' \setminus E \to X \setminus Z$.

\medskip\noindent
We are going to give a criterion for ``h sheafiness'' for
objects in the derived category of the big fppf site
$(\Sch/S)_{fppf}$ of a scheme $S$. On the same underlying category
we have a second topology, namely the h topology
(More on Flatness, Section \ref{flat-section-h}).
Recall that fppf coverings are h coverings
(More on Flatness, Lemma \ref{flat-lemma-zariski-h}). Hence we may
consider the morphism
$$
\epsilon : (\Sch/S)_h \longrightarrow (\Sch/S)_{fppf}
$$
See Cohomology on Sites, Section \ref{sites-cohomology-section-compare}.
In particular, we have a fully faithful functor
$$
R\epsilon_* : D((\Sch/S)_h) \longrightarrow D((\Sch/S)_{fppf})
$$
and we can ask: what is the essential image of this functor?


```

### 이전 번역

```tex
\section{거의 폭발할 뻔한 사각형과 h 위상} \label{etale-cohomology-section-blow-up-h}

\noindent
이 절에서 우리는 다음과 같은 논의를 계속한다.
평탄도에 대한 자세한 내용은 절 \ref{flat-section-blow-up-h}이다.
독자의 편의를 위해 우리는
거의 폭발할 뻔한 사각형은 가환 도식
\begin{equation}
\label{etale-cohomology-equation-almost-blow-up-square}
\vcenter{
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
}
\end{equation}
다음 조건을 만족하는 스킴의 경우:
\begin{enumerate}
\item $Z \to X$는 유한 표현의 닫힌 몰입이다.
\item $E = b^{-1}(Z)$는 $X'$의 로컬 주요 폐쇄 하위 체계이다.
\item $b$는 적절하고 유한한 표현이다.
\item 준일관된 방식으로 잘라낸 폐쇄형 하위 체계 $X'' \subset X'$
아이디얼의 절의 $\mathcal{O}_{X'}$는 $E$에서 지원된다.
(성질, 보조정리 \ref{properties-lemma-sections-supported-on-closed-subset})
폭발이다$X$~에$Z$.
\end{enumerate}
사상 $b$는 동형사상을 유도한다.
$X' \setminus E \to X \setminus Z$.

\medskip\noindent
우리는 "h-층 조건"에 대한 기준을 제시할 것이다.
큰 fppf 사이트의 유도 범주에 있는 개체
$(\Sch/S)_{fppf}$의 스킴 $S$. 동일한 기본 범주
두 번째 위상, 즉 h 위상이 있다.
(평탄도에 대한 자세한 내용, 절 \ref{flat-section-h}).
fppf 피복은 h 피복라는 점을 기억하세요.
(평탄도에 대한 자세한 내용, 보조정리 \ref{flat-lemma-zariski-h}). 그러므로 우리는
사상을 고려해보세요
$$
\epsilon : (\Sch/S)_h \longrightarrow (\Sch/S)_{fppf}
$$
사이트, 절 \ref{sites-cohomology-section-compare}의 코호몰로지를 참조하라.
특히, 우리는 완전히 충실한 함자
$$
R\epsilon_* : D((\Sch/S)_h) \longrightarrow D((\Sch/S)_{fppf})
$$
그리고 우리는 질문할 수 있습니다: 이 함자의 본질적인 이미지는 무엇입니까?


```

### 수정 번역

```tex
\section{거의 블로업 사각형과 h 위상}
\label{etale-cohomology-section-blow-up-h}

\noindent
이 절에서는 평탄성에 관한 추가 내용 장의 절 \ref{flat-section-blow-up-h}의 논의를 계속한다.
독자의 편의를 위해 거의 블로업 사각형의 정의를 상기하자.
이는 다음 조건을 만족하는 스킴들의 가환그림이다.
\begin{equation}
\label{etale-cohomology-equation-almost-blow-up-square}
\vcenter{
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
}
\end{equation}
\begin{enumerate}
\item $Z \to X$는 유한 표시인 닫힌 몰입이다.
\item $E = b^{-1}(Z)$는 $X'$의, 국소적으로 주아이디얼로 정의되는 닫힌 부분스킴이다.
\item $b$는 고유하며 유한 표시이다.
\item $E$ 위에 지지를 갖는 $\mathcal{O}_{X'}$의 절단들로 이루어진 준연접
아이디얼로 정의되는 닫힌 부분스킴 $X'' \subset X'$는
(성질 장의 보조정리 \ref{properties-lemma-sections-supported-on-closed-subset} 참조)
$Z$를 중심으로 한 $X$의 블로업이다.
\end{enumerate}
따라서 사상 $b$는 동형사상 $X' \setminus E \to X \setminus Z$를 유도한다.

\medskip\noindent
스킴 $S$의 큰 fppf 사이트 $(\Sch/S)_{fppf}$의 유도 범주에 속하는 대상에 대해
``h 층 조건''의 판정 기준을 제시하고자 한다.
같은 기저 범주에는 두 번째 위상인 h 위상이 있다.
평탄성에 관한 추가 내용 장의 절 \ref{flat-section-h}를 보라.
fppf 피복은 h 피복임을 상기하자.
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-zariski-h}를 보라.
따라서 사상
$$
\epsilon : (\Sch/S)_h \longrightarrow (\Sch/S)_{fppf}
$$
을 생각할 수 있다. 사이트 위의 코호몰로지 장의 절
\ref{sites-cohomology-section-compare}를 보라.
특히 충만충실 함자
$$
R\epsilon_* : D((\Sch/S)_h) \longrightarrow D((\Sch/S)_{fppf})
$$
가 있으며, 이 함자의 본질적 상이 무엇인지 물을 수 있다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-115

원문 표현: `almost blow up`

선택한 번역: `거의 블로업`

거의는 바로 아래 네 조건으로 정의된 수학적 명칭의 일부이다. 미래의 폭발을 예견하는 부사가 아니다. 독립 한국어 전거가 확보되지 않아 정의와 기존 블로업 표기에 근거한 잠정 선택으로 기록한다.

#### KO-ETALE-CHOICE-116

원문 표현: `locally principal closed subscheme`

선택한 번역: `국소적으로 주아이디얼로 정의되는 닫힌 부분스킴`

주요/중요한이라는 오역을 배제하고 principal의 아이디얼 생성 조건을 한국어로 풀었다. 원문의 개념을 설명한 것으로 새로운 가정이 아니다.

#### KO-ETALE-CHOICE-117

원문 표현: `sections supported on E`

선택한 번역: `E 위에 지지를 갖는 절단`

절은 책의 장절이 아니고 support는 후원이나 지원이 아니다. 대한수학회의 global section(대역적인 절단)과 해당 공식 아이디얼 정의를 함께 참조했다.

#### KO-ETALE-CHOICE-118

원문 표현: `proper and of finite presentation`

선택한 번역: `고유하며 유한 표시`

적절하다/유한한 표현이라는 일반어를 피하고 두 독립된 사상 조건을 보존했다.

#### KO-ETALE-CHOICE-119

원문 표현: `fully faithful / essential image`

선택한 번역: `충만충실 / 본질적 상`

충실성 하나로 약화하지 않는다. essential은 필수 물품을 뜻하지 않으며 범주론적 상이다. 전체 문장을 원문의 함자와 연결했다.


