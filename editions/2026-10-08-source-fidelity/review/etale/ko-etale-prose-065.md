[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-065

`section-support`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3916)

지지집합이 지원으로 흩어진 제목과 문장, 층과 절단의 서로 다른 정의, 덧셈의 합집합 조건, 상들의 합집합 및 단위원 절단 논증을 복원한다.

### 공식 원문

```tex
\section{Supports of abelian sheaves}
\label{section-support}

\noindent
First we talk about supports of local sections.

\begin{lemma}
\label{lemma-support-subsheaf-final}
Let $S$ be a scheme. Let $\mathcal{F}$ be a subsheaf of the final
object of the \'etale topos of $S$ (see
Sites, Example \ref{sites-example-singleton-sheaf}).
Then there exists a unique open
$W \subset S$ such that $\mathcal{F} = h_W$.
\end{lemma}

\begin{proof}
The condition means that $\mathcal{F}(U)$ is a singleton or
empty for all $\varphi : U \to S$ in $\Ob(S_\etale)$.
In particular local sections always glue. If
$\mathcal{F}(U) \not = \emptyset$, then
$\mathcal{F}(\varphi(U)) \not = \emptyset$ because
$\{\varphi : U \to \varphi(U)\}$ is a covering.
Hence we can take
$W = \bigcup_{\varphi : U \to S, \mathcal{F}(U) \not = \emptyset} \varphi(U)$.
\end{proof}

\begin{lemma}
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

\begin{definition}
\label{definition-support}
Let $S$ be a scheme.
Let $\mathcal{F}$ be an abelian sheaf on $S_\etale$.
\begin{enumerate}
\item The {\it support of $\mathcal{F}$} is the set of
points $s \in S$ such that $\mathcal{F}_{\overline{s}} \not = 0$
for any (some) geometric point $\overline{s}$ lying over $s$.
\item Let $\sigma \in \mathcal{F}(U)$ be a section.
The {\it support of $\sigma$} is the closed subset $U \setminus W$, where
$W \subset U$ is the largest open subset of $U$ on which $\sigma$
restricts to zero (see
Lemma \ref{lemma-zero-over-image}).
\end{enumerate}
\end{definition}

\noindent
In general the support of an abelian sheaf is not closed.
For example, suppose that $S = \mathbf{A}^1_{\mathbf{C}}$.
Let $i_t : \Spec(\mathbf{C}) \to S$ be the inclusion of the
point $t \in \mathbf{C}$.
We will see later that $\mathcal{F}_t = i_{t, *}(\mathbf{Z}/2\mathbf{Z})$
is an abelian sheaf whose support is exactly $\{t\}$, see
Section \ref{section-closed-immersions}.
Then
$$
\bigoplus\nolimits_{n \in \mathbf{N}} \mathcal{F}_n
$$
is an abelian sheaf with support $\{1, 2, 3, \ldots\} \subset S$.
This is true because taking stalks commutes with colimits, see
Lemma \ref{lemma-stalk-exact}.
Thus an example of an abelian sheaf whose support is not closed.
Here are some basic facts on supports of sheaves and sections.

\begin{lemma}
\label{lemma-support-section-closed}
Let $S$ be a scheme.
Let $\mathcal{F}$ be an abelian sheaf on $S_\etale$.
Let $U \in \Ob(S_\etale)$ and $\sigma \in \mathcal{F}(U)$.
\begin{enumerate}
\item The support of $\sigma$ is closed in $U$.
\item The support of $\sigma + \sigma'$ is contained in the union of
the supports of $\sigma, \sigma' \in \mathcal{F}(U)$.
\item If $\varphi : \mathcal{F} \to \mathcal{G}$ is a map of
abelian sheaves on $S_\etale$, then the support of $\varphi(\sigma)$
is contained in the support of $\sigma \in \mathcal{F}(U)$.
\item The support of $\mathcal{F}$ is the union of the images of the
supports of all local sections of $\mathcal{F}$.
\item If $\mathcal{F} \to \mathcal{G}$ is surjective then the support
of $\mathcal{G}$ is a subset of the support of $\mathcal{F}$.
\item If $\mathcal{F} \to \mathcal{G}$ is injective then the support
of $\mathcal{F}$ is a subset of the support of $\mathcal{G}$.
\end{enumerate}
\end{lemma}

\begin{proof}
Part (1) holds by definition.
Parts (2) and (3) hold because they holds for the restriction of
$\mathcal{F}$ and $\mathcal{G}$ to $U_{Zar}$, see
Modules, Lemma \ref{modules-lemma-support-section-closed}.
Part (4) is a direct consequence of
Lemma \ref{lemma-zero-over-image} part (3).
Parts (5) and (6) follow from the other parts.
\end{proof}

\begin{lemma}
\label{lemma-support-sheaf-rings-closed}
The support of a sheaf of rings on $S_\etale$ is closed.
\end{lemma}

\begin{proof}
This is true because (according to our conventions)
a ring is $0$ if and only if
$1 = 0$, and hence the support of a sheaf of rings
is the support of the unit section.
\end{proof}





```

