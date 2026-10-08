[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-052

`section-cech-ss`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1750)

단사 대상과 단사 사상의 차이, 이중 복합체의 행과 열, 양의 차수에서의 완전성, 두 페이지 사이의 논리 연결을 복원한다. 체코라는 나라 이름으로 번역된 Čech 제목도 바로잡는다.

### 공식 원문

```tex
\section{The {\v C}ech-to-cohomology spectral sequence}
\label{section-cech-ss}

\noindent
This spectral sequence is fundamental in proving foundational results on
cohomology of sheaves.

\begin{lemma}
\label{lemma-forget-injectives}
The forgetful functor $\textit{Ab}(\mathcal{C})\to \textit{PAb}(\mathcal{C})$
transforms injectives into injectives.
\end{lemma}

\begin{proof}
This is formal using the fact that the forgetful functor has a left adjoint,
namely sheafification, which is an exact functor. For more details see
Cohomology on Sites,
Lemma \ref{sites-cohomology-lemma-injective-abelian-sheaf-injective-presheaf}.
\end{proof}

\begin{theorem}
\label{theorem-cech-ss}
Let $\mathcal{C}$ be a site. For any covering
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ of $U \in \Ob(\mathcal{C})$
and any abelian sheaf $\mathcal{F}$ on $\mathcal{C}$
there is a spectral sequence
$$
E_2^{p, q}
=
\check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}))
\Rightarrow
H^{p+q}(U, \mathcal{F}),
$$
where $\underline{H}^q(\mathcal{F})$ is the abelian presheaf
$V \mapsto H^q(V, \mathcal{F})$.
\end{theorem}

\begin{proof}
Choose an injective resolution $\mathcal{F}\to \mathcal{I}^\bullet$ in
$\textit{Ab}(\mathcal{C})$, and consider the double complex
$\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet)$
and the maps
$$
\xymatrix{
\Gamma(U, I^\bullet) \ar[r] &
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet) \\
& \check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}) \ar[u]
}
$$
Here the horizontal map is the natural map
$\Gamma(U, I^\bullet) \to
\check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet)$
to the left column, and the vertical map is induced by
$\mathcal{F}\to \mathcal{I}^0$ and lands in the bottom row.
By assumption, $\mathcal{I}^\bullet$ is a complex of injectives in
$\textit{Ab}(\mathcal{C})$, hence by
Lemma \ref{lemma-forget-injectives}, it is a complex of injectives in
$\textit{PAb}(\mathcal{C})$. Thus, the rows of the double complex are
exact in positive degrees (Lemma \ref{lemma-hom-injective}), and
the kernel of $\check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet)
\to \check{\mathcal{C}}^1(\mathcal{U}, \mathcal{I}^\bullet)$
is equal to
$\Gamma(U, \mathcal{I}^\bullet)$, since $\mathcal{I}^\bullet$
is a complex of sheaves. In particular, the cohomology of the total complex
is the standard
cohomology of the global sections functor $H^0(U, \mathcal{F})$.

\medskip\noindent
For the vertical direction, the $q$th cohomology group of the $p$th column is
$$
\prod_{i_0, \ldots, i_p}
H^q(U_{i_0} \times_U \ldots \times_U U_{i_p}, \mathcal{F})
=
\prod_{i_0, \ldots, i_p}
\underline{H}^q(\mathcal{F})(U_{i_0} \times_U \ldots \times_U U_{i_p})
$$
in the entry $E_1^{p, q}$. So this is a standard double complex spectral
sequence, and the $E_2$-page is as prescribed. For more details see
Cohomology on Sites,
Lemma \ref{sites-cohomology-lemma-cech-spectral-sequence}.
\end{proof}

\begin{remark}
\label{remark-grothendieck-ss}
This is a Grothendieck spectral sequence for the composition of functors
$$
\textit{Ab}(\mathcal{C}) \longrightarrow
\textit{PAb}(\mathcal{C}) \xrightarrow{\check H^0} \textit{Ab}.
$$
\end{remark}









```

