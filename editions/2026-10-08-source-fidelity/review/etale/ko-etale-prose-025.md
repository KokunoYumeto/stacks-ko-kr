[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-025

`lemma-blow-up-square-etale-cohomology`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23388)

명제의 조건과 긴 완전열 및 두 증명을 모두 복원한다. 둘째 증명에서 ph 층화가 쌍대 카르테시안 그림이라는 단계와 적용하는 사이트를 빠뜨리지 않는다. 첫째 증명의 깨진 괄호는 한국어 문장 수선이다.

### 공식 원문

```tex
\label{lemma-blow-up-square-etale-cohomology}
Let $X$ be a scheme and let $K \in D^+(X_\etale)$ have
torsion cohomology sheaves. Let $Z \subset X$ be a closed subscheme
cut out by a quasi-coherent ideal of finite type. Consider the
corresponding blow up square
$$
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
$$
Then there is a canonical long exact sequence
$$
H^p_\etale(X, K) \to
H^p_\etale(X', K|_{X'}) \oplus
H^p_\etale(Z, K|_Z) \to
H^p_\etale(E, K|_E) \to
H^{p + 1}_\etale(X, K)
$$
\end{lemma}

\begin{proof}[First proof]
This follows immediately from
Lemma \ref{lemma-blow-up-square-cohomological-descent}
and the fact that
$$
R\Gamma(X, Rb_*(K|_{X'})) = R\Gamma(X', K|_{X'})
$$
(see Cohomology on Sites, Section \ref{sites-cohomology-section-leray})
and similarly for the others.
\end{proof}

\begin{proof}[Second proof]
By Lemma \ref{lemma-compare-cohomology-etale-ph}
these cohomology groups are the cohomology of
$X, X', E, Z$ with values in some complex of abelian sheaves
on the site $(\Sch/X)_{ph}$. (Namely, the object
$a_X^{-1}K$ of the derived category, see
Lemma \ref{lemma-describe-pullback-pi-ph} above
and recall that $K|_{X'} = b_{small}^{-1}K$.)
By More on Flatness, Lemma \ref{flat-lemma-blow-up-square-ph}
the ph sheafification of the diagram of representable
presheaves is cocartesian. Thus the lemma follows from the very general
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-square-triangle}
applied to the site $(\Sch/X)_{ph}$ and the commutative diagram
of the lemma.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-etale-cohomology} $X$는 스킴이고 $K \in D^+(X_\etale)$는 비틀림 코호몰로지 층을 갖습니다. $Z \subset X$를 유한 유형의 준일관성 아이디얼로 잘라낸 폐쇄형 하위 구성이라고 가정한다. 해당 폭발 정사각형 $$
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
$$을 고려하라. 그런 다음 정식 긴 완전열 $$
H^p_\etale(X, K) \to
H^p_\etale(X', K|_{X'}) \oplus
H^p_\etale(Z, K|_Z) \to
H^p_\etale(E, K|_E) \to
H^{p + 1}_\etale(X, K)
$$ \end{lemma}가 있다.

\begin{proof}[첫 번째 증명] 이는 보조정리 \ref{etale-cohomology-lemma-blow-up-square-cohomological-descent}와 $$
R\Gamma(X, Rb_*(K|_{X'})) = R\Gamma(X', K|_{X'})
$$에서 바로 이어집니다. (코호몰로지 위의 사이트, 절 참조) \ref{sites-cohomology-section-leray}) 다른 것들도 마찬가지이다. \end{proof}

\begin{proof}[두 번째 증명] 보조정리 \ref{etale-cohomology-lemma-compare-cohomology-etale-ph}에 의해 이 코호몰로지 군은 $X, X', E, Z$의 코호몰로지이며 일부 복합체의 값을 갖습니다. 아벨 층은 사이트 $(\Sch/X)_{ph}$에 있다. (즉, 유도 범주의 객체 $a_X^{-1}K$는 위의 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-ph}를 참조하고 $K|_{X'} = b_{small}^{-1}K$를 상기하라.) 평탄성에 대한 자세한 내용은 보조정리 \ref{flat-lemma-blow-up-square-ph} ph 표현 가능한 전층의 다이어그램 중 층화는 코카르테시안이다. 따라서 보조정리는 사이트, 보조정리 \ref{sites-cohomology-lemma-square-triangle}의 사이트 $(\Sch/X)_{ph}$ 및 가환 도식에 적용되는 매우 일반적인 코호몰로지에서 따릅니다. 보조정리. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-etale-cohomology}
$X$를 스킴이라 하고, $K \in D^+(X_\etale)$가 꼬임 코호몰로지층을 갖는다고 하자.
$Z \subset X$를 유한형 준연접 아이디얼로 정의되는 닫힌 부분스킴이라 하자.
이에 대응하는 블로업 사각형
$$
\xymatrix{
E \ar[d] \ar[r] & X' \ar[d]^b \\
Z \ar[r] & X
}
$$
을 생각하자. 그러면 표준 긴 완전열
$$
H^p_\etale(X, K) \to
H^p_\etale(X', K|_{X'}) \oplus
H^p_\etale(Z, K|_Z) \to
H^p_\etale(E, K|_E) \to
H^{p + 1}_\etale(X, K)
$$
이 존재한다.
\end{lemma}

\begin{proof}[첫 번째 증명]
보조정리 \ref{etale-cohomology-lemma-blow-up-square-cohomological-descent}와 등식
$$
R\Gamma(X, Rb_*(K|_{X'})) = R\Gamma(X', K|_{X'})
$$
에서 바로 따른다. 사이트 위의 코호몰로지 장의 절
\ref{sites-cohomology-section-leray}를 보라. 나머지 항들도 마찬가지이다.
\end{proof}

\begin{proof}[두 번째 증명]
보조정리 \ref{etale-cohomology-lemma-compare-cohomology-etale-ph}에 의해,
이 코호몰로지 군들은 사이트 $(\Sch/X)_{ph}$ 위의 아벨 층들의 어떤 복합체를
계수로 하는 $X, X', E, Z$의 코호몰로지이다.
즉, 그 복합체는 유도 범주의 대상 $a_X^{-1}K$이다.
위의 보조정리 \ref{etale-cohomology-lemma-describe-pullback-pi-ph}를 보고,
$K|_{X'} = b_{small}^{-1}K$임을 상기하라.
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-blow-up-square-ph}에 따르면,
표현 가능한 전층들로 이루어진 그림을 ph 층화하면 쌍대 카르테시안 그림이 된다.
따라서 사이트 $(\Sch/X)_{ph}$와 이 보조정리의 가환그림에
사이트 위의 코호몰로지 장의 매우 일반적인 보조정리
\ref{sites-cohomology-lemma-square-triangle}를 적용하면 결론을 얻는다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-110

원문 표현: `two proofs`

선택한 번역: `두 증명 모두 보존`

첫째는 구별 삼각형에 대역 절단의 유도 함자를 적용하는 논증이고 둘째는 ph 사이트의 쌍대 카르테시안 그림을 이용한다. 둘 중 하나로 대체하거나 합치지 않는다.

#### KO-ETALE-CHOICE-111

원문 표현: `cocartesian / sheafification`

선택한 번역: `쌍대 카르테시안 / 층화`

곱이 아닌 쌍대 보편 성질이며, 표현 가능한 전층들의 그림을 ph 층화한다는 원문의 범위를 유지한다. 원문 이상의 결론을 덧붙이지 않는다.