### 이전 번역

```tex
\section{아벨 층} \label{etale-cohomology-section-support} 지원

\noindent 먼저 로컬 절 지원에 대해 이야기한다.

\begin{lemma}
\label{etale-cohomology-lemma-support-subsheaf-final}
$S$를 스킴으로 설정한다. $\mathcal{F}$를 최종의 하위 묶음으로 설정한다.
$S$의 에탈 토포스의 객체(참조
사이트, 예 \ref{sites-example-singleton-sheaf}).
그런 다음 고유한 개방형이 존재한다.
$W \subset S$ $\mathcal{F} = h_W$와 같습니다.
\end{lemma}

\begin{proof}
조건은 $\mathcal{F}(U)$이 싱글톤이거나
모두를 위해 비어있다$\varphi : U \to S$~에$\Ob(S_\etale)$.
특히 로컬 절은 항상 붙이다. 만약에
$\mathcal{F}(U) \not = \emptyset$, 그런 다음
$\mathcal{F}(\varphi(U)) \not = \emptyset$ 왜냐면
$\{\varphi : U \to \varphi(U)\}$은 피복이다.
그러므로 우리는 취할 수 있습니다
$W = \bigcup_{\varphi : U \to S, \mathcal{F}(U) \not = \emptyset} \varphi(U)$.
\end{proof}

\begin{lemma}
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

\begin{definition}
\label{etale-cohomology-definition-support}
$S$를 스킴으로 설정한다.
$\mathcal{F}$를 $S_\etale$에서 아벨 층으로 설정한다.
\begin{enumerate}
\item {\it 지지집합은 $\mathcal{F}$}의 집합이다.
포인트 $s \in S$ $\mathcal{F}_{\overline{s}} \not = 0$
(일부) 기하점 $\overline{s}$가 $s$ 위에 놓여 있다.
\item $\sigma \in \mathcal{F}(U)$를 절로 둡니다.
{\it 지지집합의 $\sigma$}는 닫힌 부분집합 $U \setminus W$이다. 여기서
$W \subset U$는 $U$ 중 $\sigma$ 중 가장 큰 열린 부분집합이다.
0으로 제한됩니다(참조
보조정리 \ref{etale-cohomology-lemma-zero-over-image}).
\end{enumerate}
\end{definition}

\noindent 일반적으로 아벨 층의 지지집합은 닫혀 있지 않습니다. 예에 대해 $S = \mathbf{A}^1_{\mathbf{C}}$라고 가정한다. $i_t : \Spec(\mathbf{C}) \to S$를 점 $t \in \mathbf{C}$의 포함으로 둡니다. 나중에 $\mathcal{F}_t = i_{t, *}(\mathbf{Z}/2\mathbf{Z})$가 아벨 층이고 지지집합이 정확히 $\{t\}$인 것을 볼 수 있다. 절 \ref{etale-cohomology-section-closed-immersions}를 참조하라. 그러면 $$
\bigoplus\nolimits_{n \in \mathbf{N}} \mathcal{F}_n
$$는 지지집합 $\{1, 2, 3, \ldots\} \subset S$가 있는 아벨 층이다. 줄기를 타고 여극한으로 통근하기 때문에 이는 사실이다. 보조정리 \ref{etale-cohomology-lemma-stalk-exact}를 참조하라. 따라서 지지집합이 있는 아벨 층의 예는 닫히지 않습니다. 다음은 층 및 절 지원에 대한 몇 가지 기본 사실이다.

\begin{lemma} \label{etale-cohomology-lemma-support-section-closed} $S$를 스킴으로 둡니다. $\mathcal{F}$를 $S_\etale$에서 아벨 층으로 설정한다. $U \in \Ob(S_\etale)$ 및 $\sigma \in \mathcal{F}(U)$로 설정한다. \begin{enumerate} \item $\sigma$의 지지집합이 $U$에서 닫혀 있다. \item $\sigma + \sigma'$의 지지집합은 $\sigma, \sigma' \in \mathcal{F}(U)$의 지원 집합에 포함되어 있다. \item $\varphi : \mathcal{F} \to \mathcal{G}$가 $S_\etale$의 아벨 층의 맵인 경우, $\varphi(\sigma)$의 지지집합은 $\sigma \in \mathcal{F}(U)$의 지지집합에 포함된다. \item $\mathcal{F}$의 지지집합은 $\mathcal{F}$의 모든 로컬 절 지원 이미지의 통합이다. \item $\mathcal{F} \to \mathcal{G}$가 전사인 경우 $\mathcal{G}$의 지지집합은 $\mathcal{F}$의 지지집합의 하위 집합이다. \item $\mathcal{F} \to \mathcal{G}$가 단사인 경우 $\mathcal{F}$의 지지집합은 $\mathcal{G}$의 지지집합의 하위 집합이다. \end{enumerate} \end{lemma}

\begin{proof} 부품(1)은 정의에 의해 유지된다. 부품 (2) 및 (3)는 $\mathcal{F}$ 및 $\mathcal{G}$ ~ $U_{Zar}$의 제한 사항에 대해 유지되므로 유지된다. 가군, 보조정리 \ref{modules-lemma-support-section-closed}를 참조하라. 부분(4)은 보조정리 \ref{etale-cohomology-lemma-zero-over-image} 부분(3)의 직접적인 결과이다. 부품 (5) 및 (6)는 다른 부품에서 이어집니다. \end{proof}

\begin{lemma} \label{etale-cohomology-lemma-support-sheaf-rings-closed} $S_\etale$의 환의 층의 지지집합이 닫혔습니다. \end{lemma}

\begin{proof} 이것은 (우리 관례에 따르면) 환이 $0$ 필요충분조건은 $1 = 0$이기 때문에 사실이다. 따라서 지지집합은 층의 환은 절 유닛의 지지집합이다. \end{proof}





```

