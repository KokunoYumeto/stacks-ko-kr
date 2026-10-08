[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-017

`lemma-glue-etale-sheaf-check-after-base-change`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23068)

전사 정수적/고유 사상의 양자택일과 두 밑변환 범주의 동치라는 가정을 함께 보존한다. 적분·정역 가정으로 바꾸지 않는다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-check-after-base-change}
Let $f : X \to Y$ be a morphism of schemes. Let $Z \to Y$ be a surjective
integral morphism of schemes or a surjective proper morphism of schemes.
If the functors
$$
\Sh(Z_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \times_Y Z \to Z\}
$$
and
$$
\Sh((Z \times_Y Z)_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }
\{X \times_Y (Z \times_Y Z) \to Z \times_Y Z\}
$$
are equivalences of categories, then
$$
\Sh(Y_\etale)
\longrightarrow
\text{descent data for \'etale sheaves wrt }\{X \to Y\}
$$
is an equivalence.
\end{lemma}

\begin{proof}
Formal consequence of the definitions and
Lemmas \ref{lemma-glue-etale-sheaf-integral-surjective} and
\ref{lemma-glue-etale-sheaf-proper-surjective}. Details omitted.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-check-after-base-change} $f : X \to Y$를 스킴의 사상으로 둡니다. $Z \to Y$를 스킴의 전사 정역 사상 또는 스킴의 전사 고유 사상으로 둡니다. 함자 $$
\Sh(Z_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \times_Y Z \to Z\}\text{)}
$$ 및 $$
\Sh((Z \times_Y Z)_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }
\{X \times_Y (Z \times_Y Z) \to Z \times_Y Z\}\text{)}
$$가 범주의 등가인 경우 $$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$는 등가이다. \end{lemma}

\begin{proof} 정의와 기본정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective} 및 \ref{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective}의 형식적 결과이다. 자세한 내용은 생략했다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-check-after-base-change}
$f : X \to Y$를 스킴의 사상이라 하자.
$Z \to Y$가 스킴의 전사 정수적 사상 또는 전사 고유 사상이라고 하자.
두 함자
$$
\Sh(Z_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \times_Y Z \to Z\}\text{)}
$$
와
$$
\Sh((Z \times_Y Z)_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }
\{X \times_Y (Z \times_Y Z) \to Z \times_Y Z\}\text{)}
$$
가 범주 동치이면, 다음 함자도 동치이다.
$$
\Sh(Y_\etale)
\longrightarrow
\text{에탈 층의 강하 데이터(대상족: }\{X \to Y\}\text{)}
$$
\end{lemma}

\begin{proof}
정의와 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-integral-surjective},
\ref{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective}에서 형식적으로 따른다.
세부 사항은 생략한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-085

원문 표현: `integral ... or proper`

선택한 번역: `정수적 ... 또는 고유`

두 종류 중 어느 하나면 된다는 가정이다. 둘 다 요구하는 가정으로 강화하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


