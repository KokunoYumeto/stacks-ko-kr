[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-022

`lemma-h-descent-etale-sheaves`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23257)

올 범주와 밑 사이트의 관계 및 세 조건을 확인하는 논증을 복원한다. 유한 표시는 유한 표현이 아니며, 네 사상 조건과 Y의 아핀 조건을 빠짐없이 보존한다.

### 공식 원문

```tex
\label{lemma-h-descent-etale-sheaves}
Let $S$ be a scheme. Then the category fibred in groupoids
$$
p : \mathcal{S} \longrightarrow (\Sch/S)_h
$$
whose fibre category over $U$ is the category $\Sh(U_\etale)$
of sheaves on the small \'etale site of $U$ is a stack in groupoids.
\end{lemma}

\begin{proof}
To prove the lemma we will check conditions (1), (2), and (3) of
More on Flatness, Lemma \ref{flat-lemma-refine-check-h-stack}.

\medskip\noindent
Condition (1) holds because we have glueing for sheaves (and
Zariski coverings are \'etale coverings). See
Sites, Lemma \ref{sites-lemma-glue-sheaves}.

\medskip\noindent
To see condition (2), suppose that $f : X \to Y$ is a surjective,
flat, proper morphism of finite presentation over $S$ with $Y$ affine.
Then we have descent for $\{X \to Y\}$ by either
Lemma \ref{lemma-glue-etale-sheaf-fppf-cover} or
Lemma \ref{lemma-glue-etale-sheaf-proper-surjective}.

\medskip\noindent
Condition (3) follows immediately from the more general
Lemma \ref{lemma-glue-etale-sheaf-modification}.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-h-descent-etale-sheaves}
$S$를 스킴으로 설정한다. 그런 다음 그룹형으로 섬유화된 범주
$$
p : \mathcal{S} \longrightarrow (\Sch/S)_h
$$
올 범주 위의 $U$는 범주 $\Sh(U_\etale)$이다.
의 층 위의 작은 에탈 사이트 의 $U$ 은 그룹형의 스택이다.
\end{lemma}

\begin{proof}
보조정리를 증명하기 위해 조건 (1), (2) 및 (3)를 확인한다.
평탄도에 대한 자세한 내용은 보조정리 \ref{flat-lemma-refine-check-h-stack}이다.

\medskip\noindent 조건 (1)는 층에 대한 접착이 있기 때문에 유지됩니다(그리고 Zariski 피복은 에탈 피복). 사이트, 보조정리 \ref{sites-lemma-glue-sheaves}를 참조하라.

\medskip\noindent
조건 (2)를 보려면 $f : X \to Y$가 전사라고 가정하고,
플랫, 고유 사상 $S$에 대한 유한 표현의 $Y$ 아핀.
그런 다음 다음 중 하나에 의해 $\{X \to Y\}$에 대한 하강이 있다.
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover} 또는
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective}.

\medskip\noindent 조건 (3)는 보다 일반적인 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-modification}에서 바로 이어집니다. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-h-descent-etale-sheaves}
$S$를 스킴이라 하자. $U$ 위의 올 범주가 $U$의 작은 에탈 사이트 위의
층들의 범주 $\Sh(U_\etale)$인, 그루포이드에 올을 갖는 범주
$$
p : \mathcal{S} \longrightarrow (\Sch/S)_h
$$
는 그루포이드 스택이다.
\end{lemma}

\begin{proof}
보조정리를 증명하기 위해 평탄성에 관한 추가 내용 장의
보조정리 \ref{flat-lemma-refine-check-h-stack}에 나오는 조건 (1), (2), (3)을 확인한다.

\medskip\noindent
층들을 붙일 수 있고 자리스키 피복은 에탈 피복이므로 조건 (1)이 성립한다.
사이트 장의 보조정리 \ref{sites-lemma-glue-sheaves}를 보라.

\medskip\noindent
조건 (2)를 확인하기 위해, $f : X \to Y$가 $S$ 위의 전사이고 평탄하며 고유한
유한 표시 사상이고 $Y$는 아핀이라고 하자.
그러면 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-fppf-cover} 또는
보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-proper-surjective}에 의해
$\{X \to Y\}$에 대한 하강이 성립한다.

\medskip\noindent
조건 (3)은 더 일반적인 보조정리 \ref{etale-cohomology-lemma-glue-etale-sheaf-modification}에서 바로 따른다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 공식 원문은 전체 층 범주를 올 범주로 쓰면서 그루포이드라고 부른다. 모든 층 사상이 가역인 것은 아니므로 이 표현은 별도 검토 대상이다. 기저 번역에서 조용히 categories 또는 isomorphisms-only로 바꾸지 않았다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-101

원문 표현: `category fibred in groupoids`

선택한 번역: `그루포이드에 올을 갖는 범주`

밑 사이트와 U 위의 층 범주를 문법적으로 연결한다. 원문의 그루포이드 주장 자체는 수학적 검토 대상으로 별도 표시한다.

#### KO-ETALE-CHOICE-102

원문 표현: `flat / finite presentation`

선택한 번역: `평탄 / 유한 표시`

평탄성이라는 어형은 대한수학회 flatness 항목과 부합한다. 그 항목이 이 대수기하적 가정을 완전히 정의하지는 않는다. 유한 표시와 표현은 구별한다.