### 수정 번역

```tex
\section{아벨 층의 지지집합}
\label{etale-cohomology-section-support}

\noindent
먼저 국소 절단의 지지집합을 다룬다.

\begin{lemma}
\label{etale-cohomology-lemma-support-subsheaf-final}
$S$를 스킴이라 하자. $\mathcal{F}$를 $S$의 에탈 토포스의 종말 대상의 부분층이라 하자
(사이트 장의 예 \ref{sites-example-singleton-sheaf}를 보라).
그러면 $\mathcal{F} = h_W$를 만족하는 유일한 열린 부분 $W \subset S$가 존재한다.
\end{lemma}

\begin{proof}
이 조건은 $\Ob(S_\etale)$의 모든 $\varphi : U \to S$에 대해
$\mathcal{F}(U)$가 한 원소 집합이거나 빈집합이라는 뜻이다.
특히 국소 절단들은 항상 붙일 수 있다.
$\mathcal{F}(U) \not = \emptyset$이면 $\mathcal{F}(\varphi(U)) \not = \emptyset$이다.
이는 $\{\varphi : U \to \varphi(U)\}$가 피복이기 때문이다.
따라서 $W = \bigcup_{\varphi : U \to S, \mathcal{F}(U) \not = \emptyset} \varphi(U)$로 잡으면 된다.
\end{proof}

\begin{lemma}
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


\begin{definition}
\label{etale-cohomology-definition-support}
$S$를 스킴이라 하고 $\mathcal{F}$를 $S_\etale$ 위의 아벨 층이라 하자.
\begin{enumerate}
\item {\it $\mathcal{F}$의 지지집합}이란 $s$ 위에 놓인 임의의(동치로, 어떤 하나의) 기하점 $\overline{s}$에 대해
$\mathcal{F}_{\overline{s}} \not = 0$인 점 $s \in S$들의 집합이다.
\item $\sigma \in \mathcal{F}(U)$를 절단이라 하자.
{\it $\sigma$의 지지집합}이란 닫힌 부분집합 $U \setminus W$이다.
여기서 $W \subset U$는 $\sigma$를 제한하면 영이 되는 $U$의 가장 큰 열린 부분집합이다.
보조정리 \ref{etale-cohomology-lemma-zero-over-image}를 보라.
\end{enumerate}
\end{definition}

\noindent
일반적으로 아벨 층의 지지집합은 닫혀 있지 않다.
예를 들어 $S = \mathbf{A}^1_{\mathbf{C}}$라 하자.
$i_t : \Spec(\mathbf{C}) \to S$를 점 $t \in \mathbf{C}$의 포함사상이라 하자.
뒤에서 $\mathcal{F}_t = i_{t, *}(\mathbf{Z}/2\mathbf{Z})$가 지지집합이 정확히 $\{t\}$인 아벨 층임을 볼 것이다.
절 \ref{etale-cohomology-section-closed-immersions}를 보라. 그러면
$$
\bigoplus\nolimits_{n \in \mathbf{N}} \mathcal{F}_n
$$
는 지지집합이 $\{1, 2, 3, \ldots\} \subset S$인 아벨 층이다.
이는 줄기를 취하는 함자가 여극한과 가환하기 때문이다. 보조정리 \ref{etale-cohomology-lemma-stalk-exact}를 보라.
따라서 지지집합이 닫혀 있지 않은 아벨 층의 예를 얻었다.
다음은 층과 절단의 지지집합에 관한 기본적인 사실들이다.

\begin{lemma}
\label{etale-cohomology-lemma-support-section-closed}
$S$를 스킴이라 하고 $\mathcal{F}$를 $S_\etale$ 위의 아벨 층이라 하자.
$U \in \Ob(S_\etale)$와 $\sigma \in \mathcal{F}(U)$가 주어졌다고 하자.
\begin{enumerate}
\item $\sigma$의 지지집합은 $U$에서 닫혀 있다.
\item $\sigma + \sigma'$의 지지집합은 $\sigma, \sigma' \in \mathcal{F}(U)$의 지지집합들의 합집합에 포함된다.
\item $\varphi : \mathcal{F} \to \mathcal{G}$가 $S_\etale$ 위의 아벨 층의 사상이면,
$\varphi(\sigma)$의 지지집합은 $\sigma \in \mathcal{F}(U)$의 지지집합에 포함된다.
\item $\mathcal{F}$의 지지집합은 $\mathcal{F}$의 모든 국소 절단의 지지집합들의 상의 합집합이다.
\item $\mathcal{F} \to \mathcal{G}$가 전사이면 $\mathcal{G}$의 지지집합은 $\mathcal{F}$의 지지집합의 부분집합이다.
\item $\mathcal{F} \to \mathcal{G}$가 단사이면 $\mathcal{F}$의 지지집합은 $\mathcal{G}$의 지지집합의 부분집합이다.
\end{enumerate}
\end{lemma}

\begin{proof}
(1)은 정의에 의해 성립한다.
(2)와 (3)은 $\mathcal{F}$와 $\mathcal{G}$를 $U_{Zar}$로 제한한 경우에 성립하므로 따른다.
가군 장의 보조정리 \ref{modules-lemma-support-section-closed}를 보라.
(4)는 보조정리 \ref{etale-cohomology-lemma-zero-over-image}의 (3)에서 바로 따른다.
(5)와 (6)은 다른 항들로부터 따른다.
\end{proof}

\begin{lemma}
\label{etale-cohomology-lemma-support-sheaf-rings-closed}
$S_\etale$ 위의 환의 층의 지지집합은 닫혀 있다.
\end{lemma}

\begin{proof}
우리의 관례에 따르면 환이 $0$일 필요충분조건은 $1 = 0$이다.
따라서 환의 층의 지지집합은 단위원 절단의 지지집합이므로 결론이 성립한다.
\end{proof}





```

