[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-015

`lemma-glue-etale-sheaf-integral-surjective`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L22972)

정수적 사상이라는 가정, 두 밀어내기 사상으로 만든 균등화자와 준역, 기하점에서의 확인 및 밑변환과의 교환을 복원한다. commute는 통근이 아니다. 원문의 any collection 표현과 finite라는 참조는 원문대로 남기고 임의로 강화·수정하지 않는다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-integral-surjective}
Let $f : X \to Y$ be a surjective integral morphism of schemes.
The functor
$$
\Sh(Y_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \to Y\}
$$
is an equivalence of categories.
\end{lemma}

\begin{proof}
In this proof we drop the subscript ${}_{small}$ from our pullback
and pushforward functors.
Denote $X_1 = X \times_Y X$ and denote $f_1 : X_1 \to Y$ the
morphism $f \circ \text{pr}_0 = f \circ \text{pr}_1$.
Let $(\mathcal{F}, \varphi)$ be a descent datum for $\{X \to Y\}$.
Let us set $\mathcal{F}_1 = \text{pr}_0^{-1}\mathcal{F}$.
We may think of $\varphi$ as defining an isomorphism
$\mathcal{F}_1 \to \text{pr}_1^{-1}\mathcal{F}$.
We claim that the rule which sends a descent datum
$(\mathcal{F}, \varphi)$
to the sheaf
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
is a quasi-inverse to the functor in the statement of the lemma.
The first of the two arrows comes from the map
$$
f_*\mathcal{F} \to
f_*\text{pr}_{0, *}\text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
and the second arrow comes from the map
$$
f_*\mathcal{F} \to
f_* \text{pr}_{1, *}\text{pr}_1^{-1}\mathcal{F}
\xleftarrow{\varphi}
f_* \text{pr}_{0, *} \text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
where the arrow pointing left is invertible.
To prove this works we have to show
that the canonical map $f^{-1}\mathcal{G} \to \mathcal{F}$
is an isomorphism; details omitted. In order to prove this it
suffices to check after pulling back by any collection of morphisms
$\Spec(k) \to Y$ where $k$ is an algebraically closed field.
Namely, the corresponding base changes $X_k \to X$ are jointly
surjective and we can check whether a map of sheaves on $X_\etale$
is an isomorphism by looking at stalks on geometric points, see
Theorem \ref{theorem-exactness-stalks}.
By Lemma \ref{lemma-integral-pushforward-commutes-with-base-change}
the construction of $\mathcal{G}$ from the descent datum
$(\mathcal{F}, \varphi)$ commutes with any base change.
Thus we may assume $Y$ is the spectrum of an algebraically
closed field (note that base change preserves the properties
of the morphism $f$, see
Morphisms, Lemma \ref{morphisms-lemma-base-change-surjective}
and \ref{morphisms-lemma-base-change-finite}).
In this case the morphism $X \to Y$ has a section, so we
know that the functor is an equivalence by
Lemma \ref{lemma-glue-etale-sheaf-section}.
However, the reader may show that the functor is an equivalence
if and only if the construction above is a quasi-inverse;
details omitted. This finishes the proof.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective} $f : X \to Y$를 스킴의 전사 정역 사상으로 둡니다. 함자 $$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$는 범주의 동치이다. \end{lemma}

\begin{proof}
이 증명에서는 당김에서 아래 첨자 ${}_{small}$를 삭제한다.
함자를 앞으로 밀어냅니다.
$X_1 = X \times_Y X$을 표시하고 $f_1 : X_1 \to Y$를 표시한다.
사상 $f \circ \text{pr}_0 = f \circ \text{pr}_1$.
$(\mathcal{F}, \varphi)$를 $\{X \to Y\}$의 하강 기준점으로 설정한다.
집합 $\mathcal{F}_1 = \text{pr}_0^{-1}\mathcal{F}$로 합시다.
$\varphi$을 동형사상을 정의하는 것으로 생각할 수 있다.
$\mathcal{F}_1 \to \text{pr}_1^{-1}\mathcal{F}$.
우리는 하강 데이텀을 보내는 규칙을 주장
$(\mathcal{F}, \varphi)$
층으로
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
은 보조정리의 서술문에 있는 함자에 준반대이다.
두 개의 화살표 중 첫 번째 화살표는 지도에서 나옵니다.
$$
f_*\mathcal{F} \to
f_*\text{pr}_{0, *}\text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
두 번째 화살표는 지도에서 나옵니다.
$$
f_*\mathcal{F} \to
f_* \text{pr}_{1, *}\text{pr}_1^{-1}\mathcal{F}
\xleftarrow{\varphi}
f_* \text{pr}_{0, *} \text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
여기서 왼쪽을 가리키는 화살표는 반전이 가능한다.
이 작업을 증명하려면 보여줘야 한다.
표준 맵 $f^{-1}\mathcal{G} \to \mathcal{F}$
동형사상이다. 자세한 내용은 생략했다. 이를 증명하기 위해서는
사상 컬렉션을 다시 가져온 후 확인하면 충분한다.
$\Spec(k) \to Y$ 여기서 $k$는 대수적으로 닫힌 체이다.
즉, 해당 기본 변경 사항 $X_k \to X$이 공동으로 적용된다.
전사적으로 $X_\etale$에 층의 지도가 있는지 확인할 수 있다.
기하점에서 줄기를 보면 동형사상이다.
정리 \ref{etale-cohomology-theorem-exactness-stalks}.
보조정리 \ref{etale-cohomology-lemma-integral-pushforward-commutes-with-base-change}에 의해
하강 기준점에서 $\mathcal{G}$ 구성
$(\mathcal{F}, \varphi)$ 베이스 변경 시 통근한다.
따라서 우리는 $Y$가 대수적으로
닫힌 체 (기본 변경은 성질을 유지한다.
사상 $f$의 내용을 참조하라.
사상, 보조정리 \ref{morphisms-lemma-base-change-surjective}
및 \ref{morphisms-lemma-base-change-finite}).
이 경우 사상 $X \to Y$에는 절이 있으므로
함자는 다음과 동등하다는 것을 알고 있다.
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-section}.
그러나 독자는 함자가 동등하다는 것을 보여줄 수 있다.
필요충분조건은 위의 구성은 준역(quasi-inverse)이다.
자세한 내용은 생략했다. 이로써 증명이 완료된다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective}
$f : X \to Y$를 스킴의 전사 정수적 사상이라 하자.
다음 함자는 범주 동치이다.
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
\end{lemma}

