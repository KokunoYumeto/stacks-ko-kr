[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-057

`section-picard-groups`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L2491)

정식 ID라는 오역을 표준적인 동일시로 고치고, 가역 가군·준연접 가군의 관계와 사이트의 구조층을 정확히 설명한다.

### 공식 원문

```tex
\section{Picard groups}
\label{section-picard-groups}

\noindent
The following theorem is sometimes called ``Hilbert 90''.

\begin{theorem}
\label{theorem-picard-group}
For any scheme $X$ we have canonical identifications
\begin{align*}
H_{fppf}^1(X, \mathbf{G}_m) & = H^1_{syntomic}(X, \mathbf{G}_m) \\
& = H^1_{smooth}(X, \mathbf{G}_m) \\
& = H_\etale^1(X, \mathbf{G}_m) \\
& = H^1_{Zar}(X, \mathbf{G}_m) \\
& = \Pic(X) \\
& = H^1(X, \mathcal{O}_X^*)
\end{align*}
\end{theorem}

\begin{proof}
Let $\tau$ be one of the topologies considered in
Section \ref{section-big-small}.
By
Cohomology on Sites, Lemma
\ref{sites-cohomology-lemma-h1-invertible}
we see that
$H^1_\tau(X, \mathbf{G}_m) =
H^1_\tau(X, \mathcal{O}_\tau^*) =
\Pic(\mathcal{O}_\tau)$
where $\mathcal{O}_\tau$ is the structure sheaf of the site
$(\Sch/X)_\tau$. Now an invertible $\mathcal{O}_\tau$-module
is a quasi-coherent $\mathcal{O}_\tau$-module.
By Theorem \ref{theorem-quasi-coherent} or the more precise
Descent, Proposition \ref{descent-proposition-equivalence-quasi-coherent}
we see that $\Pic(\mathcal{O}_\tau) = \Pic(X)$.
The last equality is proved in the same way.
\end{proof}







```

### 이전 번역

```tex
\section{Picard 군}
\label{etale-cohomology-section-picard-groups}

\noindent 다음 정리는 ``힐베르트 90''라고도 한다.

\begin{theorem} \label{etale-cohomology-theorem-picard-group} 모든 스킴 $X$에 대해 정식 ID \begin{align*}
H_{fppf}^1(X, \mathbf{G}_m) & = H^1_{syntomic}(X, \mathbf{G}_m) \\
& = H^1_{smooth}(X, \mathbf{G}_m) \\
& = H_\etale^1(X, \mathbf{G}_m) \\
& = H^1_{Zar}(X, \mathbf{G}_m) \\
& = \Pic(X) \\
& = H^1(X, \mathcal{O}_X^*)
\end{align*} \end{theorem}

\begin{proof}
$\tau$를 고려된 위상 중 하나라고 가정한다.
절 \ref{etale-cohomology-section-big-small}.
에 의해
코호몰로지 사이트, 보조정리에
\ref{sites-cohomology-lemma-h1-invertible}
우리는 그것을 본다
$H^1_\tau(X, \mathbf{G}_m) =
H^1_\tau(X, \mathcal{O}_\tau^*) =
\Pic(\mathcal{O}_\tau)$
여기서 $\mathcal{O}_\tau$는 사이트의 구조층이다.
$(\Sch/X)_\tau$. 이제 반전 가능한 $\mathcal{O}_\tau$-가군
준일관적인 $\mathcal{O}_\tau$-가군이다.
정리 \ref{etale-cohomology-theorem-quasi-coherent} 또는 더 정확한 방법으로
하강, 명제 \ref{descent-proposition-equivalence-quasi-coherent}
$\Pic(\mathcal{O}_\tau) = \Pic(X)$이 보이다.
마지막 평등은 같은 방식으로 증명된다.
\end{proof}







```

### 수정 번역

```tex
\section{피카르 군}
\label{etale-cohomology-section-picard-groups}

\noindent
다음 정리는 때로 ``힐베르트 90''이라고 불린다.

\begin{theorem}
\label{etale-cohomology-theorem-picard-group}
임의의 스킴 $X$에 대해 다음과 같은 표준적인 동일시가 있다.
\begin{align*}
H_{fppf}^1(X, \mathbf{G}_m) & = H^1_{syntomic}(X, \mathbf{G}_m) \\
& = H^1_{smooth}(X, \mathbf{G}_m) \\
& = H_\etale^1(X, \mathbf{G}_m) \\
& = H^1_{Zar}(X, \mathbf{G}_m) \\
& = \Pic(X) \\
& = H^1(X, \mathcal{O}_X^*)
\end{align*}
\end{theorem}

\begin{proof}
$\tau$를 절 \ref{etale-cohomology-section-big-small}에서 다룬 위상 중 하나라 하자.
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-h1-invertible}에 의해
$H^1_\tau(X, \mathbf{G}_m) =
H^1_\tau(X, \mathcal{O}_\tau^*) =
\Pic(\mathcal{O}_\tau)$이다. 여기서 $\mathcal{O}_\tau$는 사이트
$(\Sch/X)_\tau$의 구조층이다.
가역 $\mathcal{O}_\tau$-가군은 준연접 $\mathcal{O}_\tau$-가군이다.
정리 \ref{etale-cohomology-theorem-quasi-coherent}, 또는 더 정확한 결과인 하강 장의 명제
\ref{descent-proposition-equivalence-quasi-coherent}로부터
$\Pic(\mathcal{O}_\tau) = \Pic(X)$를 얻는다.
마지막 등식도 같은 방법으로 증명된다.
\end{proof}


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-279

원문 표현: `canonical identifications`

선택한 번역: `표준적인 동일시`

정식 ID는 뜻을 전달하지 못한다. 일련의 군들 사이의 표준적인 식별을 말하므로 동일시라고 옮긴다. 수식의 등호를 임의로 새 동형사상 기호로 바꾸지 않는다.

#### KO-ETALE-CHOICE-280

원문 표현: `invertible module / quasi-coherent module`

선택한 번역: `가역 가군 / 준연접 가군`

반전 가능한과 준일관적인을 수학적 문맥에 맞게 고친다. 모든 준연접 가군이 가역이라고 역방향으로 확대하지 않는다. 이 어휘의 새 독립 학술 용례를 확보했다고 주장하지 않는다.

#### KO-ETALE-CHOICE-281

원문 표현: `more precise proposition / last equality`

선택한 번역: `더 정확한 결과인 명제 / 마지막 등식`

더 정확한 방법이라는 표현 대신 인용한 명제 자체가 더 정밀한 결과임을 밝힌다. 마지막 등식에 대한 같은 방식의 증명이라는 원문의 짧은 마무리를 확대하지 않는다.


