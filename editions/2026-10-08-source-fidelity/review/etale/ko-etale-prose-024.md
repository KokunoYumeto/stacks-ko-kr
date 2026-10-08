[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-024

`lemma-blow-up-square-cohomological-descent`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23315)

유한형 준연접 아이디얼, 아래로 유계인 단사 층 복합체, 수반, 완전성, 유사동형사상 및 줄기 계산을 완전한 증명으로 복원한다. 단순한 준동형사상과 유사동형사상의 혼동을 피한다.

### 공식 원문

```tex
\label{lemma-blow-up-square-cohomological-descent}
Let $X$ be a scheme and let $Z \subset X$ be a closed subscheme
cut out by a quasi-coherent ideal of finite type. Consider the
corresponding blow up square
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
For $K \in D^+(X_\etale)$ with torsion cohomology sheaves
we have a distinguished triangle
$$
K \to Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E) \to K[1]
$$
in $D(X_\etale)$ where $c = i \circ \pi = b \circ j$.
\end{lemma}

\begin{proof}
The notation $K|_{X'}$ stands for $b_{small}^{-1}K$.
Choose a bounded below complex $\mathcal{F}^\bullet$
of abelian sheaves representing $K$. Observe that
$i_*(\mathcal{F}^\bullet|_Z)$ represents $Ri_*(K|_Z)$
because $i_*$ is exact
(Proposition \ref{proposition-finite-higher-direct-image-zero}).
Choose a quasi-isomorphism
$b_{small}^{-1}\mathcal{F}^\bullet \to \mathcal{I}^\bullet$
where $\mathcal{I}^\bullet$ is a bounded below complex of injective
abelian sheaves on $X'_\etale$. This map is adjoint to a map
$\mathcal{F}^\bullet \to b_*(\mathcal{I}^\bullet)$ and
$b_*(\mathcal{I}^\bullet)$ represents $Rb_*(K|_{X'})$.
We have $\pi_*(\mathcal{I}^\bullet|_E) = (b_*\mathcal{I}^\bullet)|_Z$
by Lemma \ref{lemma-proper-base-change-f-star} and by
Lemma \ref{lemma-proper-base-change} this complex represents
$R\pi_*(K|_E)$. Hence the map
$$
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E)
$$
is represented by the surjective map of bounded below complexes
$$
i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)
\to
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)
$$
To get our distinguished triangle it suffices to show that
the canonical map
$\mathcal{F}^\bullet \to i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)$
maps quasi-isomorphically onto the kernel of the map
of complexes displayed above (namely a short exact sequence
of complexes determines a distinguished triangle in the derived
category, see
Derived Categories, Section \ref{derived-section-canonical-delta-functor}).
We may check this on stalks at a geometric point $\overline{x}$ of $X$.
If $\overline{x}$ is not in $Z$, then $X' \to X$ is an isomorphism
over an open neighbourhood of $\overline{x}$. Thus, if $\overline{x}'$
denotes the corresponding geometric point of $X'$ in this case, then
we have to show that
$$
\mathcal{F}^\bullet_{\overline{x}} \to \mathcal{I}^\bullet_{\overline{x}'}
$$
is a quasi-isomorphism. This is true by our choice of $\mathcal{I}^\bullet$.
If $\overline{x}$ is in $Z$, then
$b_(\mathcal{I}^\bullet)_{\overline{x}} \to 
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)_{\overline{x}}$
is an isomorphism of complexes of abelian groups. Hence the
kernel is equal to
$i_*(\mathcal{F}^\bullet|_Z)_{\overline{x}} =
\mathcal{F}^\bullet_{\overline{x}}$ as desired.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-cohomological-descent}
$X$를 스킴으로 두고 $Z \subset X$를 폐쇄형 하위 체계로 둡니다.
유한 유형의 준일관성 아이디얼로 잘라냅니다. 다음을 고려하라.
해당 폭발 사각형
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
비틀림이 있는 $K \in D^+(X_\etale)$의 경우 코호몰로지 층
우리에겐 뚜렷한 삼각형이 있다
$$
K \to Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E) \to K[1]
$$
$D(X_\etale)$ 여기서 $c = i \circ \pi = b \circ j$이다.
\end{lemma}

\begin{proof}
$K|_{X'}$ 표기는 $b_{small}^{-1}K$을 의미한다.
아래 경계를 선택하세요. 복합체 $\mathcal{F}^\bullet$
$K$을 나타내는 아벨 층이다. 그것을 관찰하십시오
$i_*(\mathcal{F}^\bullet|_Z)$는 $Ri_*(K|_Z)$을 나타냅니다.
$i_*$이 정확하기 때문이다.
(명제 \ref{etale-cohomology-proposition-finite-higher-direct-image-zero}).
준동형사상을 선택하세요.
$b_{small}^{-1}\mathcal{F}^\bullet \to \mathcal{I}^\bullet$
여기서 $\mathcal{I}^\bullet$는 단사의 복합체 아래 경계이다.
아벨 층 - $X'_\etale$. 이 지도는 지도와 인접해 있다.
$\mathcal{F}^\bullet \to b_*(\mathcal{I}^\bullet)$ 그리고
$b_*(\mathcal{I}^\bullet)$는 $Rb_*(K|_{X'})$을 나타냅니다.
우리는 $\pi_*(\mathcal{I}^\bullet|_E) = (b_*\mathcal{I}^\bullet)|_Z$
보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star} 및
보조정리 \ref{etale-cohomology-lemma-proper-base-change} 이 복합체는 다음을 나타냅니다.
$R\pi_*(K|_E)$. 그러므로 지도
$$
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E)
$$
아래 경계 복합체의 전사 맵으로 표시된다.
$$
i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)
\to
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)
$$
우리의 구별되는 삼각형을 얻으려면 다음을 보여주면 충분한다.
정식 지도
$\mathcal{F}^\bullet \to i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)$
지도의 핵에 준동형적으로 매핑된다.
위에 표시된 복합체(즉, 짧은 완전열
복합체의 파생된 삼각형을 결정합니다
범주, 참조
유도 범주, 절 \ref{derived-section-canonical-delta-functor}).
우리는 이것을 확인할 수 있습니다줄기에기하점 $\overline{x}$~의$X$.
$\overline{x}$가 $Z$에 없으면 $X' \to X$는 동형사상이다.
$\overline{x}$의 열린 동네 위에 있다. 따라서 $\overline{x}'$
이 경우에는 $X'$의 해당 기하점을 나타냅니다.
우리는 그것을 보여줘야 해
$$
\mathcal{F}^\bullet_{\overline{x}} \to \mathcal{I}^\bullet_{\overline{x}'}
$$
준동형사상이다. $\mathcal{I}^\bullet$을 선택하면 이는 사실이다.
$\overline{x}$가 $Z$에 있는 경우
$b_(\mathcal{I}^\bullet)_{\overline{x}} \to 
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)_{\overline{x}}$
은 아벨 군의 복합체의 동형사상이다. 따라서
핵은 다음과 같습니다.
$i_*(\mathcal{F}^\bullet|_Z)_{\overline{x}} =
\mathcal{F}^\bullet_{\overline{x}}$ 원하는 대로.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-cohomological-descent}
$X$를 스킴이라 하고, $Z \subset X$를 유한형 준연접 아이디얼로 정의되는
닫힌 부분스킴이라 하자. 이에 대응하는 블로업 사각형
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
을 생각하자. 꼬임 코호몰로지층을 갖는 $K \in D^+(X_\etale)$에 대해,
$D(X_\etale)$에는 구별 삼각형
$$
K \to Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E) \to K[1]
$$
이 있다. 여기서 $c = i \circ \pi = b \circ j$이다.
\end{lemma}

\begin{proof}
$K|_{X'}$는 $b_{small}^{-1}K$를 나타내는 표기이다.
$K$를 나타내는, 아래로 유계인 아벨 층들의 복합체 $\mathcal{F}^\bullet$를 택하자.
$i_*$가 완전하므로 $i_*(\mathcal{F}^\bullet|_Z)$는 $Ri_*(K|_Z)$를 나타낸다.
명제 \ref{etale-cohomology-proposition-finite-higher-direct-image-zero}를 보라.
유사동형사상(quasi-isomorphism)
$b_{small}^{-1}\mathcal{F}^\bullet \to \mathcal{I}^\bullet$를 택하자.
여기서 $\mathcal{I}^\bullet$는 $X'_\etale$ 위의 단사 아벨 층들로 이루어진,
아래로 유계인 복합체이다. 수반에 의해 이 사상에 대응하는 사상은
$\mathcal{F}^\bullet \to b_*(\mathcal{I}^\bullet)$이며,
$b_*(\mathcal{I}^\bullet)$는 $Rb_*(K|_{X'})$를 나타낸다.
보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star}에 의해
$\pi_*(\mathcal{I}^\bullet|_E) = (b_*\mathcal{I}^\bullet)|_Z$이고,
보조정리 \ref{etale-cohomology-lemma-proper-base-change}에 의해 이 복합체는
$R\pi_*(K|_E)$를 나타낸다. 따라서 사상
$$
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \to Rc_*(K|_E)
$$
은 아래로 유계인 복합체들의 전사 사상
$$
i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)
\to
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)
$$
으로 나타난다.
원하는 구별 삼각형을 얻으려면, 표준 사상
$\mathcal{F}^\bullet \to i_*(\mathcal{F}^\bullet|_Z) \oplus
b_*(\mathcal{I}^\bullet)$가 위에 표시한 복합체 사상의 핵으로 가는
유사동형사상을 유도함을 보이면 충분하다.
실제로 복합체들의 짧은 완전열은 유도 범주에서 구별 삼각형을 결정한다.
유도 범주 장의 절 \ref{derived-section-canonical-delta-functor}를 보라.
이는 $X$의 기하점 $\overline{x}$에서의 줄기에서 확인할 수 있다.
$\overline{x}$가 $Z$에 속하지 않으면, $X' \to X$는
$\overline{x}$의 열린 근방 위에서 동형사상이다.
이 경우 $\overline{x}'$를 $X'$의 대응하는 기하점이라 하면,
$$
\mathcal{F}^\bullet_{\overline{x}} \to \mathcal{I}^\bullet_{\overline{x}'}
$$
가 유사동형사상임을 보이면 된다. 이는 $\mathcal{I}^\bullet$의 선택에 의해 성립한다.
$\overline{x}$가 $Z$에 속하면,
$b_(\mathcal{I}^\bullet)_{\overline{x}} \to
i_*\left(b_*(\mathcal{I}^\bullet)|_Z\right)_{\overline{x}}$는
아벨 군들의 복합체 사이의 동형사상이다. 따라서 그 핵은
$i_*(\mathcal{F}^\bullet|_Z)_{\overline{x}} =
\mathcal{F}^\bullet_{\overline{x}}$와 같으므로 원하는 결론을 얻는다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 원문의 b_(I) 표기는 b_*가 빠진 것으로 보이지만 공식 표기 그대로 보존한다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-104

원문 표현: `quasi-coherent ideal of finite type`

선택한 번역: `유한형 준연접 아이디얼`

coherent sheaf의 사전 어형은 연접층이다. 유한형이라는 조건을 삭제하지 않고, 준연접과 일관성이라는 일상 뜻을 구별한다. quasi-coherent 전체의 외부 한국어 용례는 이 사전 조회만으로 입증되지 않는다.

#### KO-ETALE-CHOICE-105

원문 표현: `bounded below / injective abelian sheaves`

선택한 번역: `아래로 유계 / 단사 아벨 층`

bound를 선택하라는 명령문으로 바꾸지 않는다. 복합체의 차수에 관한 유계성과 각 층의 단사성을 동시에 보존한다.

#### KO-ETALE-CHOICE-106

원문 표현: `quasi-isomorphism`

선택한 번역: `유사동형사상(quasi-isomorphism)`

대한수학회는 homomorphism을 준동형사상으로 제시하므로 무표지 준동형사상과 구별한다. quasi-isomorphism 조회는 비어 있었다. 코호몰로지 동형을 유도하는 사상의 뜻을 유지하는 잠정 어형이며, 독립 한국어 학술 표준을 확인했다는 주장은 하지 않는다.

#### KO-ETALE-CHOICE-107

원문 표현: `adjoint to a map`

선택한 번역: `수반에 의해 대응하는 사상`

대한수학회의 adjoint functor와 adjoint map 항목을 읽었다. 이 문맥의 함자 수반에 따른 대응이며 지리적으로 인접한 지도가 아니다.

#### KO-ETALE-CHOICE-108

원문 표현: `exact / short exact sequence`

선택한 번역: `완전 / 짧은 완전열`

대한수학회의 exact sequence는 완전열이다. 일반적인 정확성이나 단순한 짧은 사상열이 아니라 원문의 호몰로지적 완전성을 보존한다.

#### KO-ETALE-CHOICE-109

원문 표현: `distinguished triangle`

선택한 번역: `구별 삼각형`

유도 범주의 지정된 삼각형을 뜻한다. 뚜렷한이라는 일상 형용사를 쓰지 않는다. 이 어형의 독립 한국어 학술 전거는 아직 확인하지 못했으며 기존 번역의 용어 계열을 명료화한 잠정 선택이다.


