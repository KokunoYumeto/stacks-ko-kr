[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-011

`lemma-zero-over-image`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3943)

절단이 영인 가장 큰 열린집합을 정의하는 제한조건과 층 조건의 사용을 복원한다. 가장 큰 모든 열린집합이라는 잘못된 읽기를 막는다. (3)의 가정·결론 방향과 에탈 근방의 존재를 되살리고, 이어지는 줄기의 동형류에 관한 문장도 함께 고친다.

### 공식 원문

```tex
\label{lemma-zero-over-image}
Let $S$ be a scheme.
Let $\mathcal{F}$ be an abelian sheaf on $S_\etale$.
Let $\sigma \in \mathcal{F}(U)$ be a local section.
There exists an open subset $W \subset U$ such that
\begin{enumerate}
\item $W \subset U$ is the largest Zariski open subset of $U$ such
that $\sigma|_W = 0$,
\item for every $\varphi : V \to U$ in $S_\etale$ we have
$$
\sigma|_V = 0 \Leftrightarrow \varphi(V) \subset W,
$$
\item for every geometric point $\overline{u}$ of $U$ we have
$$
(U, \overline{u}, \sigma) = 0\text{ in }\mathcal{F}_{\overline{s}}
\Leftrightarrow
\overline{u} \in W
$$
where $\overline{s} = (U \to S) \circ \overline{u}$.
\end{enumerate}
\end{lemma}

\begin{proof}
Since $\mathcal{F}$ is a sheaf in the \'etale topology the restriction of
$\mathcal{F}$ to $U_{Zar}$ is a sheaf on $U$ in the Zariski topology.
Hence there exists a Zariski open $W$ having property (1), see
Modules, Lemma \ref{modules-lemma-support-section-closed}. Let
$\varphi : V \to U$ be an arrow of $S_\etale$. Note that
$\varphi(V) \subset U$ is an open subset and that
$\{V \to \varphi(V)\}$ is an \'etale covering. Hence if
$\sigma|_V = 0$, then by the sheaf condition for $\mathcal{F}$ we
see that $\sigma|_{\varphi(V)} = 0$. This proves (2).
To prove (3) we have to show that if $(U, \overline{u}, \sigma)$
defines the zero element of $\mathcal{F}_{\overline{s}}$, then
$\overline{u} \in W$. This is true because the assumption means
there exists a morphism of \'etale neighbourhoods
$(V, \overline{v}) \to (U, \overline{u})$ such that
$\sigma|_V = 0$. Hence by (2) we see that $V \to U$ maps into $W$, and
hence $\overline{u} \in W$.
\end{proof}

\noindent
Let $S$ be a scheme. Let $s \in S$.
Let $\mathcal{F}$ be a sheaf on $S_\etale$. By
Remark \ref{remark-map-stalks}
the isomorphism class of the stalk of the sheaf $\mathcal{F}$
at a geometric points lying over $s$ is well defined.


```

### 이전 번역

```tex
\label{etale-cohomology-lemma-zero-over-image}
$S$를 스킴으로 설정한다.
$\mathcal{F}$를 $S_\etale$에서 아벨 층으로 설정한다.
$\sigma \in \mathcal{F}(U)$를 로컬 절로 설정한다.
다음과 같은 열린 부분집합 $W \subset U$가 존재한다.
\begin{enumerate}
\item $W \subset U$는 $U$ 중에서 가장 큰 자리스키 열린 부분집합이다.
그 $\sigma|_W = 0$,
\item 모든 $\varphi : V \to U$ 중 $S_\etale$에 속하는 것에 대하여
$$
\sigma|_V = 0 \Leftrightarrow \varphi(V) \subset W,
$$
\item 모든 기하점 $\overline{u}$ 중 $U$의 것에 대하여
$$
(U, \overline{u}, \sigma) = 0\text{(}\mathcal{F}_{\overline{s}}\text{에서)}
\Leftrightarrow
\overline{u} \in W
$$
여기서 $\overline{s} = (U \to S) \circ \overline{u}$.
\end{enumerate}
\end{lemma}

\begin{proof}
에탈 위상에서 $\mathcal{F}$는 층이므로
$\mathcal{F}$ ~ $U_{Zar}$는 자리스키 위상의 $U$에 있는 층이다.
따라서 자리스키 오픈(Zariski 열린)이 존재한다.$W$데성질 (1), 보다
가군, 보조정리 \ref{modules-lemma-support-section-closed}. 허락하다
$\varphi : V \to U$는 $S_\etale$의 화살표이다. 참고하세요
$\varphi(V) \subset U$는 열린 부분집합이고
$\{V \to \varphi(V)\}$은 에탈 피복이다. 그러므로 만일
$\sigma|_V = 0$, 그런 다음 층 조건에 대해 $\mathcal{F}$에 의해 우리는
$\sigma|_{\varphi(V)} = 0$를 참조하라. 이는 (2)를 증명한다.
(3)를 증명하려면 $(U, \overline{u}, \sigma)$
$\mathcal{F}_{\overline{s}}$의 0 요소를 정의한 다음
$\overline{u} \in W$. 이는 가정이 의미하기 때문에 사실이다.
에탈 동네의 사상이 존재한다.
$(V, \overline{v}) \to (U, \overline{u})$ 이렇게
$\sigma|_V = 0$. 따라서 (2)에 의해 $V \to U$가 $W$에 매핑되는 것을 볼 수 있다.
그러므로 $\overline{u} \in W$.
\end{proof}

\noindent $S$를 스킴으로 둡니다. $s \in S$로 놔두세요. $\mathcal{F}$를 $S_\etale$에서 층으로 설정한다. 비고 \ref{etale-cohomology-remark-map-stalks}에 의해 층 $\mathcal{F}$의 줄기의 동형사상 클래스가 $s$ 위에 있는 기하점에서 잘 정의된다.


```