### 이전 번역

```tex
\section{체코-to-코호몰로지 스펙트럼 열} \label{etale-cohomology-section-cech-ss}

\noindent 이 스펙트럼 열은 층의 코호몰로지에 대한 기초 결과를 증명하는 데 필수적이다.

\begin{lemma} \label{etale-cohomology-lemma-forget-injectives} 건망증이 있는 함자 $\textit{Ab}(\mathcal{C})\to \textit{PAb}(\mathcal{C})$는 분사를 분사로 변환한다. \end{lemma}

\begin{proof} 이는 건망증이 있는 함자에 왼쪽 수반, 즉 층화가 있다는 사실을 사용하여 형식화한 것이다. 이는 완전 함자이다. 자세한 내용은 사이트, 보조정리 \ref{sites-cohomology-lemma-injective-abelian-sheaf-injective-presheaf}의 코호몰로지를 참조하라. \end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-cech-ss}
$\mathcal{C}$를 사이트로 설정한다. 피복
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ 중 $U \in \Ob(\mathcal{C})$
그리고 어떤아벨 층 $\mathcal{F}$~에$\mathcal{C}$
스펙트럼 열이 있습니다
$$
E_2^{p, q}
=
\check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}))
\Rightarrow
H^{p+q}(U, \mathcal{F}),
$$
여기서 $\underline{H}^q(\mathcal{F})$는 아벨 전층이다.
$V \mapsto H^q(V, \mathcal{F})$.
\end{theorem}

\begin{proof}
다음에서 단사 분해 $\mathcal{F}\to \mathcal{I}^\bullet$를 선택하세요.
$\textit{Ab}(\mathcal{C})$, 그리고 이중 복합체를 고려하세요.
$\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet)$
그리고 지도
$$
\xymatrix{
\Gamma(U, I^\bullet) \ar[r] &
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet) \\
& \check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}) \ar[u]
}
$$
여기서 수평 지도는 자연 지도이다.
$\Gamma(U, I^\bullet) \to
\check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet)$
왼쪽 열에 수직 맵이 유도된다.
$\mathcal{F}\to \mathcal{I}^0$ 그리고 맨 아래 줄에 위치한다.
가정에 의해, $\mathcal{I}^\bullet$는 injectives의 복합체이다.
$\textit{Ab}(\mathcal{C})$, 따라서
보조정리 \ref{etale-cohomology-lemma-forget-injectives}, 그것은 다음의 분사의 복합체이다.
$\textit{PAb}(\mathcal{C})$. 따라서 이중 복합체의 행은 다음과 같습니다.
양의 각도로 정확함(보조정리 \ref{etale-cohomology-lemma-hom-injective})
그만큼핵$\check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet)
\to \check{\mathcal{C}}^1(\mathcal{U}, \mathcal{I}^\bullet)$
는 다음과 같다
$\Gamma(U, \mathcal{I}^\bullet)$, 이후 $\mathcal{I}^\bullet$
층의 복합체이다. 특히, 전체 복합체 중 코호몰로지
표준이다
대역 절단 함자 $H^0(U, \mathcal{F})$의 코호몰로지.

\medskip\noindent
수직 방향의 경우,$q$일코호몰로지그룹$p$번째 열은
$$
\prod_{i_0, \ldots, i_p}
H^q(U_{i_0} \times_U \ldots \times_U U_{i_p}, \mathcal{F})
=
\prod_{i_0, \ldots, i_p}
\underline{H}^q(\mathcal{F})(U_{i_0} \times_U \ldots \times_U U_{i_p})
$$
항목 $E_1^{p, q}$에 있다. 따라서 이것은 표준 이중 복합체 스펙트럼이다.
순서이며 $E_2$ 페이지는 규정에 따릅니다. 자세한 내용은 다음을 참조하라.
코호몰로지 사이트에,
보조정리 \ref{sites-cohomology-lemma-cech-spectral-sequence}.
\end{proof}

\begin{remark} \label{etale-cohomology-remark-grothendieck-ss} 이것은 함자 $$
\textit{Ab}(\mathcal{C}) \longrightarrow
\textit{PAb}(\mathcal{C}) \xrightarrow{\check H^0} \textit{Ab}.
$$ \end{remark}의 구성에 대한 그로텐디크 스펙트럼 열이다.









```

