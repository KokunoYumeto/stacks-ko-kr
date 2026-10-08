[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-010

`lemma-stalk-gives-point`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L3370)

기하적 올, 사이트의 점, 줄기 함자, 유한 극한의 보존 및 피복의 전사성 사이의 논증을 완전한 문장으로 연결한다. 분리된 합집합 대신 서로소 합, 싱글톤 대신 한 원소 집합으로 뜻을 명확히 한다. 두 줄기의 같은 여극한이라는 결론과 모든 참조를 보존한다.

### 공식 원문

```tex
\label{lemma-stalk-gives-point}
Let $S$ be a scheme. Let $\overline{s}$ be a geometric point of $S$.
Consider the functor
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{ such that }(U, \overline{u})
\text{ is an \'etale neighbourhood of }\overline{s}\}.
\end{align*}
Here $|U_{\overline{s}}|$ denotes the underlying set of the geometric fibre.
Then $u$ defines a point $p$ of the site $S_\etale$
(Sites, Definition \ref{sites-definition-point})
and its associated stalk functor $\mathcal{F} \mapsto \mathcal{F}_p$
(Sites, Equation \ref{sites-equation-stalk})
is the functor $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
defined above.
\end{lemma}

\begin{proof}
In the proof of
Lemma \ref{lemma-geometric-lift-to-cover}
we have seen that the scheme $U_{\overline{s}}$ is a disjoint union of
schemes isomorphic to $\overline{s}$. Thus we can also think of
$|U_{\overline{s}}|$ as the set of geometric points of $U$ lying over
$\overline{s}$, i.e., as the collection of morphisms
$\overline{u} : \overline{s} \to U$ fitting into the diagram of
Definition \ref{definition-geometric-point}.
From this it follows that $u(S)$ is a singleton, and that
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$
whenever $U \to V$ and $W \to V$ are morphisms in $S_\etale$.
And, given a covering $\{U_i \to U\}_{i \in I}$ in $S_\etale$
we see that $\coprod u(U_i) \to u(U)$ is surjective by
Lemma \ref{lemma-geometric-lift-to-cover}.
Hence
Sites, Proposition \ref{sites-proposition-point-limits}
applies, so $p$ is a point of the site $S_\etale$.
Finally, our functor $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
is given by exactly the same colimit as the functor
$\mathcal{F} \mapsto \mathcal{F}_p$ associated to $p$ in
Sites, Equation \ref{sites-equation-stalk}
which proves the final assertion.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-stalk-gives-point}
$S$를 스킴으로 설정한다. $\overline{s}$를 $S$의 기하점으로 설정한다.
함자를 고려해보세요.
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{이고 }(U, \overline{u})
\text{가 }\overline{s}\text{의 에탈 근방인 것}\}.
\end{align*}
여기서 $|U_{\overline{s}}|$는 기하 올의 기본 집합을 나타냅니다.
그 다음에$u$점을 정의합니다$p$~의사이트 $S_\etale$
(사이트, 정의 \ref{sites-definition-point})
및 관련 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$
(사이트, 방정식 \ref{sites-equation-stalk})
함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$ 입니다
위에 정의되어 있다.
\end{lemma}

\begin{proof}
증명에서
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}
우리는 스킴 $U_{\overline{s}}$가 다음의 분리된 합집합이라는 것을 보았습니다.
스킴은 $\overline{s}$와 동형이다. 따라서 우리는 또한 생각할 수 있습니다
$|U_{\overline{s}}|$ 집합의 기하점의 $U$가 누워 있는 것처럼
$\overline{s}$, 즉 사상의 컬렉션으로
$\overline{u} : \overline{s} \to U$ 다이어그램에 적합
정의 \ref{etale-cohomology-definition-geometric-point}.
이것으로부터 $u(S)$는 싱글톤이고,
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$
$U \to V$ 및 $W \to V$가 $S_\etale$에서 사상일 때마다.
그리고 주어진피복 $\{U_i \to U\}_{i \in I}$~에$S_\etale$
우리는 $\coprod u(U_i) \to u(U)$가 전사라는 것을 알 수 있다.
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}.
따라서
사이트, 명제 \ref{sites-proposition-point-limits}
적용되므로 $p$는 사이트 $S_\etale$의 지점이다.
마지막으로, 우리의 함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$
함자와 정확히 동일한 여극한에 의해 제공된다.
$\mathcal{F} \mapsto \mathcal{F}_p$는 다음의 $p$에 연결되어 있다.
사이트, 방정식 \ref{sites-equation-stalk}
이는 최종 주장을 증명한다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-stalk-gives-point}
$S$를 스킴이라 하고 $\overline{s}$를 $S$의 기하점이라 하자.
다음 함자를 생각하자.
\begin{align*}
u : S_\etale & \longrightarrow \textit{Sets}, \\
U & \longmapsto
|U_{\overline{s}}|
=
\{\overline{u} \text{이고 }(U, \overline{u})
\text{가 }\overline{s}\text{의 에탈 근방인 것}\}.
\end{align*}
여기서 $|U_{\overline{s}}|$는 기하적 올의 바탕 집합을 나타낸다.
그러면 $u$는 사이트 $S_\etale$의 점 $p$를 정의한다
(사이트 장의 정의 \ref{sites-definition-point}).
또한 이에 대응하는 줄기 함자 $\mathcal{F} \mapsto \mathcal{F}_p$
(사이트 장의 식 \ref{sites-equation-stalk})는 위에서 정의한 함자
$\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$와 같다.
\end{lemma}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}의 증명에서,
스킴 $U_{\overline{s}}$가 $\overline{s}$와 동형인 스킴들의 서로소 합임을 보았다.
따라서 $|U_{\overline{s}}|$를 $\overline{s}$ 위에 놓인 $U$의 기하점들의
집합, 즉 정의 \ref{etale-cohomology-definition-geometric-point}의 도식에 들어가는 사상
$\overline{u} : \overline{s} \to U$들의 모음으로 생각할 수도 있다.
이로부터 $u(S)$가 한 원소 집합이고, $U \to V$와 $W \to V$가
$S_\etale$의 사상이면
$u(U \times_V W) = u(U) \times_{u(V)} u(W)$임을 알 수 있다.
또한 $S_\etale$의 피복 $\{U_i \to U\}_{i \in I}$가 주어지면,
보조정리 \ref{etale-cohomology-lemma-geometric-lift-to-cover}에 의해
$\coprod u(U_i) \to u(U)$는 전사이다.
따라서 사이트 장의 명제 \ref{sites-proposition-point-limits}를 적용할 수 있고,
$p$는 사이트 $S_\etale$의 점이다.
마지막으로, 함자 $\mathcal{F} \mapsto \mathcal{F}_{\overline{s}}$는
사이트 장의 식 \ref{sites-equation-stalk}에서 $p$에 대응시킨 함자
$\mathcal{F} \mapsto \mathcal{F}_p$와 정확히 같은 여극한으로 주어진다.
이로써 마지막 주장도 증명된다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-058

원문 표현: `disjoint union / singleton`

선택한 번역: `서로소 합 / 한 원소 집합`

분리성 가정을 추가하지 않고 집합과 스킴의 합을 구별한다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-059

원문 표현: `point of a site / associated stalk functor`

선택한 번역: `사이트의 점 / 대응하는 줄기 함자`

기하점에서 만든 점과 그 줄기를 잇는 정의·참조·유한 극한 조건을 빠뜨리지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


