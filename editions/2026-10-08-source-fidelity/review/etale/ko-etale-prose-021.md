[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-021

`lemma-glue-etale-sheaf-modification`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23167)

고유 사상과 닫힌 몰입의 조건, 2-올곱의 대상, 준역 구성, 닫힌 부분 안팎의 줄기 계산을 모두 복원한다. set은 집합이라는 명사가 아니라 놓자는 동사이고 identification은 신분증이 아니다.

### 공식 원문

```tex
\label{lemma-glue-etale-sheaf-modification}
Let $f : X' \to X$ be a proper morphism of schemes. Let $i : Z \to X$
be a closed immersion. Set $E = Z \times_X X'$. Picture
$$
\xymatrix{
E \ar[d]_g \ar[r]_j & X' \ar[d]^f \\
Z \ar[r]^i & X
}
$$
If $f$ is an isomorphism over $X \setminus Z$, then the functor
$$
\Sh(X_\etale)
\longrightarrow
\Sh(X'_\etale) \times_{\Sh(E_\etale)} \Sh(Z_\etale)
$$
is an equivalence of categories.
\end{lemma}

\begin{proof}
We will work with the $2$-fibre product category as constructed in
Categories, Example \ref{categories-example-2-fibre-product-categories}.
The functor sends $\mathcal{F}$ to the triple
$(f^{-1}\mathcal{F}, i^{-1}\mathcal{F}, c)$ where
$c : j^{-1}f^{-1}\mathcal{F} \to g^{-1}i^{-1}\mathcal{F}$
is the canonical isomorphism. We will construct a quasi-inverse functor. Let
$(\mathcal{F}', \mathcal{G}, \alpha)$ be an object
of the right hand side of the arrow.
We obtain an isomorphism
$$
i^{-1}f_*\mathcal{F}' = g_*j^{-1}\mathcal{F}'
\xrightarrow{g_*\alpha}
g_*g^{-1}\mathcal{G}
$$
The first equality is Lemma \ref{lemma-proper-base-change-f-star}.
Using this we obtain maps
$i_*\mathcal{G} \to i_*g_*g^{-1}\mathcal{G}$
and $f'_*\mathcal{F}' \to i_*g_*g^{-1}\mathcal{G}$. We set
$$
\mathcal{F} = f_*\mathcal{F}' \times_{i_*g_*g^{-1}\mathcal{G}} i_*\mathcal{G}
$$
and we claim that $\mathcal{F}$ is an object of the left hand side
of the arrow whose image in the right hand side is isomorphic to
the triple we started out with. Let us compute the stalk of $\mathcal{F}$
at a geometric point $\overline{x}$ of $X$.

\medskip\noindent
If $\overline{x}$ is not
in $Z$, then on the one hand $\overline{x}$ comes from a unique
geometric point $\overline{x}'$ of $X'$ and
$\mathcal{F}'_{\overline{x}'} = (f_*\mathcal{F}')_{\overline{x}}$
and on the other hand we have $(i_*\mathcal{G})_{\overline{x}}$
and $(i_*g_*g^{-1}\mathcal{G})_{\overline{x}}$ are singletons.
Hence we see that $\mathcal{F}_{\overline{x}}$ equals
$\mathcal{F}'_{\overline{x}'}$.

\medskip\noindent
If $\overline{x}$ is in $Z$, i.e., $\overline{x}$ is the image of
a geometric point $\overline{z}$ of $Z$, then we obtain
$(i_*\mathcal{G})_{\overline{x}} = \mathcal{G}_{\overline{z}}$
and
$$
(i_*g_*g^{-1}\mathcal{G})_{\overline{x}} =
(g_*g^{-1}\mathcal{G})_{\overline{z}} =
\Gamma(E_{\overline{z}}, g^{-1}\mathcal{G}|_{E_{\overline{z}}})
$$
(by the proper base change for pushforward used above)
and similarly
$$
(f_*\mathcal{F}')_{\overline{x}} =
\Gamma(X'_{\overline{x}}, \mathcal{F}'|_{X'_{\overline{x}}})
$$
Since we have the identification
$E_{\overline{z}} = X'_{\overline{x}}$ and since $\alpha$
defines an isomorphism between the sheaves
$\mathcal{F}'|_{X'_{\overline{x}}}$ and
$g^{-1}\mathcal{G}|_{E_{\overline{z}}}$
we conclude that we get
$$
\mathcal{F}_{\overline{x}} = \mathcal{G}_{\overline{z}}
$$
in this case.

\medskip\noindent
To finish the proof, we observe that there are canonical maps
$i^{-1}\mathcal{F} \to \mathcal{G}$ and $f^{-1}\mathcal{F} \to \mathcal{F}'$
compatible with $\alpha$ which on stalks produce the isomorphisms
we saw above. We omit the careful construction of these maps.
\end{proof}
```