\begin{proof}
이 증명에서는 당김 함자와 밀어내기 함자의 아래첨자 ${}_{small}$을 생략한다.
$X_1 = X \times_Y X$로 쓰고, 사상 $f \circ \text{pr}_0 = f \circ \text{pr}_1$을
$f_1 : X_1 \to Y$로 쓰자.
$(\mathcal{F}, \varphi)$를 $\{X \to Y\}$에 대한 하강 자료라 하고
$\mathcal{F}_1 = \text{pr}_0^{-1}\mathcal{F}$로 놓자.
$\varphi$는 동형사상
$\mathcal{F}_1 \to \text{pr}_1^{-1}\mathcal{F}$를 정의한다고 볼 수 있다.
하강 자료 $(\mathcal{F}, \varphi)$를 층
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
으로 보내는 규칙이 보조정리의 함자의 준역임을 주장한다.
두 화살표 중 첫 번째는 사상
$$
f_*\mathcal{F} \to
f_*\text{pr}_{0, *}\text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
에서 나오고, 두 번째는 사상
$$
f_*\mathcal{F} \to
f_* \text{pr}_{1, *}\text{pr}_1^{-1}\mathcal{F}
\xleftarrow{\varphi}
f_* \text{pr}_{0, *} \text{pr}_0^{-1}\mathcal{F} =
f_{1, *}\mathcal{F}_1
$$
에서 나온다. 여기서 왼쪽을 향하는 화살표는 가역이다.
이 구성이 원하는 성질을 가짐을 증명하려면 표준 사상
$f^{-1}\mathcal{G} \to \mathcal{F}$가 동형사상임을 보이면 된다.
세부 사항은 생략한다. 이를 보이려면 $k$가 대수적으로 닫힌 체인 사상
$\Spec(k) \to Y$들의 임의의 모음에 의해 당긴 뒤 확인하면 충분하다.
실제로 대응하는 밑변환 사상들 $X_k \to X$는 공동으로 전사이며,
$X_\etale$ 위의 층 사상이 동형인지 여부는 기하점에서의 줄기를 살펴보아
확인할 수 있다. 정리 \ref{etale-cohomology-theorem-exactness-stalks}를 보라.
보조정리 \ref{etale-cohomology-lemma-integral-pushforward-commutes-with-base-change}에 의해,
하강 자료 $(\mathcal{F}, \varphi)$에서 $\mathcal{G}$를 만드는 구성은
임의의 밑변환과 교환한다.
따라서 $Y$가 대수적으로 닫힌 체의 스펙트럼이라고 가정해도 된다.
밑변환이 사상 $f$의 성질들을 보존한다는 점에 주목하자.
사상 장의 보조정리 \ref{morphisms-lemma-base-change-surjective}와
\ref{morphisms-lemma-base-change-finite}를 보라.
이 경우 사상 $X \to Y$는 절단을 가지므로,
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-section}에 의해 이 함자는 동치이다.
한편 독자는 이 함자가 동치인 것과 위의 구성이 준역인 것이 동치임을 보일 수 있다.
세부 사항은 생략한다. 이로써 증명이 끝난다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-078

원문 표현: `integral`

선택한 번역: `정수적`

사상의 조건이며 정역이라는 가정과 구별한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-079

원문 표현: `pullback and pushforward`

선택한 번역: `당김과 밀어내기`

두 함자의 아래첨자를 함께 생략한다는 선언이다. 행동 지시문 앞으로 밀어낸다가 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-080

원문 표현: `equalizer`

선택한 번역: `표시수식의 이퀄라이저 표기 보존`

두 화살표의 균등화자로 층을 구성한다. 음역 자체는 수학적으로 잘못되지 않으므로 이 단계에서 기존 표시수식의 독자 텍스트를 바꾸지 않았다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-081

원문 표현: `commutes with any base change`

선택한 번역: `임의의 밑변환과 교환한다`

통근한다는 일상 의미를 배제한다. 모든 밑변환이라는 원문의 범위는 그대로이다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-082

원문 표현: `any collection / jointly surjective`

선택한 번역: `임의의 모음 / 공동으로 전사`

원문은 두 표현을 바로 이어 쓴다. 기하점들의 충분히 큰 모음을 뜻하는지 엄밀화할 여지가 있으나, 번역에서 몰래 jointly-surjective라는 새 가정을 삽입하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-083

원문 표현: `base-change-finite reference`

선택한 번역: `공식 참조 그대로`

정수적 사상의 밑변환에서 finite 이름의 보조정리를 가리키는 공식 원문을 다른 참조로 바꾸지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


