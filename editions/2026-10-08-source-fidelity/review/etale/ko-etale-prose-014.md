[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-014

`lemma-glue-etale-sheaf-section`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L22952)

절단을 가진 사상에 대한 하강이다. section을 책의 절로, sending을 배상으로 옮기지 않는다. 당김의 함자성과 준역함자를 복원한다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-section}
Let $f : X \to Y$ be a morphism of schemes which has a section. Then the
functor
$$
\Sh(Y_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \to Y\}
$$
sending $\mathcal{G}$ in $\Sh(Y_\etale)$ to the canonical descent datum
is an equivalence of categories.
\end{lemma}

\begin{proof}
This is formal and depends only on functoriality of the pullback
functors. We omit the details. Hint: If $s : Y \to X$ is a section,
then a quasi-inverse is the functor sending $(\mathcal{F}, \varphi)$
to $s_{small}^{-1}\mathcal{F}$.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-section}
$f : X \to Y$는 절을 갖는 스킴의 사상라고 가정한다. 그런 다음
함자
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
배상$\mathcal{G}$~에$\Sh(Y_\etale)$정식 하강 데이텀으로
범주의 동치이다.
\end{lemma}

\begin{proof} 이것은 형식적이며 당김 함자의 기능에만 의존한다. 자세한 내용은 생략한다. 힌트: $s : Y \to X$가 절인 경우 준역전은 함자가 $(\mathcal{F}, \varphi)$를 $s_{small}^{-1}\mathcal{F}$로 보내는 것이다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-section}
$f : X \to Y$를 절단을 갖는 스킴의 사상이라 하자.
그러면 $\Sh(Y_\etale)$의 $\mathcal{G}$를 표준 하강 자료로 보내는 함자
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
는 범주 동치이다.
\end{lemma}

\begin{proof}
이는 당김 함자들의 함자성에만 의존하는 형식적인 사실이다.
세부 사항은 생략한다. 힌트: $s : Y \to X$가 절단이면,
$(\mathcal{F}, \varphi)$를 $s_{small}^{-1}\mathcal{F}$로 보내는 함자가
준역함자이다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-076

원문 표현: `section / sending`

선택한 번역: `절단 / 보내는`

사상의 오른쪽 역을 뜻하는 절단이다. 층을 표준 하강 자료로 보내는 함자라는 문법을 복원한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-077

원문 표현: `functoriality / quasi-inverse`

선택한 번역: `함자성 / 준역함자`

그저 기능이나 반대 방향이 아니라, 당김 함자의 합성과 범주 동치의 준역이다.

전문가의 후속 검토가 특히 유익한 표현이다.


