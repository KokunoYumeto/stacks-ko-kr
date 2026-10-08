[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-028

`lemma-blow-up-square-h`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23577)

본질적 상에 속한다는 가정과 지정된 사상들의 유사동형 조건을 연결한다. 층화된 밀어붙임 그림과 단사성에 기초한 짧은 증명을 유지한다.

### 공식 원문

```tex
\label{lemma-blow-up-square-h}
With notation as above, if $K$ is in the essential image
of $R\epsilon_*$, then the maps $c^K_{X, Z, X', E}$ of
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-c-square}
are quasi-isomorphisms.
\end{lemma}

\begin{proof}
Denote ${}^\#$ sheafification in the h topology.
We have seen in More on Flatness, Lemma \ref{flat-lemma-blow-up-square-h}
that $h_X^\# = h_Z^\# \amalg_{h_E^\#} h_{X'}^\#$. On the other hand,
the map $h_E^\# \to h_{X'}^\#$ is injective as $E \to X'$ is a
monomorphism. Thus this lemma is a special case of
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-descent-squares-helper}
(which itself is a formal consequence of
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-square-triangle}).
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-h} 위와 같이 표기하면 $K$가 $R\epsilon_*$의 필수 이미지에 있는 경우 코호몰로지의 $c^K_{X, Z, X', E}$ 맵은 사이트, 보조정리에 있다. \ref{sites-cohomology-lemma-c-square}는 준동형사상이다. \end{lemma}

\begin{proof} h 위상에 ${}^\#$ 층화를 나타냅니다. 우리는 평탄도에 대한 추가 정보, 보조정리 \ref{flat-lemma-blow-up-square-h}, 즉 $h_X^\# = h_Z^\# \amalg_{h_E^\#} h_{X'}^\#$를 보았습니다. 반면, 지도 $h_E^\# \to h_{X'}^\#$는 $E \to X'$가 단사 사상이므로 단사적이다. 따라서 이 보조정리는 사이트, 보조정리 \ref{sites-cohomology-lemma-descent-squares-helper}에 대한 코호몰로지의 특별한 경우입니다(이 자체는 사이트, 보조정리에 대한 코호몰로지의 공식적인 결과이다. \ref{sites-cohomology-lemma-square-triangle}). \end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-blow-up-square-h}
위의 표기를 사용하자. $K$가 $R\epsilon_*$의 본질적 상에 속하면,
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-c-square}에 나오는
사상들 $c^K_{X, Z, X', E}$는 유사동형사상이다.
\end{lemma}

\begin{proof}
h 위상에 대한 층화를 ${}^\#$로 나타내자.
평탄성에 관한 추가 내용 장의 보조정리 \ref{flat-lemma-blow-up-square-h}에서
$h_X^\# = h_Z^\# \amalg_{h_E^\#} h_{X'}^\#$임을 보았다.
한편 $E \to X'$가 단사 사상이므로 사상 $h_E^\# \to h_{X'}^\#$는 단사이다.
따라서 이 보조정리는 사이트 위의 코호몰로지 장의
보조정리 \ref{sites-cohomology-lemma-descent-squares-helper}의 특수한 경우이다.
그 보조정리 자체는 같은 장의 보조정리
\ref{sites-cohomology-lemma-square-triangle}에서 형식적으로 따른다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 이 보조정리의 c 아래첨자 순서는 X,Z,X',E이며 다음 명제의 X,X',Z,E와 다르다. 공식 원문 그대로 둔다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-120

원문 표현: `quasi-isomorphisms / formal consequence`

선택한 번역: `유사동형사상 / 형식적으로 따른다`

앞선 수정의 구별 규칙을 재사용한다. 일반 준동형사상과 구별하고, 참조한 보조정리에서 형식적으로 따라온다는 논리 관계를 유지한다.

#### KO-ETALE-CHOICE-121

원문 표현: `indices of c`

선택한 번역: `각 원문의 순서 보존`

앞 보조정리와 다음 명제의 X,Z,X',E 및 X,X',Z,E를 번역에서 하나로 표준화하지 않았다. 원문 기호와의 충실성을 우선한다.


