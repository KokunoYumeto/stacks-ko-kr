[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-007

`lemma-connected-ctf-locally-constant`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L13850)

복합체의 존재를 완전한 조건문으로 연결하고, 유도범주에서 동형이 아닌 경우 교집합이 비어 있다는 함의 방향을 복원한다. 열린 사상에서 서로소 열린 피복을 얻고 연결성을 쓰는 논증을 유지한다. perfect complex는 새로운 완전성 가정이 아니라 원문의 전문 용어이며 영어를 함께 적어 exact complex와의 혼동을 줄인다.

### 공식 원문

```tex
\label{lemma-connected-ctf-locally-constant}
Let $X$ be a connected scheme. Let $\Lambda$ be a Noetherian ring.
Let $K \in D_{ctf}(X_\etale, \Lambda)$ have locally constant cohomology sheaves.
Then there exists a finite complex of finite projective $\Lambda$-modules
$M^\bullet$ and an \'etale covering $\{U_i \to X\}$ such that
$K|_{U_i} \cong \underline{M^\bullet}|_{U_i}$ in $D(U_{i, \etale}, \Lambda)$.
\end{lemma}

\begin{proof}
Choose an \'etale covering $\{U_i \to X\}$ such that $K|_{U_i}$
is constant, say $K|_{U_i} \cong \underline{M_i^\bullet}_{U_i}$
for some finite complex of finite $\Lambda$-modules $M_i^\bullet$.
See Cohomology on Sites, Lemma
\ref{sites-cohomology-lemma-locally-constant}.
Observe that $U_i \times_X U_j$ is empty if $M_i^\bullet$
is not isomorphic to $M_j^\bullet$ in $D(\Lambda)$.
For each complex of $\Lambda$-modules $M^\bullet$ let
$I_{M^\bullet} =
\{i \in I \mid M_i^\bullet \cong M^\bullet\text{ in }D(\Lambda)\}$.
As \'etale morphisms are open we see that
$U_{M^\bullet} = \bigcup_{i \in I_{M^\bullet}} \Im(U_i \to X)$
is an open subset of $X$. Then $X = \coprod U_{M^\bullet}$ is a disjoint
open covering of $X$. As $X$ is connected only one $U_{M^\bullet}$
is nonempty. As $K$ is in $D_{ctf}(X_\etale, \Lambda)$ we see that $M^\bullet$
is a perfect complex of $\Lambda$-modules, see
More on Algebra, Lemma \ref{more-algebra-lemma-perfect}.
Hence we may assume $M^\bullet$ is a finite complex of finite projective
$\Lambda$-modules.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-connected-ctf-locally-constant}
$X$를 연결 스킴으로 설정한다. $\Lambda$를 뇌터 환으로 설정한다.
$K \in D_{ctf}(X_\etale, \Lambda)$이 지역적으로 상수 코호몰로지 층을 갖는다고 가정한다.
그러면 유한 사영 $\Lambda$-가군의 유한 복합체가 존재한다.
$M^\bullet$ 및 에탈 피복 $\{U_i \to X\}$
$K|_{U_i} \cong \underline{M^\bullet}|_{U_i}$~에$D(U_{i, \etale}, \Lambda)$.
\end{lemma}

\begin{proof}
에탈 피복 $\{U_i \to X\}$을 선택하여 $K|_{U_i}$
상수이다. $K|_{U_i} \cong \underline{M_i^\bullet}_{U_i}$라고 말한다.
유한 $\Lambda$-가군 $M_i^\bullet$의 유한 복합체에 대해.
사이트, 보조정리의 코호몰로지를 참조하라.
\ref{sites-cohomology-lemma-locally-constant}.
그것을 관찰하십시오$U_i \times_X U_j$비어 있는 경우$M_i^\bullet$
와 동형이 아니다$M_j^\bullet$~에$D(\Lambda)$.
$\Lambda$-가군 $M^\bullet$의 각 복합체에 대해
$I_{M^\bullet} =
\{i \in I \mid M_i^\bullet \cong M^\bullet\text{(}D(\Lambda)\text{에서)}\}$.
에탈 사상이 열려 있음을 알 수 있다.
$U_{M^\bullet} = \bigcup_{i \in I_{M^\bullet}} \Im(U_i \to X)$
$X$의 열린 부분집합이다. 그러면 $X = \coprod U_{M^\bullet}$는 분리된
$X$의 피복을 엽니다. $X$는 연결 단 하나의 $U_{M^\bullet}$이므로
비어 있지 않습니다. $K$가 $D_{ctf}(X_\etale, \Lambda)$에 있으므로 $M^\bullet$가 표시된다.
$\Lambda$-가군의 완벽한 복합체이다.
대수학에 대한 자세한 내용은 보조정리 \ref{more-algebra-lemma-perfect}이다.
그러므로 우리는 $M^\bullet$가 유한 사영의 유한 복합체라고 가정할 수 있다.
$\Lambda$-가군.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-connected-ctf-locally-constant}
$X$를 연결 스킴이라 하고 $\Lambda$를 뇌터환이라 하자.
$K \in D_{ctf}(X_\etale, \Lambda)$의 코호몰로지층들이 국소상수라고 하자.
그러면 유한 생성 사영 $\Lambda$-가군들의 유한 복합체 $M^\bullet$과
에탈 피복 $\{U_i \to X\}$가 존재하여,
$D(U_{i, \etale}, \Lambda)$에서
$K|_{U_i} \cong \underline{M^\bullet}|_{U_i}$가 성립한다.
\end{lemma}

\begin{proof}
$K|_{U_i}$가 상수가 되도록 에탈 피복 $\{U_i \to X\}$를 택하자.
즉, 유한 생성 $\Lambda$-가군들의 어떤 유한 복합체 $M_i^\bullet$에 대해
$K|_{U_i} \cong \underline{M_i^\bullet}_{U_i}$라고 하자.
사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-locally-constant}를 보라.
$M_i^\bullet$와 $M_j^\bullet$가 $D(\Lambda)$에서 동형이 아니면
$U_i \times_X U_j$는 공집합이다.
각 $\Lambda$-가군 복합체 $M^\bullet$에 대해
$I_{M^\bullet} =
\{i \in I \mid M_i^\bullet \cong M^\bullet\text{(}D(\Lambda)\text{에서)}\}$로 놓자.
에탈 사상은 열린 사상이므로
$U_{M^\bullet} = \bigcup_{i \in I_{M^\bullet}} \Im(U_i \to X)$는
$X$의 열린 부분집합이다. 따라서 $X = \coprod U_{M^\bullet}$는
$X$의 서로소 열린 피복이다. $X$가 연결이므로 공집합이 아닌
$U_{M^\bullet}$는 하나뿐이다.
$K$가 $D_{ctf}(X_\etale, \Lambda)$에 속하므로
$M^\bullet$는 $\Lambda$-가군들의 완전 복합체(perfect complex)이다.
대수학의 추가 내용 장의 보조정리 \ref{more-algebra-lemma-perfect}를 보라.
따라서 $M^\bullet$가 유한 생성 사영 $\Lambda$-가군들의 유한 복합체라고
가정해도 된다.
\end{proof}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-042

원문 표현: `not isomorphic ... empty`

선택한 번역: `동형이 아니면 ... 공집합`

가정과 결론의 방향, 유도범주 D(Lambda)에서의 동형이라는 한정을 모두 명시한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-043

원문 표현: `disjoint open covering`

선택한 번역: `서로소 열린 피복`

분리된이라는 separation 조건을 덧붙이지 않고 피복의 서로소성을 전달한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-044

원문 표현: `finite projective modules`

선택한 번역: `유한 생성 사영 가군들`

finite는 가군의 유한 생성 조건이다. 원소 수가 유한하다는 조건이나 새로운 복합체 차수 조건으로 바꾸지 않는다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-045

원문 표현: `perfect complex`

선택한 번역: `완전 복합체(perfect complex)`

perfect를 일상적인 완벽함의 주장으로 읽지 않는다. 정확한 한국어 어형의 독립된 문헌 용례가 아직 확인되지 않아 영어 전문 용어를 함께 보존한다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.


