[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-032

`lemma-h-sheaf-colim-F`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23651)

아핀을 유사하다로 옮긴 부분, 고차 코호몰로지 소멸의 이유, 두 예 각각에서 짧은 완전열로 귀착하는 논증을 복원한다.

### 공식 원문

```tex
\label{lemma-h-sheaf-colim-F}
Let $p$ be a prime number. Let $S$ be a scheme over $\mathbf{F}_p$.
Consider the sheaf $\mathcal{O}^{perf} = \colim_F \mathcal{O}$
on $(\Sch/S)_{fppf}$. Then $\mathcal{O}^{perf}$ is in the essential
image of $R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$.
\end{lemma}

\begin{proof}
We prove this using the criterion of Lemma \ref{lemma-refine-check-h}.
Before check the conditions, we note that for a
quasi-compact and quasi-separated object $X$ of
$(\Sch/S)_{fppf}$ we have
$$
H^i_{fppf}(X, \mathcal{O}^{perf}) = \colim_F H^i_{fppf}(X, \mathcal{O})
$$
See Cohomology on Sites,
Lemma \ref{sites-cohomology-lemma-colim-works-over-collection}.
We will also use that $H^i_{fppf}(X, \mathcal{O}) = H^i(X, \mathcal{O})$, see
Descent, Proposition \ref{descent-proposition-same-cohomology-quasi-coherent}.

\medskip\noindent
Let $A, f, J$ be as in
More on Flatness, Example \ref{flat-example-one-generator}
and consider the associated almost blow up square.
Since $X$, $X'$, $Z$, $E$ are affine, we have no
higher cohomology of $\mathcal{O}$. Hence we only
have to check that
$$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$
is a short exact sequence. This was shown in (the proof of)
More on Flatness, Lemma \ref{flat-lemma-h-sheaf-colim-F}.

\medskip\noindent
Let $X, X', Z, E$ be as in
More on Flatness, Example \ref{flat-example-two-generators}.
Since $X$ and $Z$ are affine we have
$H^p(X, \mathcal{O}_X) = H^p(Z, \mathcal{O}_X) = 0$ for $p > 0$.
By More on Flatness, Lemma \ref{flat-lemma-funny-blow-up}
we have $H^p(X', \mathcal{O}_{X'}) = 0$ for $p > 0$.
Since $E = \mathbf{P}^1_Z$ and $Z$ is affine we also have
$H^p(E, \mathcal{O}_E) = 0$ for $p > 0$. As in the previous
paragraph we reduce to checking that
$$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$
is a short exact sequence. This was shown in (the proof of)
More on Flatness, Lemma \ref{flat-lemma-h-sheaf-colim-F}.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-h-sheaf-colim-F}
$p$를 소수로 둡니다. $S$를 $\mathbf{F}_p$에 대한 스킴으로 설정한다.
층 $\mathcal{O}^{perf} = \colim_F \mathcal{O}$를 고려하라.
$(\Sch/S)_{fppf}$에 있다. 그러면 $\mathcal{O}^{perf}$가 필수 항목이다.
$R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$의 이미지.
\end{lemma}

\begin{proof}
이를 보조정리 \ref{etale-cohomology-lemma-refine-check-h} 기준을 사용하여 증명한다.
조건을 확인하기 전에
준컴팩트하고 준분리된 물체 $X$
$(\Sch/S)_{fppf}$ 우리는
$$
H^i_{fppf}(X, \mathcal{O}^{perf}) = \colim_F H^i_{fppf}(X, \mathcal{O})
$$
사이트의 코호몰로지를 참조하라.
보조정리 \ref{sites-cohomology-lemma-colim-works-over-collection}.
$H^i_{fppf}(X, \mathcal{O}) = H^i(X, \mathcal{O})$도 사용할 것이다.
하강, 명제 \ref{descent-proposition-same-cohomology-quasi-coherent}.

\medskip\noindent $A, f, J$를 평탄도에 대한 추가 정보, 예 \ref{flat-example-one-generator}로 두고 관련된 거의 폭발하는 사각형을 고려한다. $X$, $X'$, $Z$, $E$는 유사하므로 $\mathcal{O}$ 중 더 높은 코호몰로지는 없다. 따라서 $$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$가 짧은 완전열인지 확인하면 된다. 이는 평탄도에 대한 추가 정보 보조정리 \ref{flat-lemma-h-sheaf-colim-F}의 (증명에 나와 있다.

\medskip\noindent
$X, X', Z, E$는 다음과 같습니다.
평탄도에 대한 자세한 내용은 예 \ref{flat-example-two-generators}이다.
$X$와 $Z$는 유사하므로 우리는
$H^p(X, \mathcal{O}_X) = H^p(Z, \mathcal{O}_X) = 0$~을 위한$p > 0$.
평탄도에 대한 추가 정보, 보조정리 \ref{flat-lemma-funny-blow-up}
우리는$H^p(X', \mathcal{O}_{X'}) = 0$~을 위한$p > 0$.
$E = \mathbf{P}^1_Z$와 $Z$는 유사하므로 우리는 또한
$H^p(E, \mathcal{O}_E) = 0$~을 위한$p > 0$. 이전과 마찬가지로
단락을 확인하는 것으로 줄이다.
$$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$
짧은 완전열이다. 이는 (증명 의)에 표시되어 있다.
평탄도에 대한 자세한 내용은 보조정리 \ref{flat-lemma-h-sheaf-colim-F}이다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-h-sheaf-colim-F}
$p$를 소수라 하고, $S$를 $\mathbf{F}_p$ 위의 스킴이라 하자.
$(\Sch/S)_{fppf}$ 위의 층 $\mathcal{O}^{perf} = \colim_F \mathcal{O}$를 생각하자.
그러면 $\mathcal{O}^{perf}$는
$R\epsilon_* : D((\Sch/S)_h) \to D((\Sch/S)_{fppf})$의 본질적 상에 속한다.
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-refine-check-h}의 판정 기준을 이용한다.
조건을 확인하기에 앞서, $(\Sch/S)_{fppf}$의 준콤팩트하고 준분리인 대상 $X$에 대해
$$
H^i_{fppf}(X, \mathcal{O}^{perf}) = \colim_F H^i_{fppf}(X, \mathcal{O})
$$
가 성립함을 주목하자. 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-colim-works-over-collection}를 보라.
또한 $H^i_{fppf}(X, \mathcal{O}) = H^i(X, \mathcal{O})$를 사용할 것이다.
하강 장의 명제 \ref{descent-proposition-same-cohomology-quasi-coherent}를 보라.

\medskip\noindent
$A, f, J$를 평탄성에 관한 추가 내용 장의 예 \ref{flat-example-one-generator}에서와
같이 두고, 이에 대응하는 거의 블로업 사각형을 생각하자.
$X$, $X'$, $Z$, $E$는 모두 아핀이므로 $\mathcal{O}$의 고차 코호몰로지는 없다.
따라서
$$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$
가 짧은 완전열임을 확인하면 충분하다. 이는 평탄성에 관한 추가 내용 장의
보조정리 \ref{flat-lemma-h-sheaf-colim-F}의 증명에서 보였다.

\medskip\noindent
$X, X', Z, E$를 평탄성에 관한 추가 내용 장의 예
\ref{flat-example-two-generators}에서와 같이 두자.
$X$와 $Z$가 아핀이므로 $p > 0$에 대해
$H^p(X, \mathcal{O}_X) = H^p(Z, \mathcal{O}_X) = 0$이다.
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-funny-blow-up}에 의해
$p > 0$에 대해 $H^p(X', \mathcal{O}_{X'}) = 0$이다.
$E = \mathbf{P}^1_Z$이고 $Z$가 아핀이므로,
$p > 0$에 대해 $H^p(E, \mathcal{O}_E) = 0$이기도 하다.
앞 문단과 마찬가지로
$$
0 \to
\mathcal{O}^{perf}(X) \to
\mathcal{O}^{perf}(X') \oplus \mathcal{O}^{perf}(Z) \to
\mathcal{O}^{perf}(E) \to 0
$$
가 짧은 완전열임을 확인하는 것으로 귀착된다.
이는 평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-h-sheaf-colim-F}의
증명에서 보였다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 원문 H^p(Z,O_X)의 O_X 및 소수와 코호몰로지 차수 양쪽에 사용된 p를 그대로 유지한다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-127

원문 표현: `affine / vanishing of higher cohomology`

선택한 번역: `아핀 / 고차 코호몰로지 없음`

공간들이 유사하다는 이유가 아니라 아핀이라는 가정이 소멸의 근거이다. 두 예의 다른 소멸 근거와 같은 완전열로의 귀착을 모두 보존했다.

#### KO-ETALE-CHOICE-128

원문 표현: `quasi-compact and quasi-separated`

선택한 번역: `준콤팩트하고 준분리`

준간소처럼 개념을 흐리는 번역을 쓰지 않는다. colimit 교환의 두 가정을 모두 유지한다. 이 어형의 완전한 외부 학술 용례 확인은 남아 있다.