### 수정 번역

```tex
\section{Čech 코호몰로지에서 층 코호몰로지로 가는 스펙트럼 열}
\label{etale-cohomology-section-cech-ss}

\noindent
이 스펙트럼 열은 층 코호몰로지의 기초적인 결과들을 증명하는 데 핵심적인 역할을 한다.

\begin{lemma}
\label{etale-cohomology-lemma-forget-injectives}
망각 함자 $\textit{Ab}(\mathcal{C})\to \textit{PAb}(\mathcal{C})$는 단사 대상을 단사 대상으로 보낸다.
\end{lemma}

\begin{proof}
망각 함자가 완전한 왼쪽 수반, 즉 층화를 갖는다는 사실로부터 형식적으로 따른다.
자세한 내용은 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-injective-abelian-sheaf-injective-presheaf}를 보라.
\end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-cech-ss}
$\mathcal{C}$를 사이트라 하자.
$U \in \Ob(\mathcal{C})$의 임의의 피복 $\mathcal{U} = \{U_i \to U\}_{i \in I}$와
$\mathcal{C}$ 위의 임의의 아벨 층 $\mathcal{F}$에 대해 다음 스펙트럼 열이 존재한다.
$$
E_2^{p, q}
=
\check H^p(\mathcal{U}, \underline{H}^q(\mathcal{F}))
\Rightarrow
H^{p+q}(U, \mathcal{F}),
$$
여기서 $\underline{H}^q(\mathcal{F})$는 $V \mapsto H^q(V, \mathcal{F})$로 주어지는 아벨 전층이다.
\end{theorem}

\begin{proof}
$\textit{Ab}(\mathcal{C})$에서 단사 분해 $\mathcal{F}\to \mathcal{I}^\bullet$를 택하고,
이중 복합체 $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet)$와 다음 사상들을 생각하자.
$$
\xymatrix{
\Gamma(U, I^\bullet) \ar[r] &
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{I}^\bullet) \\
& \check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}) \ar[u]
}
$$
여기서 수평 사상은 왼쪽 열로 가는 자연사상
$\Gamma(U, I^\bullet) \to \check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet)$이다.
수직 사상은 $\mathcal{F}\to \mathcal{I}^0$로부터 유도되며 맨 아래 행에 값을 갖는다.
가정에 의해 $\mathcal{I}^\bullet$는 $\textit{Ab}(\mathcal{C})$의 단사 대상들로 이루어진 복합체이므로,
보조정리 \ref{etale-cohomology-lemma-forget-injectives}에 의해 $\textit{PAb}(\mathcal{C})$에서도 단사 대상들의 복합체이다.
따라서 이중 복합체의 행들은 양의 차수에서 완전하다
(보조정리 \ref{etale-cohomology-lemma-hom-injective}). 또한
$\check{\mathcal{C}}^0(\mathcal{U}, \mathcal{I}^\bullet) \to \check{\mathcal{C}}^1(\mathcal{U}, \mathcal{I}^\bullet)$의 핵은
$\Gamma(U, \mathcal{I}^\bullet)$와 같다. 이는 $\mathcal{I}^\bullet$가 층들의 복합체이기 때문이다.
특히 전복합체의 코호몰로지는 대역 절단 함자 $H^0(U, \mathcal{F})$의 통상적인 코호몰로지이다.

\medskip\noindent
수직 방향을 보면, $p$번째 열의 $q$차 코호몰로지 군은
$$
\prod_{i_0, \ldots, i_p}
H^q(U_{i_0} \times_U \ldots \times_U U_{i_p}, \mathcal{F})
=
\prod_{i_0, \ldots, i_p}
\underline{H}^q(\mathcal{F})(U_{i_0} \times_U \ldots \times_U U_{i_p})
$$
이며, 이는 $E_1^{p, q}$ 항에 놓인다.
따라서 이것은 통상적인 이중 복합체의 스펙트럼 열이며, $E_2$ 페이지는 정리에서 주어진 것과 같다.
자세한 내용은 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-cech-spectral-sequence}를 보라.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-grothendieck-ss}
이는 다음 함자들의 합성에 대한 Grothendieck 스펙트럼 열이다.
$$
\textit{Ab}(\mathcal{C}) \longrightarrow
\textit{PAb}(\mathcal{C}) \xrightarrow{\check H^0} \textit{Ab}.
$$
\end{remark}


```

