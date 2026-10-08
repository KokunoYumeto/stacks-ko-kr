[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-029

`proposition-check-h`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23596)

X가 아핀인 모든 거의 블로업 사각형에 대한 필요충분조건이다. 범위·양화사·양방향을 보존하고 깨진 한국어 논리 연결을 고친다.

### 공식 원문

```tex
\label{proposition-check-h}
Let $K$ be an object of $D^+((\Sch/S)_{fppf})$.
Then $K$ is in the essential image of
$R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$
if and only if $c^K_{X, X', Z, E}$ is a quasi-isomorphism
for every almost blow up square (\ref{equation-almost-blow-up-square})
in $(\Sch/S)_h$ with $X$ affine.
\end{proposition}

\begin{proof}
We prove this by applying
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-descent-squares}
whose hypotheses hold by
Lemma \ref{lemma-blow-up-square-h} and
More on Flatness, Proposition \ref{flat-proposition-check-h}.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-proposition-check-h}
$K$를 $D^+((\Sch/S)_{fppf})$의 객체로 둡니다.
그런 다음 $K$는 다음의 필수 이미지에 있다.
$R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$
필요충분조건은 $c^K_{X, X', Z, E}$는 준동형사상이다.
거의 폭발할 뻔한 사각형마다 (\ref{etale-cohomology-equation-almost-blow-up-square})
$(\Sch/S)_h$에서 $X$ 아핀을 사용한다.
\end{proposition}

\begin{proof} 코호몰로지를 사이트, 보조정리 \ref{sites-cohomology-lemma-descent-squares}에 적용하여 이를 증명한다. 이 가설은 보조정리 \ref{etale-cohomology-lemma-blow-up-square-h} 및 평탄성에 대한 추가 정보 명제에 의해 유지된다. \ref{flat-proposition-check-h}. \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-proposition-check-h}
$K$를 $D^+((\Sch/S)_{fppf})$의 대상이라 하자.
$K$가 $R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$의
본질적 상에 속할 필요충분조건은, $(\Sch/S)_h$에서 $X$가 아핀인
모든 거의 블로업 사각형 (\ref{etale-cohomology-equation-almost-blow-up-square})에 대해
$c^K_{X, X', Z, E}$가 유사동형사상인 것이다.
\end{proposition}

\begin{proof}
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-descent-squares}를
적용하면 된다. 그 가정들은 보조정리 \ref{etale-cohomology-lemma-blow-up-square-h}와
평탄성에 관한 추가 내용 장의 명제 \ref{flat-proposition-check-h}에 의해 성립한다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-122

원문 표현: `if and only if / for every / X affine`

선택한 번역: `필요충분조건 / 모든 / X가 아핀`

양방향 명제, 모든 사각형에 대한 양화사, 어느 대상의 아핀성인지가 함께 읽히도록 문장을 재구성했다.


