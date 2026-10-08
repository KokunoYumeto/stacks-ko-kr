[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-012

`lemma-exact`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1627)

degree를 각도, exact를 일상적인 정확함으로 옮긴 진술을 복합체의 차수와 완전성으로 복원한다. 충분히 읽을 수 있는 증명은 다시 쓰지 않는다. 원문의 (-1)^p 부호, n/eta 표기 및 빈 S의 처리 문제는 번역 단계에서 수정하지 않는다.

### 공식 원문

```tex
\label{lemma-exact}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
The complex of abelian presheaves
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
is exact in all degrees except $0$ in $\textit{PAb}(\mathcal{C})$.
\end{lemma}

\begin{proof}
For any $V\in \Ob(\mathcal{C})$ the complex of abelian groups
$\mathbf{Z}_\mathcal{U}^\bullet(V)$ is
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
where
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{ such that } V \to U_i \to U \text{ equals } \varphi \}.
$$
Set $S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$, so that
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
Thus it suffices to show that for each $S = S_\varphi$, the complex
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
is exact in negative degrees. To see this, we can give an explicit homotopy.
Fix $s\in S$ and define $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$ One easily checks that $K$ is a nullhomotopy for the operator
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
See
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-homology-complex}
for more details.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-exact}
정의 \ref{etale-cohomology-definition-cech-complex}와 같은 표기법 및 가정.
아벨리안 전층의 복합체
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
제외한 모든 각도에서 정확한다.$0$~에$\textit{PAb}(\mathcal{C})$.
\end{lemma}

\begin{proof}
$V\in \Ob(\mathcal{C})$에 대해 아벨 군의 복합체
$\mathbf{Z}_\mathcal{U}^\bullet(V)$는
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
이다. 여기서
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{이고 } V \to U_i \to U \text{가 } \varphi \text{와 같은 것}\}.
$$
$S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$라 두자. 그러면
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
따라서 각 $S = S_\varphi$에 대해 복합체
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
가 음의 차수에서 완전함을 보이면 충분하다. 이를 위해 명시적인 호모토피를 줄 수 있다.
$s\in S$를 고정하고 $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$로 정의하라. $K$가 다음 작용소의 영호모토피임은 쉽게 확인된다.
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
자세한 내용은 사이트 코호몰로지, 보조정리
\ref{sites-cohomology-lemma-homology-complex}를 참조하라.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-exact}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
아벨리안 전층의 복합체
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
$\textit{PAb}(\mathcal{C})$에서 $0$차를 제외한 모든 차수에서 완전하다.
\end{lemma}

\begin{proof}
$V\in \Ob(\mathcal{C})$에 대해 아벨 군의 복합체
$\mathbf{Z}_\mathcal{U}^\bullet(V)$는
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
이다. 여기서
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{이고 } V \to U_i \to U \text{가 } \varphi \text{와 같은 것}\}.
$$
$S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$라 두자. 그러면
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
따라서 각 $S = S_\varphi$에 대해 복합체
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
가 음의 차수에서 완전함을 보이면 충분하다. 이를 위해 명시적인 호모토피를 줄 수 있다.
$s\in S$를 고정하고 $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$로 정의하라. $K$가 다음 작용소의 영호모토피임은 쉽게 확인된다.
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
자세한 내용은 사이트 코호몰로지, 보조정리
\ref{sites-cohomology-lemma-homology-complex}를 참조하라.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-063

원문 표현: `exact in all degrees except 0`

선택한 번역: `0차를 제외한 모든 차수에서 완전`

각도나 측정 정확도가 아닌 복합체의 완전성이다. 부호를 포함한 원문 수식은 수정하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