### 수정 번역

```tex
\label{etale-cohomology-lemma-zero-over-image}
$S$를 스킴이라 하자. $\mathcal{F}$를 $S_\etale$ 위의 아벨 층이라 하고,
$\sigma \in \mathcal{F}(U)$를 국소 절단이라 하자.
다음 성질들을 만족하는 열린 부분집합 $W \subset U$가 존재한다.
\begin{enumerate}
\item $W \subset U$는 $\sigma|_W = 0$이 되는 $U$의 가장 큰 자리스키 열린 부분집합이다.
\item $S_\etale$의 모든 사상 $\varphi : V \to U$에 대해 다음이 성립한다.
$$
\sigma|_V = 0 \Leftrightarrow \varphi(V) \subset W,
$$
\item $U$의 모든 기하점 $\overline{u}$에 대해 다음이 성립한다.
$$
(U, \overline{u}, \sigma) = 0\text{(}\mathcal{F}_{\overline{s}}\text{에서)}
\Leftrightarrow
\overline{u} \in W
$$
여기서 $\overline{s} = (U \to S) \circ \overline{u}$이다.
\end{enumerate}
\end{lemma}

\begin{proof}
$\mathcal{F}$는 에탈 위상의 층이므로, $\mathcal{F}$를 $U_{Zar}$에 제한하면
$U$ 위의 자리스키 위상의 층을 얻는다. 따라서 (1)을 만족하는 자리스키 열린집합
$W$가 존재한다. 가군 장의 보조정리 \ref{modules-lemma-support-section-closed}를 보라.
$\varphi : V \to U$를 $S_\etale$의 화살표라 하자.
$\varphi(V) \subset U$는 열린 부분집합이고
$\{V \to \varphi(V)\}$는 에탈 피복이다.
따라서 $\sigma|_V = 0$이면 $\mathcal{F}$의 층 조건에 의해
$\sigma|_{\varphi(V)} = 0$이다. 이로써 (2)가 증명된다.
(3)을 증명하려면 $(U, \overline{u}, \sigma)$가 $\mathcal{F}_{\overline{s}}$의
영원소를 정의할 때 $\overline{u} \in W$임을 보이면 된다.
가정에 의하면 $\sigma|_V = 0$이 되도록 하는 에탈 근방의 사상
$(V, \overline{v}) \to (U, \overline{u})$가 존재한다.
따라서 (2)에 의해 $V \to U$의 상은 $W$에 포함되고,
그러므로 $\overline{u} \in W$이다.
\end{proof}

\noindent
$S$를 스킴이라 하고 $s \in S$라 하자. $\mathcal{F}$를 $S_\etale$ 위의 층이라 하자.
주석 \ref{etale-cohomology-remark-map-stalks}에 의해, $s$ 위에 놓인 기하점에서의
층 $\mathcal{F}$의 줄기의 동형류는 잘 정의된다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-060

원문 표현: `largest ... such that`

선택한 번역: `조건을 만족하는 가장 큰 열린 부분집합`

절단의 영 제한이라는 한정을 W의 최대성에 연결한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-061

원문 표현: `restriction / sheaf condition`

선택한 번역: `제한 / 층 조건`

에탈 층을 자리스키 사이트에 제한한 뒤 피복에서 영인 절단을 내리는 논증을 복원한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-062

원문 표현: `isomorphism class of the stalk`

선택한 번역: `줄기의 동형류`

줄기 자체를 기하점 선택과 무관한 특정 대상이라고 강화하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