### 원문의 표기와 구별할 사항

- 자연수 첨자의 직합과 {1,2,3,...}이라는 지지집합 표기를 원문대로 유지한다. 자연수에 영을 포함할지에 관한 표기 관례를 이 번역에서 바꾸지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-374

원문 표현: `Supports of abelian sheaves`

선택한 번역: `아벨 층의 지지집합`

제목 밖으로 떨어진 지원을 복원한다. KMS support는 지지집합·받침을 제시한다. 기존의 전문 용어인 지지집합을 일관되게 쓴다.

이전 표현과의 비교: `지원`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: KMS의 어휘 근거이며 모든 층 문장의 학술 전거는 아니다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-375

원문 표현: `subsheaf of the final`

선택한 번역: `종말 대상의 부분층`

마지막의 하위 묶음이 아니라 토포스의 종말 대상의 부분층이다. 다음 한 원소 또는 빈집합 조건으로 뜻을 확인한다.

이전 표현과의 비교: `최종의 하위 묶음`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: terminal object 사전 검색은 빈 결과였다. 원문 정의에 맞추어 잠정 용어를 사용한다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-376

원문 표현: `local sections always glue`

선택한 번역: `국소 절단들은 항상 붙일 수 있다`

국소 절은 문서의 절이 아니다. 중첩 위에서 자동으로 일치하므로 붙일 수 있다는 문맥을 보존한다.

