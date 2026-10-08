[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-033

`proposition-h-cohomology-structure-sheaf`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23708)

준콤팩트·준분리 조건과 Frobenius 여극한, 두 사이트 사이의 유도 직접상 논증을 복원한다. for some K는 어떤 사람들에게가 아니라 존재하는 대상 K에 대한 말이다.

### 공식 원문

```tex
\label{proposition-h-cohomology-structure-sheaf}
Let $p$ be a prime number. Let $S$ be a quasi-compact and quasi-separated
scheme over $\mathbf{F}_p$. Then
$$
H^i((\Sch/S)_h, \mathcal{O}^h) =
\colim_F H^i(S, \mathcal{O})
$$
Here on the left hand side by $\mathcal{O}^h$ we mean
the h sheafification of the structure sheaf.
\end{proposition}

\begin{proof}
This is just a reformulation of Lemma \ref{lemma-h-sheaf-colim-F}.
Recall that
$\mathcal{O}^h = \mathcal{O}^{perf} = \colim_F \mathcal{O}$, see
More on Flatness, Lemma \ref{flat-lemma-char-p}.
By Lemma \ref{lemma-h-sheaf-colim-F} we see that
$\mathcal{O}^{perf}$ viewed as an object of $D((\Sch/S)_{fppf})$
is of the form $R\epsilon_*K$ for some $K \in D((\Sch/S)_h)$.
Then $K = \epsilon^{-1}\mathcal{O}^{perf}$ which is actually
equal to $\mathcal{O}^{perf}$ because $\mathcal{O}^{perf}$ is an h sheaf. See
Cohomology on Sites, Section \ref{sites-cohomology-section-compare}.
Hence $R\epsilon_*\mathcal{O}^{perf} = \mathcal{O}^{perf}$
(with apologies for the confusing notation).
Thus the lemma now follows from Leray
$$
R\Gamma_h(S, \mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, R\epsilon_*\mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, \mathcal{O}^{perf})
$$
and the fact that
$$
H^i_{fppf}(S, \mathcal{O}^{perf}) =
H^i_{fppf}(S, \colim_F \mathcal{O}) =
\colim_F H^i_{fppf}(S, \mathcal{O})
$$
as $S$ is quasi-compact and quasi-separated
(see proof of Lemma \ref{lemma-h-sheaf-colim-F}).
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-proposition-h-cohomology-structure-sheaf} $p$를 소수로 둡니다. $S$를 $\mathbf{F}_p$에 걸쳐 준간소하고 준분리된 스킴으로 설정한다. 그런 다음 $$
H^i((\Sch/S)_h, \mathcal{O}^h) =
\colim_F H^i(S, \mathcal{O})
$$ 여기서 $\mathcal{O}^h$의 왼쪽은 구조층의 h 층화를 의미한다. \end{proposition}

\begin{proof}
이것은 단지 보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}를 재구성한 것이다.
그것을 기억해
$\mathcal{O}^h = \mathcal{O}^{perf} = \colim_F \mathcal{O}$, 참조
평탄도에 대한 자세한 내용은 보조정리 \ref{flat-lemma-char-p}이다.
보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}에 의해 우리는
$\mathcal{O}^{perf}$는 $D((\Sch/S)_{fppf})$의 객체로 간주된다.
형태이다$R\epsilon_*K$어떤 사람들에게는$K \in D((\Sch/S)_h)$.
그러면 실제로는 $K = \epsilon^{-1}\mathcal{O}^{perf}$
같음$\mathcal{O}^{perf}$왜냐하면$\mathcal{O}^{perf}$h는 h야층. 보다
코호몰로지 사이트, 절 \ref{sites-cohomology-section-compare}.
그러므로 $R\epsilon_*\mathcal{O}^{perf} = \mathcal{O}^{perf}$
(혼란스러운 표기법에 대해 사과드립니다).
따라서 보조정리는 이제 Leray를 따릅니다.
$$
R\Gamma_h(S, \mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, R\epsilon_*\mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, \mathcal{O}^{perf})
$$
그리고 그 사실은
$$
H^i_{fppf}(S, \mathcal{O}^{perf}) =
H^i_{fppf}(S, \colim_F \mathcal{O}) =
\colim_F H^i_{fppf}(S, \mathcal{O})
$$
$S$은 준컴팩트하고 준분리되어 있기 때문이다.
(보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}의 증명 참조).
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-proposition-h-cohomology-structure-sheaf}
$p$를 소수라 하고, $S$를 $\mathbf{F}_p$ 위의 준콤팩트하고 준분리인 스킴이라 하자.
그러면
$$
H^i((\Sch/S)_h, \mathcal{O}^h) =
\colim_F H^i(S, \mathcal{O})
$$
이다. 여기서 왼쪽의 $\mathcal{O}^h$는 구조층의 h 층화를 뜻한다.
\end{proposition}

\begin{proof}
이는 보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}를 다시 서술한 것이다.
$\mathcal{O}^h = \mathcal{O}^{perf} = \colim_F \mathcal{O}$임을 상기하자.
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-char-p}를 보라.
보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}에 의해,
$D((\Sch/S)_{fppf})$의 대상으로 본 $\mathcal{O}^{perf}$는
어떤 $K \in D((\Sch/S)_h)$에 대해 $R\epsilon_*K$ 꼴이다.
그러면 $K = \epsilon^{-1}\mathcal{O}^{perf}$이며,
$\mathcal{O}^{perf}$가 h 층이므로 이는 실제로 $\mathcal{O}^{perf}$와 같다.
사이트 위의 코호몰로지 장의 절 \ref{sites-cohomology-section-compare}를 보라.
따라서 $R\epsilon_*\mathcal{O}^{perf} = \mathcal{O}^{perf}$이다.
혼동을 줄 수 있는 표기에 대해서는 양해를 구한다.
이제 Leray에 따른 등식
$$
R\Gamma_h(S, \mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, R\epsilon_*\mathcal{O}^{perf}) =
R\Gamma_{fppf}(S, \mathcal{O}^{perf})
$$
과 등식
$$
H^i_{fppf}(S, \mathcal{O}^{perf}) =
H^i_{fppf}(S, \colim_F \mathcal{O}) =
\colim_F H^i_{fppf}(S, \mathcal{O})
$$
에서 보조정리가 따른다. 마지막 등식은 $S$가 준콤팩트하고 준분리이기 때문에 성립한다.
보조정리 \ref{etale-cohomology-lemma-h-sheaf-colim-F}의 증명을 보라.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 명제의 증명이 결론을 lemma라고 부르는 공식 원문의 표현을 임의로 다른 정리 이름으로 고치지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-129

원문 표현: `for some K`

선택한 번역: `어떤 대상 K에 대해`

사람들을 가리키는 표현이 아니다. 유도 직접상의 본질적 상에 속한다는 존재 주장을 명확히 한다.

#### KO-ETALE-CHOICE-130

원문 표현: `same notation on two sites`

선택한 번역: `원문의 표기 혼동에 대한 단서 유지`

서로 다른 사이트의 층에 같은 기호를 쓰는 공식 원문의 양해 문구를 삭제하지 않았다. 독자가 원문의 식을 그대로 대조할 수 있게 한다.


