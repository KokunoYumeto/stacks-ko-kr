[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-030

`lemma-refine-check-h`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23614)

두 생성자 예까지 포함한 모든 지정 사각형에 대한 필요충분조건을 복원한다. 앞 명제에만 명시된 아핀 조건을 여기 새 가정으로 보태지 않는다.

### 공식 원문

```tex
\label{lemma-refine-check-h}
Let $K$ be an object of $D^+((\Sch/S)_{fppf})$. Then $K$ is in the
essential image of $R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$
if and only if $c^K_{X, X', Z, E}$ is a quasi-isomorphism
for every almost blow up square as in
More on Flatness, Examples \ref{flat-example-one-generator} and
\ref{flat-example-two-generators}.
\end{lemma}

\begin{proof}
We prove this by applying
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-descent-squares}
whose hypotheses hold by
Lemma \ref{lemma-blow-up-square-h} and
More on Flatness, Lemma \ref{flat-lemma-refine-check-h}
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-refine-check-h} $K$를 $D^+((\Sch/S)_{fppf})$의 객체로 둡니다. 그런 다음 $K$는 $R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$의 필수 이미지에 있다. 필요충분조건은 $c^K_{X, X', Z, E}$는 평탄도에 대한 추가 정보, 예 \ref{flat-example-one-generator} 및 \ref{flat-example-two-generators}에서와 같이 거의 폭발하는 모든 정사각형에 대해 준동형사상이다. \end{lemma}

\begin{proof} 코호몰로지를 사이트, 보조정리 \ref{sites-cohomology-lemma-descent-squares}에 적용하여 이를 증명한다. 이 가설은 보조정리 \ref{etale-cohomology-lemma-blow-up-square-h} 및 평탄성에 대한 추가 정보 보조정리에 의해 유지된다. \ref{flat-lemma-refine-check-h} \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-refine-check-h}
$K$를 $D^+((\Sch/S)_{fppf})$의 대상이라 하자.
$K$가 $R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$의
본질적 상에 속할 필요충분조건은, 평탄성에 관한 추가 내용 장의 예
\ref{flat-example-one-generator}와 \ref{flat-example-two-generators}에서와 같은
모든 거의 블로업 사각형에 대해 $c^K_{X, X', Z, E}$가 유사동형사상인 것이다.
\end{lemma}

\begin{proof}
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-descent-squares}를
적용하면 된다. 그 가정들은 보조정리 \ref{etale-cohomology-lemma-blow-up-square-h}와
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-refine-check-h}에 의해 성립한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-123

원문 표현: `the two specified examples`

선택한 번역: `지정된 두 예의 모든 사각형`

예 하나만 확인하는 것으로 줄이지 않고, 원문에서 참조한 두 예를 모두 보존했다.