이전 표현과의 비교: `로컬 절은 항상 붙이다`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 새 증명을 더하지 않고 원문의 붙임 주장을 옮긴다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-377

원문 표현: `for any (some) geometric point`

선택한 번역: `임의의(동치로, 어떤 하나의) 기하점`

어떤 기하점을 골라도 줄기의 동형류가 같다는 앞선 문맥에 따라 양화 조건을 온전히 복원한다.

이전 표현과의 비교: `(일부) 기하점`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 선택한 점의 독립성을 사용하지만 별도 수학 가정을 추가하지 않는다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-378

원문 표현: `The {\it support of $\sigma$}`

선택한 번역: `{\it $\sigma$의 지지집합}`

층의 지지집합은 일반적으로 닫혀 있지 않지만 절단의 지지집합은 영이 되는 최대 열린집합의 여집합으로 닫혀 있다는 구별을 유지한다.

이전 표현과의 비교: `지지집합의 sigma`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 일반 함수 지지집합 관례를 층에 무조건 적용하지 않는다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-379

원문 표현: `the union of the supports`

선택한 번역: `지지집합들의 합집합에 포함된다`

원문에서 사라진 합집합을 복원한다. 두 지지집합 각각에 포함된다는 더 강하고 틀린 주장으로 읽히지 않게 한다.

이전 표현과의 비교: `지원 집합에 포함`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: KMS union의 합집합 용례와 원문 포함관계를 함께 확인했다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-380

원문 표현: `the union of the images`

선택한 번역: `지지집합들의 상의 합집합`

각 절단은 서로 다른 에탈 대상 위에 있으므로 그 지지집합 자체가 아니라 밑스킴으로의 상들을 합친다.

이전 표현과의 비교: `로컬 절 지원 이미지의 통합`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 원문이 명시한 상과 합집합을 모두 유지한다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-381

원문 표현: `is surjective then the support`

선택한 번역: `가 전사이면`

전사일 때 공역 층의 지지집합이 정의역에 포함되고, 단사일 때는 반대 포함이라는 두 방향을 각각 보존한다.

이전 표현과의 비교: `하위 집합`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 수식의 F와 G를 바꾸지 않고 원문 두 항을 따로 확인했다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.

#### KO-ETALE-CHOICE-382

원문 표현: `unit section`

선택한 번역: `단위원 절단`

절 유닛이 아니라 곱셈의 단위원에 대응하는 절단이다. 환이 영환인 것과 1=0이 동치라는 원문의 관례를 연결한다.

이전 표현과의 비교: `절 유닛`

[실제로 열람한 전거와 그 범위](../KO-ETALE_BATCH21_CONSULTED_CANON.json)

근거의 한계: 원문 등식이 단위원의 뜻을 고정하며 임의의 가역원으로 확대하지 않는다.

원문과 실제 어휘 전거를 바탕으로 한 편집 판단이며 보정된 확률은 아니다.
