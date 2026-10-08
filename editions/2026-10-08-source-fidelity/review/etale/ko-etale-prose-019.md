[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-019

`lemma-glue-etale-sheaf-fppf`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23146)

피복의 서로소 합 사상에 앞 보조정리를 적용하는 문장을 복원한다. formal argument를 공식적인 인수로 직역하지 않고 형식적 논증으로 옮긴다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-fppf}
Let $\{f_i : X_i \to X\}$ be an fppf covering of schemes.
The functor
$$
\Sh(X_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{f_i : X_i \to X\}
$$
is an equivalence of categories.
\end{lemma}

\begin{proof}
We have Lemma \ref{lemma-glue-etale-sheaf-fppf-cover}
for the morphism $f : \coprod X_i \to X$.
Then a formal argument shows that descent data for $f$
are the same thing as descent data for the covering, compare
with Descent, Lemma \ref{descent-lemma-family-is-one}.
Details omitted.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-fppf} $\{f_i : X_i \to X\}$를 스킴의 fppf 피복으로 설정한다. 함자 $$
\Sh(X_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{f_i : X_i \to X\}\text{)}
$$는 범주의 동치이다. \end{lemma}

\begin{proof}
우리는 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover}
사상 $f : \coprod X_i \to X$에 대해.
그런 다음 공식적인 인수는 $f$에 대한 하강 데이터를 보여줍니다.
피복에 대한 하강 데이터와 동일한다. 비교
하강의 경우 보조정리 \ref{descent-lemma-family-is-one}.
자세한 내용은 생략했다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-fppf}
$\{f_i : X_i \to X\}$를 스킴의 fppf 피복이라 하자.
다음 함자는 범주 동치이다.
$$
\Sh(X_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{f_i : X_i \to X\}\text{)}
$$
\end{lemma}

\begin{proof}
사상 $f : \coprod X_i \to X$에 보조정리
\ref{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover}를 적용할 수 있다.
이제 형식적인 논증으로 $f$에 대한 하강 자료가 이 피복에 대한 하강 자료와
같음을 알 수 있다. 하강 장의 보조정리 \ref{descent-lemma-family-is-one}와 비교하라.
세부 사항은 생략한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-089

원문 표현: `formal argument`

선택한 번역: `형식적인 논증`

공식적인 인수는 이 문맥에서 의미가 없다. 서로소 합 사상과 피복의 하강 자료를 비교하는 원문의 짧은 논증을 보존한다.

전문가의 후속 검토가 특히 유익한 표현이다.


