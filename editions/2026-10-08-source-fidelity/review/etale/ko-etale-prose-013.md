[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-013

`theorem-topological-invariance`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L6354)

정수적 사상·보편 위상동형사상·충만충실성·본질적 전사성·아핀으로의 귀착·붙임·실효적 하강을 전체 논증에 맞게 복원한다. 빠진 성질 (A)의 이름과 코사이클 조건도 되살린다. 두 증명에서 반복되는 귀착 부분을 임의로 줄이지 않고 모두 옮긴다. 마지막 원문이 생략한 세부 사항을 새 증명으로 채우지 않는다.

### 공식 원문

```tex
\label{theorem-topological-invariance}
\begin{reference}
\cite[IV Theorem 18.1.2]{EGA}
\end{reference}
Let $f : X \to Y$ be a morphism of schemes.
Assume $f$ is integral, universally injective and surjective
(i.e., $f$ is a universal homeomorphism, see
Morphisms, Lemma \ref{morphisms-lemma-universal-homeomorphism}).
The functor
$$
V \longmapsto V_X = X \times_Y V
$$
defines an equivalence of categories
$$
\{
\text{schemes }V\text{ \'etale over }Y
\}
\leftrightarrow
\{
\text{schemes }U\text{ \'etale over }X
\}
$$
\end{theorem}

\noindent
We give two proofs. The first uses effectivity of descent
for quasi-compact, separated, \'etale morphisms relative
to surjective integral morphisms. The second uses the material
on properties (A), (B), and (C) discussed earlier in the chapter.

\begin{proof}[First proof]
By Theorem \ref{theorem-etale-topological}
we see that the functor is fully faithful.
It remains to show that the functor is essentially surjective.
Let $U \to X$ be an \'etale morphism of schemes.

\medskip\noindent
Suppose that the result holds if $U$ and $Y$ are affine.
In that case, we choose an affine open covering
$U = \bigcup U_i$ such that each $U_i$ maps
into an affine open of $Y$. By assumption (affine case) we can
find \'etale morphisms $V_i \to Y$ such that $X \times_Y V_i \cong U_i$
as schemes over $X$. Let $V_{i, i'} \subset V_i$
be the open subscheme whose underlying topological space
corresponds to $U_i \cap U_{i'}$. Because we have isomorphisms
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
as schemes over $X$ we see by fully faithfulness that we
obtain isomorphisms
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$ of schemes over $Y$.
We omit the verification that these isomorphisms satisfy the
cocycle condition of Schemes, Section \ref{schemes-section-glueing-schemes}.
Applying Schemes, Lemma \ref{schemes-lemma-glue-schemes}
we obtain a scheme $V \to Y$ by
glueing the schemes $V_i$ along the identifications $\theta_{i, i'}$.
It is clear that $V \to Y$ is \'etale and $X \times_Y V \cong U$
by construction.

\medskip\noindent
Thus it suffices to show the lemma in case $U$ and $Y$ are affine.
Recall that in the proof of Theorem \ref{theorem-etale-topological}
we showed that $U$ comes with a unique descent datum
$(U, \varphi)$ relative to $X/Y$. By
\'Etale Morphisms, Proposition \ref{etale-proposition-effective}
(which applies because $U \to X$ is quasi-compact and separated
as well as \'etale by our reduction to the affine case)
there exists an \'etale morphism $V \to Y$ such that
$X \times_Y V \cong U$ and the proof is complete.
\end{proof}

\begin{proof}[Second proof]
By Theorem \ref{theorem-etale-topological}
we see that the functor is fully faithful.
It remains to show that the functor is essentially surjective.
Let $U \to X$ be an \'etale morphism of schemes.

\medskip\noindent
Suppose that the result holds if $U$ and $Y$ are affine.
In that case, we choose an affine open covering
$U = \bigcup U_i$ such that each $U_i$ maps
into an affine open of $Y$. By assumption (affine case) we can
find \'etale morphisms $V_i \to Y$ such that $X \times_Y V_i \cong U_i$
as schemes over $X$. Let $V_{i, i'} \subset V_i$
be the open subscheme whose underlying topological space
corresponds to $U_i \cap U_{i'}$. Because we have isomorphisms
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
as schemes over $X$ we see by fully faithfulness that we
obtain isomorphisms
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$ of schemes over $Y$.
We omit the verification that these isomorphisms satisfy the
cocycle condition of Schemes, Section \ref{schemes-section-glueing-schemes}.
Applying Schemes, Lemma \ref{schemes-lemma-glue-schemes}
we obtain a scheme $V \to Y$ by
glueing the schemes $V_i$ along the identifications $\theta_{i, i'}$.
It is clear that $V \to Y$ is \'etale and $X \times_Y V \cong U$
by construction.

\medskip\noindent
Thus it suffices to prove that the functor
\begin{equation}
\label{equation-affine-etale}
\{
\text{affine schemes }V\text{ \'etale over }Y
\}
\leftrightarrow
\{
\text{affine schemes }U\text{ \'etale over }X
\}
\end{equation}
is essentially surjective when $X$ and $Y$ are affine.

\medskip\noindent
Let $U \to X$ be an affine scheme \'etale over $X$.
We have to find $V \to Y$ \'etale (and affine) such that $X \times_Y V$
is isomorphic to $U$ over $X$. Note that an \'etale morphism of affines
has universally bounded fibres, see
Morphisms,
Lemmas \ref{morphisms-lemma-etale-locally-quasi-finite} and
\ref{morphisms-lemma-locally-quasi-finite-qc-source-universally-bounded}.
Hence we can do induction on the integer $n$ bounding the degree of the fibres
of $U \to X$. See
Morphisms, Lemma \ref{morphisms-lemma-etale-universally-bounded}
for a description of this integer in the case of an \'etale morphism.
If $n = 1$, then $U \to X$ is an open immersion (see
\'Etale Morphisms, Theorem \ref{etale-theorem-etale-radicial-open}),
and the result is clear. Assume $n > 1$.

\medskip\noindent
By
Lemma \ref{lemma-integral-homeo-onto-image-C}
there exists an \'etale morphism of schemes $W \to Y$ and a
surjective morphism $W_X \to U$ over $X$.
As $U$ is quasi-compact we may replace $W$ by a disjoint union of
finitely many affine opens of $W$, hence we may assume that $W$
is affine as well. Here is a diagram
$$
\xymatrix{
U \ar[d] & U \times_Y W \ar[l] \ar[d] & W_X \amalg R \ar@{=}[l]\\
X \ar[d] & W_X \ar[l] \ar[d] \\
Y & W \ar[l]
}
$$
The disjoint union decomposition arises because by construction the
\'etale morphism of affine schemes $U \times_Y W \to W_X$ has a section.
OK, and now we see that the morphism $R \to X \times_Y W$ is an \'etale
morphism of affine schemes whose fibres have degree universally bounded
by $n - 1$. Hence by induction assumption there exists a scheme
$V' \to W$ \'etale such that $R \cong W_X \times_W V'$.
Taking $V'' = W \amalg V'$ we find a scheme $V''$ \'etale over $W$ whose
base change to $W_X$ is isomorphic to $U \times_Y W$
over $X \times_Y W$.

\medskip\noindent
At this point we can use descent to find $V$ over $Y$ whose base
change to $X$ is isomorphic to $U$ over $X$. Namely, by the fully
faithfulness of the functor (\ref{equation-affine-etale})
corresponding to the universal homeomorphism
$X \times_Y (W \times_Y W) \to (W \times_Y W)$
there exists a unique isomorphism $\varphi : V'' \times_Y W \to W \times_Y V''$
whose base change to $X \times_Y (W \times_Y W)$ is the canonical
descent datum for $U \times_Y W$ over $X \times_Y W$. In particular
$\varphi$ satisfies the cocycle condition. Hence by
Descent, Lemma \ref{descent-lemma-affine}
we see that $\varphi$ is effective (recall that all schemes above are affine).
Thus we obtain $V \to Y$ and an isomorphism $V'' \cong W \times_Y V$
such that the canonical descent datum on $W \times_Y V/W/Y$ agrees
with $\varphi$. Note that $V \to Y$ is \'etale, by
Descent, Lemma \ref{descent-lemma-descending-property-etale}.
Moreover, there is an isomorphism $V_X \cong U$ which comes from
descending the isomorphism
$$
V_X \times_X W_X =
X \times_Y V \times_Y W =
(X \times_Y W) \times_W (W \times_Y V) \cong
W_X  \times_W V'' \cong U \times_Y W
$$
which we have by construction. Some details omitted.
\end{proof}


```

