[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-018

`lemma-glue-etale-sheaf-fppf-cover`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23100)

평면적이라는 flat의 오역을 평탄으로 고치고, 국소 유한 표시 조건과 두 밑변환 각각에서 확인하는 귀착을 되살린다. 아핀을 친하다로 옮기지 않는다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-fppf-cover}
Let $f : X \to Y$ be a morphism of schemes which is
surjective, flat, locally of finite presentation.
The functor
$$
\Sh(Y_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \to Y\}
$$
is an equivalence of categories.
\end{lemma}

\begin{proof}
Exactly as in the proof of
Lemma \ref{lemma-glue-etale-sheaf-integral-surjective}
we claim a quasi-inverse is given by the functor sending
$(\mathcal{F}, \varphi)$ to
$$
\mathcal{G} =
\text{Equalizer}\left(
\xymatrix{
f_*\mathcal{F}
\ar@<1ex>[r] \ar@<-1ex>[r] &
f_{1, *}\mathcal{F}_1
}
\right)
$$
and in order to prove this it suffices to show that
$f^{-1}\mathcal{G} \to \mathcal{F}$ is an isomorphism.
This we may check locally, hence we may and do assume $Y$
is affine. Then we can find a finite surjective morphism
$Z \to Y$ such that there exists an open covering
$Z = \bigcup W_i$ such that $W_i \to Y$ factors through $X$.
See
More on Morphisms, Lemma \ref{more-morphisms-lemma-dominate-fppf-finite}.
Applying Lemma
\ref{lemma-glue-etale-sheaf-check-after-base-change}
we see that it suffices to prove
the lemma after replacing $Y$ by $Z$ and $Z \times_Y Z$ and $f$
by its base change. Thus we may assume $f$ has sections Zariski locally.
Of course, using that the problem is local on $Y$ we reduce
to the case where we have a section which is
Lemma \ref{lemma-glue-etale-sheaf-section}.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover} $f : X \to Y$를 스킴의 사상으로 가정한다. 이는 전사적이고 평면적이며 국소적으로 유한한 표현이다. 함자 $$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$는 범주의 동치이다. \end{lemma}

\begin{proof}
증명 와 정확히 같습니다.
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective}
우리는 주장 준역전이 함자 전송에 의해 제공된다.
$(\mathcal{F}, \varphi)$ 에
$$
\mathcal{G} =
\text{이퀄라이저}\left(
\xymatrix{
f_*\mathcal{F}
\ar@<1ex>[r] \ar@<-1ex>[r] &
f_{1, *}\mathcal{F}_1
}
\right)
$$
그리고 이것을 증명하기 위해서는 다음을 보여주는 것으로 충분한다.
$f^{-1}\mathcal{G} \to \mathcal{F}$은 동형사상이다.
이를 로컬에서 확인할 수 있으므로 $Y$라고 가정할 수 있다.
친하다. 그러면 유한 전사 사상을 찾을 수 있다.
$Z \to Y$ 열려 있는 피복
$Z = \bigcup W_i$ $W_i \to Y$가 $X$를 통해 인수가 된다.
보다
사상, 보조정리 \ref{more-morphisms-lemma-dominate-fppf-finite}에 대해 자세히 알아보세요.
보조정리 적용 중
\ref{etale-cohomology-lemma-glue-etale-sheaf-check-after-base-change}
우리는 증명하는 것으로 충분하다고 봅니다
$Y$을 $Z$ 및 $Z \times_Y Z$ 및 $f$로 바꾼 후 보조정리
기본 변경으로. 따라서 우리는 $f$가 절 Zariski를 로컬로 가지고 있다고 가정할 수 있다.
물론, 문제가 $Y$에 국한되어 있다는 사실을 이용하여 우리는
절이 있는 경우
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-section}.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover}
$f : X \to Y$를 전사이고 평탄하며 국소적으로 유한 표시인 스킴의 사상이라 하자.
다음 함자는 범주 동치이다.
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective}의 증명에서와
정확히 마찬가지로, $(\mathcal{F}, \varphi)$를
$$
\mathcal{G} =
\text{이퀄라이저}\left(
\xymatrix{
f_*\mathcal{F}
\ar@<1ex>[r] \ar@<-1ex>[r] &
f_{1, *}\mathcal{F}_1
}
\right)
$$
로 보내는 함자가 준역임을 주장한다. 이를 증명하려면
$f^{-1}\mathcal{G} \to \mathcal{F}$가 동형사상임을 보이면 충분하다.
이는 국소적으로 확인할 수 있으므로 $Y$가 아핀이라고 가정하자.
그러면 유한 전사 사상 $Z \to Y$와 열린 피복 $Z = \bigcup W_i$를 찾아,
각 $W_i \to Y$가 $X$를 통해 인수분해되게 할 수 있다.
사상에 관한 추가 내용 장의 보조정리
\ref{more-morphisms-lemma-dominate-fppf-finite}를 보라.
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-check-after-base-change}를 적용하면,
$Y$를 각각 $Z$와 $Z \times_Y Z$로 바꾸고 $f$를 그 밑변환으로 바꾼 뒤
보조정리를 증명하면 충분함을 알 수 있다.
따라서 $f$가 자리스키 국소적으로 절단을 갖는다고 가정해도 된다.
이제 문제가 $Y$ 위에서 국소적이라는 사실을 이용하면 절단이 존재하는 경우로
귀착되며, 이는 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-section}이다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-086

원문 표현: `flat, locally of finite presentation`

선택한 번역: `평탄하며 국소적으로 유한 표시`

평면적이라는 오역을 수정하고 유한형과 유한 표시를 구별한다. 외부 한국어 용례가 모두 입증됐다는 주장은 하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-087

원문 표현: `replace Y by Z and Z times_Y Z`

선택한 번역: `각각의 두 밑변환에서 확인`

Z와 그 자기 곱 양쪽을 확인하는 귀착이며 하나만 확인하도록 약화하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-088

원문 표현: `sections Zariski locally`

선택한 번역: `자리스키 국소적으로 절단을 갖는다`

사이트 이름을 절의 이름으로 해석하지 않는다. 국소성에서 실제 절단이 있는 경우로 귀착하는 단계이다.

전문가의 후속 검토가 특히 유익한 표현이다.