### 원문의 표기와 구별할 사항

- 공식 원문 그림과 수평 사상에 나타나는 I^bullet는 앞의 mathcal I^bullet와 글꼴이 다르다. 별도 기록하되 수식을 조용히 바꾸지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-225

원문 표현: `Cech-to-cohomology`

선택한 번역: `Čech 코호몰로지에서 층 코호몰로지로`

Čech는 나라 이름이 아니다. 두 종류의 코호몰로지를 이어 주는 스펙트럼 열이라는 문맥을 제목에서 풀어 쓴다. 한국어 전용 학술 용례가 새로 확인되었다고 주장하지 않는다.

#### KO-ETALE-CHOICE-226

원문 표현: `injectives into injectives`

선택한 번역: `단사 대상을 단사 대상으로`

분사나 단사 사상에 대한 명제가 아니다. KMS 단사가군·단사라는 한정된 어휘와 원문 범주의 대상을 구별하여 옮긴다.

#### KO-ETALE-CHOICE-227

원문 표현: `exact left adjoint sheafification`

선택한 번역: `완전한 왼쪽 수반인 층화`

망각 함자 자체가 완전하다는 새 주장을 넣지 않는다. 단사 대상을 보존한다는 결론을 주는 것은 왼쪽 수반의 완전성이다.

#### KO-ETALE-CHOICE-228

원문 표현: `all coverings and abelian sheaves`

선택한 번역: `임의의 피복과 임의의 아벨 층`

모든 기저 대상, 피복, 아벨 층에 대한 양화를 문장으로 완성한다. 밑줄 H가 층이라고 바꾸지 않고 전층으로 유지한다.

#### KO-ETALE-CHOICE-229

원문 표현: `horizontal/vertical and row/column`

선택한 번역: `수평·수직 사상 및 행·열`

왼쪽 열로 가는 사상과 맨 아래 행으로 가는 사상을 분리한다. 두 방향을 바꾸거나 합치지 않는다.

#### KO-ETALE-CHOICE-230

원문 표현: `total-complex cohomology`

선택한 번역: `전복합체의 코호몰로지`

행의 완전성과 층 조건에서 얻는 핵을 결합하는 이유를 복원한다. 전체라는 일반어만 남기는 대신 복합체 구성의 문맥을 보존한다.

#### KO-ETALE-CHOICE-231

원문 표현: `E1 and E2 pages`

선택한 번역: `E1 항과 E2 페이지`

p번째 열의 q차 코호몰로지, 그 결과인 E1 항, 정리에 주어진 E2 페이지라는 순서를 유지한다. 규정에 따른다는 표현이 아니라 앞서 제시한 수식이라는 뜻이다.

#### KO-ETALE-CHOICE-232

원문 표현: `composition of functors`

선택한 번역: `함자들의 합성`

구성이라는 일반어를 합성으로 고친다. Grothendieck 스펙트럼 열에 해당하는 정확한 세 범주와 두 함자를 그대로 둔다.