### 이전 번역

```tex
\label{etale-cohomology-theorem-topological-invariance} \begin{reference} \cite[IV Theorem 18.1.2]{EGA} \end{reference}
$f : X \to Y$를 스킴의 사상으로 둡니다. $f$는 정역, 보편적으로 단사 및 전사라고 가정합니다(즉, $f$는 보편적 동형사상이다. 사상, 보조정리 \ref{morphisms-lemma-universal-homeomorphism} 참조). 함자 $$
V \longmapsto V_X = X \times_Y V
$$는 범주의 동치 $$
\{
\text{스킴 }V\text{(}Y\text{ 위에서 에탈)}
\}
\leftrightarrow
\{
\text{스킴 }U\text{(}X\text{ 위에서 에탈)}
\}
$$ \end{theorem}를 정의한다.

\noindent 우리는 두 가지 증거를 제시한다. 첫 번째는 전사 정역 사상에 상대적인 준 컴팩트, 분리, 에탈 사상에 대한 하강의 유효성을 사용한다. 두 번째는 이 장의 앞부분에서 논의한 성질 (), (B), (C)의 자료를 사용한다.

\begin{proof}[첫 번째 증명] 정리 \ref{etale-cohomology-theorem-etale-topological}에 의해 함자가 완전히 충실하다는 것을 알 수 있다. 함자가 본질적으로 전사임을 보여주는 것이 남아 있다. $U \to X$를 스킴의 에탈 사상라고 하자.

\medskip\noindent
$U$와 $Y$가 유사하면 결과가 유지된다고 가정한다.
이 경우, 우리는 개방형 아핀 피복을 선택한다.
$U = \bigcup U_i$ 각 $U_i$가 매핑되도록
$Y$의 아핀 오픈으로. 가정 (아핀 케이스)에 의해 우리는
에탈 사상 $V_i \to Y$를 찾아 $X \times_Y V_i \cong U_i$
$X$에 대해 스킴으로 표시된다. $V_{i, i'} \subset V_i$
기본 위상 공간이 있는 개방형 하위 체계여야 한다.
$U_i \cap U_{i'}$에 해당한다. 왜냐하면 우리는 동형사상
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
스킴 $X$에 대해 우리는 우리가
동형사상 획득
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$의 스킴 위의 $Y$.
우리는 이러한 동형사상이 다음을 만족하는지 확인을 생략한다.
스킴, 절 \ref{schemes-section-glueing-schemes}의 조건.
스킴, 보조정리 \ref{schemes-lemma-glue-schemes} 적용
우리는 다음과 같이 스킴 $V \to Y$를 얻습니다.
접착스킴 $V_i$신분증을 따라$\theta_{i, i'}$.
$V \to Y$는 에탈이고 $X \times_Y V \cong U$임이 분명한다.
건설로.

\medskip\noindent
따라서 $U$과 $Y$이 유사할 경우에는 보조정리를 표시하는 것으로 충분한다.
정리 \ref{etale-cohomology-theorem-etale-topological}의 증명에서 이를 기억하세요.
우리는 $U$가 고유한 하강 데이터와 함께 제공된다는 것을 보여주었습니다.
$(U, \varphi)$는 $X/Y$에 상대적이다. 에 의해
에탈 사상, 명제 \ref{etale-proposition-effective}
($U \to X$이 준컴팩트하고 분리되어 있기 때문에 적용된다.
아핀 케이스로의 축소에 의한 에탈도 마찬가지입니다)
에탈 사상 $V \to Y$이 존재한다.
$X \times_Y V \cong U$ 및 증명이 완료되었다.
\end{proof}

\begin{proof}[두 번째 증명] 정리 \ref{etale-cohomology-theorem-etale-topological}에 의해 함자가 완전히 충실하다는 것을 알 수 있다. 함자가 본질적으로 전사임을 보여주는 것이 남아 있다. $U \to X$를 스킴의 에탈 사상라고 하자.

\medskip\noindent
$U$와 $Y$가 유사하면 결과가 유지된다고 가정한다.
이 경우, 우리는 개방형 아핀 피복을 선택한다.
$U = \bigcup U_i$ 각 $U_i$가 매핑되도록
$Y$의 아핀 오픈으로. 가정 (아핀 케이스)에 의해 우리는
에탈 사상 $V_i \to Y$를 찾아 $X \times_Y V_i \cong U_i$
$X$에 대해 스킴으로 표시된다. $V_{i, i'} \subset V_i$
기본 위상 공간이 있는 개방형 하위 체계여야 한다.
$U_i \cap U_{i'}$에 해당한다. 왜냐하면 우리는 동형사상
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
스킴 $X$에 대해 우리는 우리가
동형사상 획득
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$의 스킴 위의 $Y$.
우리는 이러한 동형사상이 다음을 만족하는지 확인을 생략한다.
스킴, 절 \ref{schemes-section-glueing-schemes}의 조건.
스킴, 보조정리 \ref{schemes-lemma-glue-schemes} 적용
우리는 다음과 같이 스킴 $V \to Y$를 얻습니다.
접착스킴 $V_i$신분증을 따라$\theta_{i, i'}$.
$V \to Y$는 에탈이고 $X \times_Y V \cong U$임이 분명한다.
건설로.

\medskip\noindent 따라서 함자 \begin{equation}
\label{etale-cohomology-equation-affine-etale}
\{
\text{아핀 스킴 }V\text{(}Y\text{ 위에서 에탈)}
\}
\leftrightarrow
\{
\text{아핀 스킴 }U\text{(}X\text{ 위에서 에탈)}
\}
\end{equation}는 $X$와 $Y$가 유사할 때 본질적으로 전사이다.

\medskip\noindent
$U \to X$를 $X$에 대한 아핀 스킴의 에탈로 둡니다.
우리는 $V \to Y$ 에탈 (및 아핀)을 찾아야 $X \times_Y V$
와 동형이다$U$~ 위에$X$. 에탈사상아핀의
보편적으로 제한된 올을 가지고 있다.
사상,
기본형 \ref{morphisms-lemma-etale-locally-quasi-finite} 및
\ref{morphisms-lemma-locally-quasi-finite-qc-source-universally-bounded}.
따라서 우리는 올의 차수를 제한하는 정수 $n$에 대한 귀납법을 수행할 수 있다.
$U \to X$. 보다
사상, 보조정리 \ref{morphisms-lemma-etale-universally-bounded}
에탈 사상의 경우 이 정수에 대한 설명이다.
$n = 1$인 경우 $U \to X$는 열린 몰입입니다(참조:
에탈 사상, 정리 \ref{etale-theorem-etale-radicial-open}),
결과는 분명한다. $n > 1$를 가정한다.

\medskip\noindent
에 의해
보조정리 \ref{etale-cohomology-lemma-integral-homeo-onto-image-C}
스킴 $W \to Y$의 에탈 사상이 있고
전사사상 $W_X \to U$~ 위에$X$.
$U$은 준컴팩트하므로 $W$을 다음의 분리된 합집합으로 대체할 수 있다.
$W$의 유한한 수의 아핀 오픈, 따라서 $W$라고 가정할 수 있다.
역시 친해요. 여기 다이어그램이 있다.
$$
\xymatrix{
U \ar[d] & U \times_Y W \ar[l] \ar[d] & W_X \amalg R \ar@{=}[l]\\
X \ar[d] & W_X \ar[l] \ar[d] \\
Y & W \ar[l]
}
$$
분리된 결합 분해는 구성에 의해 발생한다.
아핀 스킴 $U \times_Y W \to W_X$의 에탈 사상에는 절이 있다.
자, 이제 사상 $R \to X \times_Y W$가 에탈이라는 것을 알 수 있다.
사상 아핀 스킴의 올 차수가 보편적으로 제한됨
$n - 1$로. 따라서 유도 가정에 의해 스킴이 존재한다.
$V' \to W$ 에탈은 $R \cong W_X \times_W V'$과 같습니다.
취득$V'' = W \amalg V'$우리는스킴 $V''$에탈 오버$W$누구의
$W_X$에 대한 기본 변경은 $U \times_Y W$와 동형이다.
$X \times_Y W$ 이상.

\medskip\noindent
이 시점에서 우리는 강하를 사용하여 다음을 찾을 수 있다.$V$~ 위에$Y$누구의 기지
로 변경$X$와 동형이다$U$~ 위에$X$. 즉, 완전히
함자 (\ref{etale-cohomology-equation-affine-etale})의 충실도
보편적 동형론에 해당
$X \times_Y (W \times_Y W) \to (W \times_Y W)$
고유한 동형사상 $\varphi : V'' \times_Y W \to W \times_Y V''$가 존재한다.
$X \times_Y (W \times_Y W)$에 대한 기본 변경이 표준이다.
하강 기준점$U \times_Y W$~ 위에$X \times_Y W$. 특히
$\varphi$는 코사이클 조건을 만족한다. 따라서
하강, 보조정리 \ref{descent-lemma-affine}
$\varphi$가 효과적이라는 것을 알 수 있습니다(위의 모든 스킴은 유사하다는 점을 기억하세요).
따라서 우리는 $V \to Y$ 및 동형사상 $V'' \cong W \times_Y V$를 얻습니다.
$W \times_Y V/W/Y$의 표준 하강 데이터가 일치하도록
$\varphi$로. $V \to Y$는 에탈이다.
하강, 보조정리 \ref{descent-lemma-descending-property-etale}.
게다가, 다음에서 오는 동형사상 $V_X \cong U$가 있다.
동형사상 내림차순
$$
V_X \times_X W_X =
X \times_Y V \times_Y W =
(X \times_Y W) \times_W (W \times_Y V) \cong
W_X  \times_W V'' \cong U \times_Y W
$$
우리는 건설을 통해 가지고 있다. 일부 세부 사항은 생략되었다.
\end{proof}


```