### 이전 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-modification} $f : X' \to X$를 스킴의 고유 사상으로 둡니다. $i : Z \to X$를 닫힌 몰입으로 설정한다. 집합 $E = Z \times_X X'$. 그림 $$
\xymatrix{
E \ar[d]_g \ar[r]_j & X' \ar[d]^f \\
Z \ar[r]^i & X
}
$$ $f$가 $X \setminus Z$에 대한 동형사상인 경우 함자 $$
\Sh(X_\etale)
\longrightarrow
\Sh(X'_\etale) \times_{\Sh(E_\etale)} \Sh(Z_\etale)
$$는 범주의 동치이다. \end{lemma}

\begin{proof}
우리는 $2$-올곱 범주를 다음과 같이 작업할 것이다.
범주론, 예 \ref{categories-example-2-fibre-product-categories}.
함자는 $\mathcal{F}$을 트리플로 보냅니다.
$(f^{-1}\mathcal{F}, i^{-1}\mathcal{F}, c)$ 여기서
$c : j^{-1}f^{-1}\mathcal{F} \to g^{-1}i^{-1}\mathcal{F}$
표준 동형사상이다. 준역전 함자를 구성하겠습니다. 허락하다
$(\mathcal{F}', \mathcal{G}, \alpha)$ 객체가 됨
화살표 오른쪽 부분.
우리는 동형사상을 얻습니다.
$$
i^{-1}f_*\mathcal{F}' = g_*j^{-1}\mathcal{F}'
\xrightarrow{g_*\alpha}
g_*g^{-1}\mathcal{G}
$$
첫 번째 동등성은 보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star}이다.
이를 사용하여 지도를 얻습니다.
$i_*\mathcal{G} \to i_*g_*g^{-1}\mathcal{G}$
및 $f'_*\mathcal{F}' \to i_*g_*g^{-1}\mathcal{G}$. 우리는 집합
$$
\mathcal{F} = f_*\mathcal{F}' \times_{i_*g_*g^{-1}\mathcal{G}} i_*\mathcal{G}
$$
그리고 우리는 주장 $\mathcal{F}$가 왼쪽의 객체라는 것을
오른쪽의 이미지가 동형인 화살표의
우리가 시작한 트리플. $\mathcal{F}$의 줄기를 계산해 보자.
에기하점 $\overline{x}$~의$X$.

\medskip\noindent
$\overline{x}$이 아닌 경우
$Z$에서 한편으로는 $\overline{x}$는 고유한
기하점 $\overline{x}'$ $X'$ 및
$\mathcal{F}'_{\overline{x}'} = (f_*\mathcal{F}')_{\overline{x}}$
반면에 우리는 $(i_*\mathcal{G})_{\overline{x}}$
및 $(i_*g_*g^{-1}\mathcal{G})_{\overline{x}}$은 싱글톤이다.
따라서 $\mathcal{F}_{\overline{x}}$는 다음과 같습니다.
$\mathcal{F}'_{\overline{x}'}$.

