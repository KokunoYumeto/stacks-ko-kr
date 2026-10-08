[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-006

`remark-functorial-locally-constant-on-connected`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L10294)

연속 준동형을 동형사상으로 강화한 오역을 고친다. 당김과 호환되는 대상은 보조정리 자체가 아니라 그 범주 동치들이다. 화살표 방향, 당김 기호와 도식은 보존한다.

### 공식 원문

```tex
\label{remark-functorial-locally-constant-on-connected}
The equivalences of Lemmas \ref{lemma-locally-constant-on-connected} and
\ref{lemma-locally-constant-on-connected-geom-unibranch}
are compatible with pullbacks. For example, suppose $f : Y \to X$
is a morphism of connected schemes. Let $\overline{y}$ be geometric
point of $Y$ and set $\overline{x} = f(\overline{y})$.
Then the diagram
$$
\xymatrix{
\text{finite locally constant sheaves of sets on }Y_\etale
\ar[r] &
\text{finite }\pi_1(Y, \overline{y})\text{-sets} \\
\text{finite locally constant sheaves of sets on }X_\etale
\ar[r] \ar[u]_{f^{-1}} &
\text{finite }\pi_1(X, \overline{x})\text{-sets} \ar[u]
}
$$
is commutative, where the vertical arrow on the right comes
from the continuous homomorphism
$\pi_1(Y, \overline{y}) \to \pi_1(X, \overline{x})$
induced by $f$. This follows immediately from
the commutative diagram in
Fundamental Groups, Theorem \ref{pione-theorem-fundamental-group}.
A similar result holds for the other cases.
\end{remark}
```

### 이전 번역

```tex
\label{etale-cohomology-remark-functorial-locally-constant-on-connected}
기본정리 \ref{etale-cohomology-lemma-locally-constant-on-connected}와
\ref{etale-cohomology-lemma-locally-constant-on-connected-geom-unibranch}
당김과 호환된다. 예에 대해 $f : Y \to X$라고 가정한다.
연결 스킴의 사상이다. $\overline{y}$를 기하학적이라고 하자
$Y$ 및 집합 $\overline{x} = f(\overline{y})$의 지점이다.
그런 다음 다이어그램
$$
\xymatrix{
\text{집합의 유한 국소상수층으로서 }Y_\etale\text{ 위의 것}
\ar[r] &
\text{유한 }\pi_1(Y, \overline{y})\text{-집합} \\
\text{집합의 유한 국소상수층으로서 }X_\etale\text{ 위의 것}
\ar[r] \ar[u]_{f^{-1}} &
\text{유한 }\pi_1(X, \overline{x})\text{-집합} \ar[u]
}
$$
가환적이며 오른쪽의 수직 화살표가 나타납니다.
연속 동형으로부터
$\pi_1(Y, \overline{y}) \to \pi_1(X, \overline{x})$
$f$에 의해 유도되었다. 이는 다음에서 바로 이어집니다.
가환 도식
기본 그룹, 정리 \ref{pione-theorem-fundamental-group}.
다른 경우에도 비슷한 결과가 나타납니다.
\end{remark}
```

### 수정 번역

```tex
\label{etale-cohomology-remark-functorial-locally-constant-on-connected}
보조정리 \ref{etale-cohomology-lemma-locally-constant-on-connected}와
\ref{etale-cohomology-lemma-locally-constant-on-connected-geom-unibranch}의 동치들은
당김과 호환된다. 예를 들어, $f : Y \to X$가 연결 스킴 사이의 사상이라고 하자.
$\overline{y}$를 $Y$의 기하점이라 하고 $\overline{x} = f(\overline{y})$로 놓자.
그러면 다음 도식은 가환한다.
$$
\xymatrix{
\text{집합의 유한 국소상수층으로서 }Y_\etale\text{ 위의 것}
\ar[r] &
\text{유한 }\pi_1(Y, \overline{y})\text{-집합} \\
\text{집합의 유한 국소상수층으로서 }X_\etale\text{ 위의 것}
\ar[r] \ar[u]_{f^{-1}} &
\text{유한 }\pi_1(X, \overline{x})\text{-집합} \ar[u]
}
$$
여기서 오른쪽 수직 화살표는 $f$가 유도하는 연속 준동형
$\pi_1(Y, \overline{y}) \to \pi_1(X, \overline{x})$에서 나온다.
이는 기본군 장의 정리 \ref{pione-theorem-fundamental-group}에 있는
가환 도식에서 곧바로 따른다. 다른 경우에도 비슷한 결과가 성립한다.
\end{remark}
```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-041

원문 표현: `continuous homomorphism`

선택한 번역: `연속 준동형`

동형사상이라는 잘못된 강화만 제거한다. 도식의 두 기본군 및 화살표 방향은 그대로이다.

의미 복원은 고정 원문의 완전한 논증을 근거로 한다. 한국어 용어의 독립된 학술 용례가 모두 입증됐다는 뜻은 아니다.

전문가의 후속 검토가 특히 유익한 표현이다.