### 수정 번역

```tex
\label{etale-cohomology-theorem-topological-invariance}
\begin{reference}
\cite[IV Theorem 18.1.2]{EGA}
\end{reference}
$f : X \to Y$를 스킴의 사상이라 하자.
$f$가 정수적이고 보편적으로 단사이며 전사라고 가정하자.
(즉, $f$는 보편 위상동형사상이다. 사상 장의 보조정리
\ref{morphisms-lemma-universal-homeomorphism}을 보라.)
함자
$$
V \longmapsto V_X = X \times_Y V
$$
는 다음 범주 동치를 정의한다.
$$
\{
\text{스킴 }V\text{(}Y\text{ 위에서 에탈)}
\}
\leftrightarrow
\{
\text{스킴 }U\text{(}X\text{ 위에서 에탈)}
\}
$$
\end{theorem}

\noindent
두 가지 증명을 제시한다. 첫 번째는 전사 정수적 사상에 대한
준콤팩트 분리 에탈 사상의 하강이 실효적이라는 사실을 이용한다.
두 번째는 이 장에서 앞서 다룬 성질 (A), (B), (C)를 이용한다.

\begin{proof}[첫 번째 증명]
정리 \ref{etale-cohomology-theorem-etale-topological}에 의해 이 함자는 충만충실하다.
이제 본질적 전사성을 보이면 된다. $U \to X$를 스킴의 에탈 사상이라 하자.

\medskip\noindent
$U$와 $Y$가 아핀이면 결과가 성립한다고 가정하자.
각 $U_i$의 상이 $Y$의 어떤 아핀 열린집합에 들어가도록 아핀 열린 피복
$U = \bigcup U_i$를 택하자. 가정한 아핀인 경우의 결과에 의해,
$X$ 위의 스킴으로서 $X \times_Y V_i \cong U_i$가 되도록 하는
에탈 사상 $V_i \to Y$를 찾을 수 있다.
$V_{i, i'} \subset V_i$를 바탕 위상공간이 $U_i \cap U_{i'}$에 대응하는
열린 부분스킴이라 하자. $X$ 위의 스킴 사이에 동형사상
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
이 있으므로, 충만충실성에 의해 $Y$ 위의 스킴의 동형사상
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$를 얻는다.
이 동형사상들이 스킴 장의 \ref{schemes-section-glueing-schemes}절의
코사이클 조건을 만족한다는 확인은 생략한다.
스킴 장의 보조정리 \ref{schemes-lemma-glue-schemes}를 적용하여,
스킴들 $V_i$를 동일시 $\theta_{i, i'}$에 따라 붙이면 스킴 $V \to Y$를 얻는다.
구성에 의해 $V \to Y$는 에탈이고 $X \times_Y V \cong U$임이 분명하다.

\medskip\noindent
따라서 $U$와 $Y$가 아핀인 경우에 이 보조정리를 보이면 충분하다.
정리 \ref{etale-cohomology-theorem-etale-topological}의 증명에서 $U$에 $X/Y$에 대한
유일한 하강 자료 $(U, \varphi)$가 주어진다는 것을 보였음을 상기하자.
에탈 사상 장의 명제 \ref{etale-proposition-effective}에 의해
$X \times_Y V \cong U$가 되는 에탈 사상 $V \to Y$가 존재한다.
이 명제를 적용할 수 있는 것은 아핀인 경우로 귀착했으므로
$U \to X$가 에탈일 뿐 아니라 준콤팩트이고 분리이기 때문이다.
이로써 증명이 끝난다.
\end{proof}

\begin{proof}[두 번째 증명]
정리 \ref{etale-cohomology-theorem-etale-topological}에 의해 이 함자는 충만충실하다.
이제 본질적 전사성을 보이면 된다. $U \to X$를 스킴의 에탈 사상이라 하자.

\medskip\noindent
$U$와 $Y$가 아핀이면 결과가 성립한다고 가정하자.
각 $U_i$의 상이 $Y$의 어떤 아핀 열린집합에 들어가도록 아핀 열린 피복
$U = \bigcup U_i$를 택하자. 가정한 아핀인 경우의 결과에 의해,
$X$ 위의 스킴으로서 $X \times_Y V_i \cong U_i$가 되도록 하는
에탈 사상 $V_i \to Y$를 찾을 수 있다.
$V_{i, i'} \subset V_i$를 바탕 위상공간이 $U_i \cap U_{i'}$에 대응하는
열린 부분스킴이라 하자. $X$ 위의 스킴 사이에 동형사상
$$
X \times_Y V_{i, i'} \cong U_i \cap U_{i'} \cong X \times_Y V_{i', i}
$$
이 있으므로, 충만충실성에 의해 $Y$ 위의 스킴의 동형사상
$\theta_{i, i'} : V_{i, i'} \to V_{i', i}$를 얻는다.
이 동형사상들이 스킴 장의 \ref{schemes-section-glueing-schemes}절의
코사이클 조건을 만족한다는 확인은 생략한다.
스킴 장의 보조정리 \ref{schemes-lemma-glue-schemes}를 적용하여,
스킴들 $V_i$를 동일시 $\theta_{i, i'}$에 따라 붙이면 스킴 $V \to Y$를 얻는다.
구성에 의해 $V \to Y$는 에탈이고 $X \times_Y V \cong U$임이 분명하다.

\medskip\noindent
따라서 $X$와 $Y$가 아핀일 때 다음 함자가 본질적으로 전사임을 보이면 충분하다.
\begin{equation}
\label{etale-cohomology-equation-affine-etale}
\{
\text{아핀 스킴 }V\text{(}Y\text{ 위에서 에탈)}
\}
\leftrightarrow
\{
\text{아핀 스킴 }U\text{(}X\text{ 위에서 에탈)}
\}
\end{equation}

\medskip\noindent
$U \to X$를 $X$ 위에서 에탈인 아핀 스킴이라 하자.
$X \times_Y V$가 $X$ 위에서 $U$와 동형이 되도록 하는
에탈 사상 $V \to Y$를 찾아야 하며, 그 정의역도 아핀이어야 한다.
아핀 스킴 사이의 에탈 사상의 올들은 보편적으로 유계이다.
사상 장의 보조정리 \ref{morphisms-lemma-etale-locally-quasi-finite}와
\ref{morphisms-lemma-locally-quasi-finite-qc-source-universally-bounded}를 보라.
따라서 $U \to X$의 올의 차수를 제한하는 정수 $n$에 관하여 귀납법을 쓸 수 있다.
에탈 사상의 경우 이 정수에 대한 설명은 사상 장의 보조정리
\ref{morphisms-lemma-etale-universally-bounded}를 보라.
$n = 1$이면 $U \to X$는 열린 몰입이다
(에탈 사상 장의 정리 \ref{etale-theorem-etale-radicial-open}).
이 경우 결과는 분명하다. 이제 $n > 1$이라고 가정하자.

\medskip\noindent
보조정리 \ref{etale-cohomology-lemma-integral-homeo-onto-image-C}에 의해 스킴의 에탈 사상
$W \to Y$와 $X$ 위의 전사 사상 $W_X \to U$가 존재한다.
$U$가 준콤팩트이므로 $W$를 $W$의 유한 개의 아핀 열린집합들의 서로소 합으로
바꾸어도 된다. 따라서 $W$ 역시 아핀이라고 가정할 수 있다.
관련 도식은 다음과 같다.
$$
\xymatrix{
U \ar[d] & U \times_Y W \ar[l] \ar[d] & W_X \amalg R \ar@{=}[l]\\
X \ar[d] & W_X \ar[l] \ar[d] \\
Y & W \ar[l]
}
$$
이 서로소 합 분해는 구성에 의해 아핀 스킴의 에탈 사상
$U \times_Y W \to W_X$가 절단을 가지기 때문에 생긴다.
이제 $R \to X \times_Y W$는 올의 차수가 보편적으로 $n - 1$ 이하인
아핀 스킴의 에탈 사상이다. 따라서 귀납 가정에 의해,
$R \cong W_X \times_W V'$가 되도록 하는 에탈 스킴 $V' \to W$가 존재한다.
$V'' = W \amalg V'$로 놓으면 $W$ 위에서 에탈인 스킴 $V''$를 얻는다.
이를 $W_X$로 밑변환하면 $X \times_Y W$ 위에서 $U \times_Y W$와 동형이다.

\medskip\noindent
이제 하강을 이용하여 $Y$ 위의 $V$를 찾을 수 있다. 이를 $X$로 밑변환하면
$X$ 위에서 $U$와 동형이 되어야 한다. 실제로 보편 위상동형사상
$X \times_Y (W \times_Y W) \to (W \times_Y W)$에 대응하는
함자 (\ref{etale-cohomology-equation-affine-etale})의 충만충실성에 의해,
유일한 동형사상 $\varphi : V'' \times_Y W \to W \times_Y V''$가 존재하여
이를 $X \times_Y (W \times_Y W)$로 밑변환한 것은
$X \times_Y W$ 위의 $U \times_Y W$의 표준 하강 자료가 된다.
특히 $\varphi$는 코사이클 조건을 만족한다.
따라서 하강 장의 보조정리 \ref{descent-lemma-affine}에 의해
$\varphi$는 실효적이다. 위의 모든 스킴이 아핀이라는 점을 상기하자.
그러므로 $V \to Y$와 동형사상 $V'' \cong W \times_Y V$를 얻으며,
$W \times_Y V/W/Y$의 표준 하강 자료는 $\varphi$와 일치한다.
하강 장의 보조정리 \ref{descent-lemma-descending-property-etale}에 의해
$V \to Y$는 에탈이다. 또한 동형사상 $V_X \cong U$를 얻는데,
이는 구성에 의해 주어진 다음 동형사상을 하강시켜 얻는다.
$$
V_X \times_X W_X =
X \times_Y V \times_Y W =
(X \times_Y W) \times_W (W \times_Y V) \cong
W_X  \times_W V'' \cong U \times_Y W
$$
일부 세부 사항은 생략했다.
\end{proof}


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-064

원문 표현: `integral morphism`

선택한 번역: `정수적 사상`

정역은 환/스킴의 integrality와 혼동될 수 있다. 여기서는 사상의 integral 조건이며 전사·보편 단사와 함께 보편 위상동형을 특징짓는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-065

원문 표현: `universal homeomorphism`

선택한 번역: `보편 위상동형사상`

모든 밑변환에서의 위상적 성질이다. 스킴 동형사상이라는 더 강한 주장으로 옮기지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-066

원문 표현: `fully faithful / essentially surjective`

선택한 번역: `충만충실 / 본질적 전사`

이미 증명된 충만충실성과 남은 본질적 전사성을 구별한다. 충실성만으로 약화하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-067

원문 표현: `affine`

선택한 번역: `아핀`

유사하거나 친한이라는 일상 뜻이 아니다. 두 증명의 귀착 가정과 후반의 유한 열린 피복에서 같은 수학적 조건으로 옮긴다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-068

원문 표현: `effectivity / descent datum`

선택한 번역: `실효성 / 하강 자료`

주어진 하강 자료가 실제 대상에서 생긴다는 조건이다. 효과나 기준점이라는 말로 바꾸지 않는다. 정확한 한국어 어형의 학술 용례는 이 검사에서 독립적으로 입증하지 못했다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-069

원문 표현: `identifications / gluing`

선택한 번역: `동일시 / 붙임`

겹침 위의 동형사상에 따라 스킴을 붙이는 것이다. 신분증이나 접착이라는 일상적 의미가 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-070

원문 표현: `cocycle condition`

선택한 번역: `코사이클 조건`

기존 번역에서 빠진 조건 이름을 복원한다. 확인은 원문대로 생략하고 새로운 증명을 추가하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-071

원문 표현: `universally bounded fibres`

선택한 번역: `올들의 보편적 유계성`

올의 차수에 주어진 n이라는 상계에 관한 귀납법으로 연결한다. n-1로 감소하는 단계와 보편적 한정을 유지한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-072

원문 표현: `section / disjoint union decomposition`

선택한 번역: `절단 / 서로소 합 분해`

에탈 사상의 절단으로 생기는 분해이다. 층의 국소 절단이나 책의 절과 혼동하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-073

원문 표현: `base change`

선택한 번역: `밑변환`

X, W_X 등 각 밑을 구별하여 옮긴다. 군사기지나 기초 교체라는 일상 뜻으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-074

원문 표현: `unique isomorphism / canonical descent datum`

선택한 번역: `유일한 동형사상 / 표준 하강 자료`

충만충실성이 주는 유일성과 코사이클 조건의 역할을 보존한다. 존재만 남기거나 추가 유일성 조건을 만들지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-075

원문 표현: `Some details omitted`

선택한 번역: `일부 세부 사항은 생략했다`

원문의 생략 범위를 정확히 드러낸다. 번역자가 보충한 증명을 원문의 것으로 제시하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