\medskip\noindent $\overline{x}$가 $Z$에 있는 경우, 즉 $\overline{x}$가 기하점 $\overline{z}$의 $Z$ 이미지인 경우 다음을 얻습니다. $(i_*\mathcal{G})_{\overline{x}} = \mathcal{G}_{\overline{z}}$ 및 $$
(i_*g_*g^{-1}\mathcal{G})_{\overline{x}} =
(g_*g^{-1}\mathcal{G})_{\overline{z}} =
\Gamma(E_{\overline{z}}, g^{-1}\mathcal{G}|_{E_{\overline{z}}})
$$ (위에서 사용된 pushforward에 대한 고유 기저변환에 의해) 및 유사하게 $$
(f_*\mathcal{F}')_{\overline{x}} =
\Gamma(X'_{\overline{x}}, \mathcal{F}'|_{X'_{\overline{x}}})
$$ ID $E_{\overline{z}} = X'_{\overline{x}}$가 있고 $\alpha$가 동형사상을 정의하므로 층 $\mathcal{F}'|_{X'_{\overline{x}}}$ 및 $g^{-1}\mathcal{G}|_{E_{\overline{z}}}$ 이 경우에는 $$
\mathcal{F}_{\overline{x}} = \mathcal{G}_{\overline{z}}
$$를 얻는다고 결론을 내립니다.

\medskip\noindent
증명을 끝내기 위해 표준 맵이 있음을 관찰한다.
$i^{-1}\mathcal{F} \to \mathcal{G}$ 및 $f^{-1}\mathcal{F} \to \mathcal{F}'$
줄기에서 동형사상을 생성하는 $\alpha$과 호환된다.
우리는 위에서 보았습니다. 우리는 이 지도의 신중한 구성을 생략했다.
\end{proof}
```

### 수정 번역

```tex
\label{etale-cohomology-lemma-glue-etale-sheaf-modification}
$f : X' \to X$를 스킴의 고유 사상이라 하고, $i : Z \to X$를 닫힌 몰입이라 하자.
$E = Z \times_X X'$로 놓자. 이를 그림으로 나타내면 다음과 같다.
$$
\xymatrix{
E \ar[d]_g \ar[r]_j & X' \ar[d]^f \\
Z \ar[r]^i & X
}
$$
$f$가 $X \setminus Z$ 위에서 동형사상이면, 함자
$$
\Sh(X_\etale)
\longrightarrow
\Sh(X'_\etale) \times_{\Sh(E_\etale)} \Sh(Z_\etale)
$$
는 범주 동치이다.
\end{lemma}

\begin{proof}
범주론 장의 예 \ref{categories-example-2-fibre-product-categories}에서 구성한
$2$-올곱 범주를 사용한다.
이 함자는 $\mathcal{F}$를 세쌍 $(f^{-1}\mathcal{F}, i^{-1}\mathcal{F}, c)$로 보낸다.
여기서 $c : j^{-1}f^{-1}\mathcal{F} \to g^{-1}i^{-1}\mathcal{F}$는 표준 동형사상이다.
준역함자를 구성하자. $(\mathcal{F}', \mathcal{G}, \alpha)$를
화살표 오른쪽 범주의 대상이라 하자. 다음 동형사상을 얻는다.
$$
i^{-1}f_*\mathcal{F}' = g_*j^{-1}\mathcal{F}'
\xrightarrow{g_*\alpha}
g_*g^{-1}\mathcal{G}
$$
첫 번째 등식은 보조정리 \ref{etale-cohomology-lemma-proper-base-change-f-star}에 따른다.
이를 이용하면 사상 $i_*\mathcal{G} \to i_*g_*g^{-1}\mathcal{G}$와
$f'_*\mathcal{F}' \to i_*g_*g^{-1}\mathcal{G}$를 얻는다. 이제
$$
\mathcal{F} = f_*\mathcal{F}' \times_{i_*g_*g^{-1}\mathcal{G}} i_*\mathcal{G}
$$
로 놓자. $\mathcal{F}$는 화살표 왼쪽 범주의 대상이며, 오른쪽 범주에서 그 상은
처음에 주어진 세쌍과 동형임을 주장한다.
$X$의 기하점 $\overline{x}$에서 $\mathcal{F}$의 줄기를 계산하자.

\medskip\noindent
$\overline{x}$가 $Z$에 속하지 않으면, 한편으로 $\overline{x}$는
$X'$의 유일한 기하점 $\overline{x}'$에서 오며
$\mathcal{F}'_{\overline{x}'} = (f_*\mathcal{F}')_{\overline{x}}$이다.
다른 한편으로 $(i_*\mathcal{G})_{\overline{x}}$와
$(i_*g_*g^{-1}\mathcal{G})_{\overline{x}}$는 한 원소 집합이다.
따라서 $\mathcal{F}_{\overline{x}}$는 $\mathcal{F}'_{\overline{x}'}$와 같다.

\medskip\noindent
$\overline{x}$가 $Z$에 속하면, 즉 $\overline{x}$가
$Z$의 기하점 $\overline{z}$의 상이면,
$(i_*\mathcal{G})_{\overline{x}} = \mathcal{G}_{\overline{z}}$이고
$$
(i_*g_*g^{-1}\mathcal{G})_{\overline{x}} =
(g_*g^{-1}\mathcal{G})_{\overline{z}} =
\Gamma(E_{\overline{z}}, g^{-1}\mathcal{G}|_{E_{\overline{z}}})
$$
이다. 이는 위에서 사용한 밀어내기에 대한 고유 밑변환에 따른다.
마찬가지로
$$
(f_*\mathcal{F}')_{\overline{x}} =
\Gamma(X'_{\overline{x}}, \mathcal{F}'|_{X'_{\overline{x}}})
$$
이다. $E_{\overline{z}} = X'_{\overline{x}}$라는 동일시가 있고,
$\alpha$가 두 층 $\mathcal{F}'|_{X'_{\overline{x}}}$와
$g^{-1}\mathcal{G}|_{E_{\overline{z}}}$ 사이의 동형사상을 정의하므로,
이 경우에는
$$
\mathcal{F}_{\overline{x}} = \mathcal{G}_{\overline{z}}
$$
임을 알 수 있다.

\medskip\noindent
마지막으로, $\alpha$와 양립하는 표준 사상
$i^{-1}\mathcal{F} \to \mathcal{G}$와 $f^{-1}\mathcal{F} \to \mathcal{F}'$가 존재하며,
이들이 줄기에서 위에서 본 동형사상들을 유도한다는 점을 관찰하면 증명이 끝난다.
이 사상들의 구체적인 구성은 생략한다.
\end{proof}
```

### 원문의 표기와 구별할 사항

- 원문에 정의되지 않은 f'_*가 나온다. f_*로 조용히 고치지 않았다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-097

원문 표현: `2-fibre product / quasi-inverse`

선택한 번역: `2-올곱 / 준역함자`

세쌍과 동형사상으로 정의된 범주 및 그 동치의 준역이다. 공식 정의를 원문에서 읽어 의미를 확인했다. 사전의 함자성은 용어 계열만 보조한다.

#### KO-ETALE-CHOICE-098

원문 표현: `set E / identification`

선택한 번역: `E로 놓자 / 동일시`

동사 set을 집합으로, identification을 ID로 옮긴 문장 손상을 수정한다. 밑변환에 따른 두 올의 동일시를 뜻한다.

#### KO-ETALE-CHOICE-099

원문 표현: `singletons`

선택한 번역: `한 원소 집합`

두 줄기가 각각 한 원소 집합이라는 문장을 보존한다. 0이나 공집합으로 잘못 바꾸지 않는다.

#### KO-ETALE-CHOICE-100

원문 표현: `f'_*`

선택한 번역: `f'_* 유지`

원문의 미정의 프라임 표기는 별도 제안 대상으로 남기고 baseline에는 원문 그대로 둔다.


