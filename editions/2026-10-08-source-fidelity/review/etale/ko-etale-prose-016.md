[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-016

`lemma-glue-etale-sheaf-proper-surjective`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23047)

고유 사상의 경우 적용할 보조정리만 교체하는 원문 논리를 명료하게 옮긴다. 원래 수학적 결론이나 참조에는 변화가 없다. 호소라는 어색한 표현을 적용으로 바꾼 언어적 수선이다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-proper-surjective}
Let $f : X \to Y$ be a surjective proper morphism of schemes.
The functor
$$
\Sh(Y_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \to Y\}
$$
is an equivalence of categories.
\end{lemma}

\begin{proof}
The exact same proof as given in
Lemma \ref{lemma-glue-etale-sheaf-integral-surjective}
works, except the appeal to
Lemma \ref{lemma-integral-pushforward-commutes-with-base-change}
should be replaced by an appeal to
Lemma \ref{lemma-proper-base-change-f-star}.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective} $f : X \to Y$를 스킴의 전사 고유 사상으로 둡니다. 함자 $$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$는 범주의 동치이다. \end{lemma}

\begin{proof} 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective}에 주어진 것과 똑같은 증명이 작동하지만, 보조정리 \ref{etale-cohomology-lemma-integral-pushforward-commutes-with-base-change}에 대한 호소는 보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star}에 대한 호소로 대체되어야 한다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective}
$f : X \to Y$를 스킴의 전사 고유 사상이라 하자.
다음 함자는 범주 동치이다.
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective}의 증명을 그대로 쓰되,
보조정리 \ref{etale-cohomology-lemma-integral-pushforward-commutes-with-base-change}를
적용하는 대신 보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star}를 적용하면 된다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-084

원문 표현: `appeal to the lemma`

선택한 번역: `보조정리의 적용`

수학적 변경이 아닌 관용적 표현의 수선이다. 세 참조와 대체 관계를 그대로 보존한다.

전문가의 후속 검토가 특히 유익한 표현이다.


