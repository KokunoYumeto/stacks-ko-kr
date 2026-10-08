[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-009

`theorem-sheafification`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L799)

유향 여극한·전층 사상·함자적 동형의 조건을 복원한다. functorial을 함수라고 바꾸지 않는다. 마지막 원문은 자연사상 자체를 왼쪽 수반이라 부르는 부정확한 문장이다. 이를 조용히 층화 함자에 관한 정정문으로 바꾸지 않고 원문과 별도 논평을 구별한다.

### 공식 원문

```tex
\label{theorem-sheafification}
Let $\mathcal{C}$ be a site and $\mathcal{F}$ a presheaf on $\mathcal{C}$.
\begin{enumerate}
\item The rule
$$
U \mapsto \mathcal{F}^+(U) :=
\colim_{\mathcal{U} \text{ covering of }U}
\check H^0(\mathcal{U}, \mathcal{F})
$$
is a presheaf. And the colimit is a directed one.
\item There is a canonical map of presheaves $\mathcal{F} \to \mathcal{F}^+$.
\item If $\mathcal{F}$ is a separated presheaf then $\mathcal{F}^+$ is a sheaf
and the map in (2) is injective.
\item $\mathcal{F}^+$ is a separated presheaf.
\item $\mathcal{F}^\# = (\mathcal{F}^+)^+$ is a sheaf, and the canonical
map induces a functorial isomorphism
$$
\Hom_{\textit{PSh}(\mathcal{C})}(\mathcal{F}, \mathcal{G}) =
\Hom_{\Sh(\mathcal{C})}(\mathcal{F}^\#, \mathcal{G})
$$
for any $\mathcal{G} \in \Sh(\mathcal{C})$.
\end{enumerate}
\end{theorem}

\begin{proof}
See Sites, Theorem \ref{sites-theorem-plus}.
\end{proof}

\noindent
In other words, this means that the natural map
$\mathcal{F} \to \mathcal{F}^\#$ is a left adjoint to the forgetful functor
$\Sh(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$.





```

### 이전 번역

```tex
\label{etale-cohomology-theorem-sheafification}
$\mathcal{C}$를 사이트로 하고 $\mathcal{F}$를 전층으로 $\mathcal{C}$로 설정한다.
\begin{enumerate}
\item 규칙
$$
U \mapsto \mathcal{F}^+(U) :=
\colim_{\mathcal{U} \text{가 }U\text{의 피복}}
\check H^0(\mathcal{U}, \mathcal{F})
$$
전층이다. 그리고 여극한은 방향이 있는 것이다.
\item 전층 $\mathcal{F} \to \mathcal{F}^+$의 표준 맵이 있다.
\item $\mathcal{F}$가 분리된 전층인 경우 $\mathcal{F}^+$는 층이다.
(2)의 맵은 단사적이다.
\item $\mathcal{F}^+$는 분리된 전층이다.
\item $\mathcal{F}^\# = (\mathcal{F}^+)^+$는 층이고 표준
지도는 함수 동형사상을 유도한다.
$$
\Hom_{\textit{PSh}(\mathcal{C})}(\mathcal{F}, \mathcal{G}) =
\Hom_{\Sh(\mathcal{C})}(\mathcal{F}^\#, \mathcal{G})
$$
$\mathcal{G} \in \Sh(\mathcal{C})$에 대해.
\end{enumerate}
\end{theorem}

\begin{proof} 사이트, 정리 \ref{sites-theorem-plus}를 참조하라. \end{proof}

\noindent 즉, 자연지도 $\mathcal{F} \to \mathcal{F}^\#$는 망각하는 함자 $\Sh(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$에 대한 왼쪽 수반라는 뜻이다.





```

### 수정 번역

```tex
\label{etale-cohomology-theorem-sheafification}
$\mathcal{C}$를 사이트라 하고 $\mathcal{F}$를 $\mathcal{C}$ 위의 전층이라 하자.
\begin{enumerate}
\item 다음 규칙은 전층을 정의한다.
$$
U \mapsto \mathcal{F}^+(U) :=
\colim_{\mathcal{U} \text{가 }U\text{의 피복}}
\check H^0(\mathcal{U}, \mathcal{F})
$$
여기서 여극한은 유향 여극한이다.
\item 전층 사이의 표준 사상 $\mathcal{F} \to \mathcal{F}^+$가 존재한다.
\item $\mathcal{F}$가 분리 전층이면 $\mathcal{F}^+$는 층이며
(2)의 사상은 단사이다.
\item $\mathcal{F}^+$는 분리 전층이다.
\item $\mathcal{F}^\# = (\mathcal{F}^+)^+$는 층이며, 표준 사상은
모든 $\mathcal{G} \in \Sh(\mathcal{C})$에 대해 다음 함자적인 동형사상을 유도한다.
$$
\Hom_{\textit{PSh}(\mathcal{C})}(\mathcal{F}, \mathcal{G}) =
\Hom_{\Sh(\mathcal{C})}(\mathcal{F}^\#, \mathcal{G})
$$
\end{enumerate}
\end{theorem}

\begin{proof}
사이트 장의 정리 \ref{sites-theorem-plus}를 보라.
\end{proof}

\noindent
다시 말해, 자연사상 $\mathcal{F} \to \mathcal{F}^\#$는 망각함자
$\Sh(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$의 왼쪽 수반이라는 뜻이다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-055

원문 표현: `directed colimit`

선택한 번역: `유향 여극한`

임의의 방향성을 말하는 것이 아니라 지표의 유향성을 뜻한다. 독립적인 한국어 학술 용례는 이 묶음에서 아직 확인하지 못했다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-056

원문 표현: `functorial isomorphism`

선택한 번역: `함자적인 동형사상`

단지 함수의 동형이라는 표현에서 사라진 함자성을 회복한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-057

원문 표현: `map is a left adjoint`

선택한 번역: `자연사상이 왼쪽 수반`

원문의 부정확한 범주론적 표현을 조용히 고치지 않는다. 층화 함자를 뜻했을 가능성은 별도 원문 제안이며 이 번역에는 삽입하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


