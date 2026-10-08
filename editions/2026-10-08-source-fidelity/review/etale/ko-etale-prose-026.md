[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-026

`lemma-blow-up-square-equivalence`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23437)

두 차례 열거된 대상·사상·양립 조건과 존재 결론, 수반 사상 및 삼각형의 사상 논증을 모두 복원한다. 인접 항목은 수반을 뜻하지 않는다. 공식 원문의 여러 수학적 이상은 별도로 기록하고 고치지 않는다.

### 공식 원문

```tex
\label{lemma-blow-up-square-equivalence}
Let $X$ be a scheme and let $Z \subset X$ be a closed subscheme
cut out by a quasi-coherent ideal of finite type. Consider the
corresponding blow up square
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
Suppose given
\begin{enumerate}
\item an object $K'$ of $D^+(X'_\etale)$ with torsion cohomology sheaves,
\item an object $L$ of $D^+(Z_\etale)$ with torsion cohomology sheaves, and
\item an isomorphism $\gamma : K'|_E \to L|_E$.
\end{enumerate}
Then there exists an object $K$ of $D^+(X_\etale)$
and isomorphisms $f : K|_{X'} \to K'$, $g : K|_Z \to L$ such
that $\gamma = g|_E \circ f^{-1}|_E$.
Moreover, given
\begin{enumerate}
\item an object $M$ of $D^+(X_\etale)$ with torsion cohomology sheaves,
\item a morphism $\alpha : K' \to M|_{X'}$ of $D(X'_\etale)$,
\item a morphism $\beta : L \to M|_Z$ of $D(Z_\etale)$,
\end{enumerate}
such that
$$
\alpha|_E  = \beta|_E \circ \gamma.
$$
Then there exists a morphism $M \to K$ in $D(X_\etale)$
whose restriction to $X'$ is $a \circ f$
and whose restriction to $Z$ is $b \circ g$.
\end{lemma}

\begin{proof}
If $K$ exists, then Lemma \ref{lemma-blow-up-square-cohomological-descent}
tells us a distinguished triangle that it fits in. Thus we simply choose
a distinguished triangle
$$
K \to Ri_*(L) \oplus Rb_*(K') \to Rc_*(L|_E) \to K[1]
$$
where $c = i \circ \pi = b \circ j$. Here the map $Ri_*(L) \to Rc_*(L|_E)$
is $Ri_*$ applied to the adjunction mapping $E \to R\pi_*(L|_E)$.
The map $Rb_*(K') \to Rc_*(L|_E)$ is the composition of the canonical map
$Rb_*(K') \to Rc_*(K'|_E)) = R$ and $Rc_*(\gamma)$.
The maps $g$ and $f$ of the statement of the lemma are the adjoints
of these maps. If we restrict this distinguished triangle to $Z$
then the map $Rb_*(K) \to Rc_*(L|_E)$ becomes an isomorphism
by the base change theorem (Lemma \ref{lemma-proper-base-change}) and hence
the map $g : K|_Z \to L$ is an isomorphism.
Looking at the distinguished triangle we see that $f : K|_{X'} \to K'$
is an isomorphism over $X' \setminus E = X \setminus Z$.
Moreover, we have $\gamma \circ f|_E = g|_E$ by construction.
Then since $\gamma$ and $g$ are isomorphisms we conclude
that $f$ induces isomorphisms on stalks at geometric points of $E$
as well. Thus $f$ is an isomorphism.

\medskip\noindent
For the final statement, we may replace $K'$ by $K|_{X'}$,
$L$ by $K|_Z$, and $\gamma$ by the canonical identification.
Observe that $\alpha$ and $\beta$ induce a commutative square
$$
\xymatrix{
K \ar[r] \ar@{..>}[d] &
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \ar[r] \ar[d]_{\beta \oplus \alpha} &
Rc_*(K|_E) \ar[r] \ar[d]_{\alpha|_E} &
K[1] \ar@{..>}[d] \\
M \ar[r] &
Ri_*(M|_Z) \oplus Rb_*(M|_{X'}) \ar[r] &
Rc_*(M|_E) \ar[r] &
M[1]
}
$$
Thus by the axioms of a derived category we get a dotted
arrow producing a morphism of distinguished triangles.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-equivalence}
$X$를 스킴으로 두고 $Z \subset X$를 폐쇄형 하위 체계로 둡니다.
유한 유형의 준일관성 아이디얼로 잘라냅니다. 다음을 고려하라.
해당 폭발 사각형
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
주어진다고 가정하자
\begin{enumerate}
\item 대상 $K'$ 중 꼬임 코호몰로지층을 갖는 $D^+(X'_\etale)$의 것,
\item 대상 $L$ 중 꼬임 코호몰로지층을 갖는 $D^+(Z_\etale)$의 것, 그리고
\item 동형사상 $\gamma : K'|_E \to L|_E$.
\end{enumerate}
그러면 객체가 존재합니다$K$~의$D^+(X_\etale)$
및 동형사상 $f : K|_{X'} \to K'$, $g : K|_Z \to L$ 등
그 $\gamma = g|_E \circ f^{-1}|_E$.
게다가 주어진
\begin{enumerate}
\item 대상 $M$ 중 꼬임 코호몰로지층을 갖는 $D^+(X_\etale)$의 것,
\item 사상 $\alpha : K' \to M|_{X'}$ $D(X'_\etale)$,
\item 사상 $\beta : L \to M|_Z$ $D(Z_\etale)$,
\end{enumerate}
그렇게
$$
\alpha|_E  = \beta|_E \circ \gamma.
$$
그런 다음 존재한다.사상 $M \to K$~에$D(X_\etale)$
$X'$에 대한 제한은 $a \circ f$이다.
$Z$에 대한 제한은 $b \circ g$이다.
\end{lemma}

\begin{proof}
$K$이 존재하는 경우 보조정리 \ref{etale-cohomology-lemma-blow-up-square-cohomological-descent}
그것이 들어맞는 뚜렷한 삼각형을 알려줍니다. 따라서 우리는 간단히 선택한다.
구별되는 삼각형
$$
K \to Ri_*(L) \oplus Rb_*(K') \to Rc_*(L|_E) \to K[1]
$$
여기서 $c = i \circ \pi = b \circ j$. 여기 지도가 있다. $Ri_*(L) \to Rc_*(L|_E)$
~이다$Ri_*$부속물 매핑에 적용됨$E \to R\pi_*(L|_E)$.
맵 $Rb_*(K') \to Rc_*(L|_E)$은 표준 맵의 구성이다.
$Rb_*(K') \to Rc_*(K'|_E)) = R$ 및 $Rc_*(\gamma)$.
보조정리 명령문의 $g$ 및 $f$ 맵은 인접 항목이다.
이 지도들 중. 이 구별된 삼각형을 $Z$로 제한하면
그러면 지도 $Rb_*(K) \to Rc_*(L|_E)$는 동형사상이 된다.
기본 변경 정리 (보조정리 \ref{etale-cohomology-lemma-proper-base-change})에 의해
지도 $g : K|_Z \to L$는 동형사상이다.
구별된 삼각형을 보면 $f : K|_{X'} \to K'$
$X' \setminus E = X \setminus Z$에 대한 동형사상이다.
게다가, 우리는 $\gamma \circ f|_E = g|_E$을 구축하고 있다.
그런 다음 $\gamma$ 및 $g$가 동형사상이므로 결론을 내립니다.
$f$는 $E$의 기하점에서 줄기에 동형사상을 유도한다.
또한. 따라서 $f$은 동형사상이다.

\medskip\noindent 마지막 문장의 경우 $K'$를 $K|_{X'}$로, $L$를 $K|_Z$로, $\gamma$을 정식 식별로 바꿀 수 있다. $\alpha$ 및 $\beta$는 교환 사각형 $$
\xymatrix{
K \ar[r] \ar@{..>}[d] &
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \ar[r] \ar[d]_{\beta \oplus \alpha} &
Rc_*(K|_E) \ar[r] \ar[d]_{\alpha|_E} &
K[1] \ar@{..>}[d] \\
M \ar[r] &
Ri_*(M|_Z) \oplus Rb_*(M|_{X'}) \ar[r] &
Rc_*(M|_E) \ar[r] &
M[1]
}
$$을 유도한다. 따라서 유도 범주의 공리에 의해 구별되는 삼각형의 사상을 생성하는 점선 화살표를 얻습니다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-equivalence}
$X$를 스킴이라 하고, $Z \subset X$를 유한형 준연접 아이디얼로 정의되는
닫힌 부분스킴이라 하자. 이에 대응하는 블로업 사각형
$$
\xymatrix{
E \ar[d]_\pi \ar[r]_j & X' \ar[d]^b \\
Z \ar[r]^i & X
}
$$
을 생각하자. 다음이 주어졌다고 하자.
\begin{enumerate}
\item 꼬임 코호몰로지층을 갖는 $D^+(X'_\etale)$의 대상 $K'$,
\item 꼬임 코호몰로지층을 갖는 $D^+(Z_\etale)$의 대상 $L$,
\item 동형사상 $\gamma : K'|_E \to L|_E$.
\end{enumerate}
그러면 $D^+(X_\etale)$의 대상 $K$와 동형사상들
$f : K|_{X'} \to K'$, $g : K|_Z \to L$이 존재하여
$\gamma = g|_E \circ f^{-1}|_E$가 성립한다.
또한 다음이 주어졌다고 하자.
\begin{enumerate}
\item 꼬임 코호몰로지층을 갖는 $D^+(X_\etale)$의 대상 $M$,
\item $D(X'_\etale)$의 사상 $\alpha : K' \to M|_{X'}$,
\item $D(Z_\etale)$의 사상 $\beta : L \to M|_Z$.
\end{enumerate}
이들이
$$
\alpha|_E  = \beta|_E \circ \gamma.
$$
를 만족하면, $D(X_\etale)$에 사상 $M \to K$가 존재하여
그 $X'$로의 제한은 $a \circ f$이고 $Z$로의 제한은 $b \circ g$이다.
\end{lemma}

\begin{proof}
$K$가 존재하면 보조정리 \ref{etale-cohomology-lemma-blow-up-square-cohomological-descent}에 의해
그것이 들어가는 구별 삼각형을 알 수 있다. 따라서 구별 삼각형
$$
K \to Ri_*(L) \oplus Rb_*(K') \to Rc_*(L|_E) \to K[1]
$$
을 택하면 된다. 여기서 $c = i \circ \pi = b \circ j$이다.
사상 $Ri_*(L) \to Rc_*(L|_E)$는 수반 사상
$E \to R\pi_*(L|_E)$에 $Ri_*$를 적용한 것이다.
사상 $Rb_*(K') \to Rc_*(L|_E)$는 표준 사상
$Rb_*(K') \to Rc_*(K'|_E)) = R$와 $Rc_*(\gamma)$의 합성이다.
보조정리의 명제에 나오는 사상 $g$와 $f$는 수반에 의해 이 사상들에 대응한다.
이 구별 삼각형을 $Z$로 제한하면, 밑변환 정리
(보조정리 \ref{etale-cohomology-lemma-proper-base-change})에 의해 사상
$Rb_*(K) \to Rc_*(L|_E)$가 동형사상이 된다.
따라서 사상 $g : K|_Z \to L$은 동형사상이다.
구별 삼각형을 살펴보면 $f : K|_{X'} \to K'$가
$X' \setminus E = X \setminus Z$ 위에서 동형사상임을 알 수 있다.
또한 구성에 의해 $\gamma \circ f|_E = g|_E$이다.
$\gamma$와 $g$가 동형사상이므로, $f$는 $E$의 기하점에서의 줄기에서도
동형사상을 유도한다. 따라서 $f$는 동형사상이다.

\medskip\noindent
마지막 주장에 대해서는 $K'$를 $K|_{X'}$로, $L$을 $K|_Z$로,
$\gamma$를 표준 동일시로 바꾸어도 된다.
$\alpha$와 $\beta$가 가환 사각형
$$
\xymatrix{
K \ar[r] \ar@{..>}[d] &
Ri_*(K|_Z) \oplus Rb_*(K|_{X'}) \ar[r] \ar[d]_{\beta \oplus \alpha} &
Rc_*(K|_E) \ar[r] \ar[d]_{\alpha|_E} &
K[1] \ar@{..>}[d] \\
M \ar[r] &
Ri_*(M|_Z) \oplus Rb_*(M|_{X'}) \ar[r] &
Rc_*(M|_E) \ar[r] &
M[1]
}
$$
을 유도함을 관찰하자. 그러면 유도 범주의 공리에 의해 점선 화살표를 얻으며,
이는 구별 삼각형들의 사상을 이룬다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 명제는 M에서 K로 가는 화살표 및 정의되지 않은 a, b를 쓴다. 증명의 그림은 반대 방향을 시사하지만 baseline에서 고치지 않는다.
- 수반 사상의 원문 정의역은 E이며, 다음 사상은 괄호와 = R 조각을 포함한다. 원문의 수식 그대로 보존한다.
- 증명에는 Rb_*(K)가 나오며, 그 앞의 K'와 다르다. 또한 g, f가 어떤 사상들의 수반인지 원문의 문장이 불명확하다. 이를 별도 수정안이 아닌 번역 안의 재증명으로 해결하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-112

원문 표현: `torsion cohomology sheaves`

선택한 번역: `꼬임 코호몰로지층`

복합체 각 항에 대한 조건으로 바꾸지 않고 코호몰로지층에 대한 조건을 세 번 모두 유지한다. 존재하는 K에 꼬임 조건을 명시적으로 추가하는 편집도 하지 않는다.

#### KO-ETALE-CHOICE-113

원문 표현: `source anomalies`

선택한 번역: `공식 표기 그대로, 별도 이유 기록`

M→K, a와 b, 수반 사상의 E, 괄호 및 =R 조각, Rb_*(K)를 보존한다. 번역자가 명제를 새로 증명하거나 수식을 고쳐 기준판을 AI 수정판으로 바꾸지 않는다.

#### KO-ETALE-CHOICE-114

원문 표현: `adjunction / canonical identification`

선택한 번역: `수반 / 표준 동일시`

수반을 부속물 또는 인접 항목으로 읽은 부분을 고친다. 동일시는 신원 확인이 아니라 제한된 두 대상의 표준 식별이다.


