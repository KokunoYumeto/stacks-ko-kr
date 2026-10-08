[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-043

`section-sheaves`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L577)

모든 피복에 대한 단사성·동등자 조건을 복원하고, 빈 곱·끝 대상·한 원소라는 누락된 내용을 되살린다. 충만 부분범주라는 뜻도 분명하게 한다.

### 공식 원문

```tex
\section{Sheaves}
\label{section-sheaves}

\begin{definition}
\label{definition-sheaf}
A presheaf $\mathcal{F}$ of sets (resp. abelian presheaf) on a site
$\mathcal{C}$ is said to be a {\it separated presheaf} if for all coverings
$\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$
the map
$$
\mathcal{F}(U) \longrightarrow \prod\nolimits_{i\in I} \mathcal{F}(U_i)
$$
is injective. Here the map is $s \mapsto (s|_{U_i})_{i\in I}$.
The presheaf $\mathcal{F}$ is a {\it sheaf} if for all coverings
$\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$, the
diagram
\begin{equation}
\label{equation-sheaf-axiom}
\xymatrix{
\mathcal{F}(U) \ar[r] &
\prod_{i\in I} \mathcal{F}(U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(U_i \times_U U_j),
}
\end{equation}
where the first map is $s \mapsto (s|_{U_i})_{i\in I}$ and the two
maps on the right are
$(s_i)_{i\in I} \mapsto (s_i |_{U_i \times_U U_j})$ and
$(s_i)_{i\in I} \mapsto (s_j |_{U_i \times_U U_j})$,
is an equalizer diagram in the category of sets (resp.\ abelian groups).
\end{definition}

\begin{remark}
\label{remark-empty-covering}
For the empty covering (where $I = \emptyset$), this implies that
$\mathcal{F}(\emptyset)$ is an empty product, which is a final object in the
corresponding category (a singleton, for both $\textit{Sets}$ and
$\textit{Ab}$).
\end{remark}

\begin{example}
\label{example-sheaf-site-space}
Working this out for the site $X_{Zar}$ associated to a topological
space, see Example \ref{example-site-topological-space}, gives the usual
notion of sheaves.
\end{example}

\begin{definition}
\label{definition-category-sheaves}
We denote $\Sh(\mathcal{C})$ (resp.\ $\textit{Ab}(\mathcal{C})$)
the full subcategory of $\textit{PSh}(\mathcal{C})$
(resp.\ $\textit{PAb}(\mathcal{C})$) whose objects are sheaves. This is the
{\it category of sheaves of sets} (resp.\ {\it abelian sheaves}) on
$\mathcal{C}$.
\end{definition}





```

### 이전 번역

```tex
\section{층}
\label{etale-cohomology-section-sheaves}

\begin{definition} \label{etale-cohomology-definition-sheaf} 전층 $\mathcal{F}$ 의 집합 (관련 abelian 전층)는 사이트 $\mathcal{C}$에 있다고 한다. {\it 분리된 전층} 모든 피복 $\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$에 대해 지도 $$
\mathcal{F}(U) \longrightarrow \prod\nolimits_{i\in I} \mathcal{F}(U_i)
$$는 단사형이다. 여기서 지도는 $s \mapsto (s|_{U_i})_{i\in I}$이다. 전층 $\mathcal{F}$는 {\it 층}이다. 모든 피복 $\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$에 대해 다이어그램은 \begin{equation}
\label{etale-cohomology-equation-sheaf-axiom}
\xymatrix{
\mathcal{F}(U) \ar[r] &
\prod_{i\in I} \mathcal{F}(U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(U_i \times_U U_j),
}
\end{equation} 여기서 첫 번째 맵은 $s \mapsto (s|_{U_i})_{i\in I}$이고 두 맵은 오른쪽에는 $(s_i)_{i\in I} \mapsto (s_i |_{U_i \times_U U_j})$ 및 $(s_i)_{i\in I} \mapsto (s_j |_{U_i \times_U U_j})$가 있으며, 집합의 범주에 있는 등화자 도식입니다(관련:\ 아벨 군). \end{definition}

\begin{remark} \label{etale-cohomology-remark-empty-covering} 빈 피복(여기서 $I = \emptyset$)의 경우 이는 $\mathcal{F}(\emptyset)$가 해당 범주($\textit{Sets}$ 및 $\textit{Ab}$). \end{remark}

\begin{example} \label{etale-cohomology-example-sheaf-site-space} 위상 공간과 연관된 사이트 $X_{Zar}$에 대해 이 작업을 수행하려면 예 \ref{etale-cohomology-example-site-topological-space}를 참조하라. 층의 일반적인 개념을 제공한다. \end{example}

\begin{definition}
\label{etale-cohomology-definition-category-sheaves}
$\Sh(\mathcal{C})$ (각각.\ $\textit{Ab}(\mathcal{C})$)를 나타냅니다.
$\textit{PSh}(\mathcal{C})$의 전체 하위 카테고리
(각각.\ $\textit{PAb}(\mathcal{C})$) 객체는 층이다. 이것은
{\it 범주 의 층 의 집합} (관련\ {\it 아벨 층}) 켜짐
$\mathcal{C}$.
\end{definition}





```

### 수정 번역

```tex
\section{층}
\label{etale-cohomology-section-sheaves}

\begin{definition}
\label{etale-cohomology-definition-sheaf}
사이트 $\mathcal{C}$ 위의 집합의 전층, 각각 아벨 전층 $\mathcal{F}$에 대해,
모든 피복 $\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$에서 사상
$$
\mathcal{F}(U) \longrightarrow \prod\nolimits_{i\in I} \mathcal{F}(U_i)
$$
이 단사이면 이를 {\it 분리 전층}이라 한다.
여기서 이 사상은 $s \mapsto (s|_{U_i})_{i\in I}$이다.
모든 피복 $\{\varphi_i : U_i \to U\}_{i\in I} \in \text{Cov} (\mathcal{C})$에 대해 그림
\begin{equation}
\label{etale-cohomology-equation-sheaf-axiom}
\xymatrix{
\mathcal{F}(U) \ar[r] &
\prod_{i\in I} \mathcal{F}(U_i) \ar@<1ex>[r] \ar@<-1ex>[r] &
\prod_{i, j \in I} \mathcal{F}(U_i \times_U U_j),
}
\end{equation}
이 집합의 범주, 각각 아벨 군의 범주에서 동등자 그림이면 전층 $\mathcal{F}$를 {\it 층}이라 한다.
여기서 첫 사상은 $s \mapsto (s|_{U_i})_{i\in I}$이고,
오른쪽 두 사상은 $(s_i)_{i\in I} \mapsto (s_i |_{U_i \times_U U_j})$와
$(s_i)_{i\in I} \mapsto (s_j |_{U_i \times_U U_j})$이다.
\end{definition}

\begin{remark}
\label{etale-cohomology-remark-empty-covering}
빈 피복, 즉 $I = \emptyset$인 경우에는 이 조건으로부터
$\mathcal{F}(\emptyset)$가 빈 곱이라는 사실이 따른다.
빈 곱은 해당 범주의 끝 대상이며,
$\textit{Sets}$와 $\textit{Ab}$ 양쪽 모두에서 원소가 하나인 집합이다.
\end{remark}

\begin{example}
\label{etale-cohomology-example-sheaf-site-space}
위상공간에 대응하는 사이트 $X_{Zar}$에서 이 정의를 풀어 쓰면
통상적인 층의 개념을 얻는다. 예 \ref{etale-cohomology-example-site-topological-space}를 보라.
\end{example}

\begin{definition}
\label{etale-cohomology-definition-category-sheaves}
대상이 층인 $\textit{PSh}(\mathcal{C})$의 충만 부분범주를 $\Sh(\mathcal{C})$로,
각각 $\textit{PAb}(\mathcal{C})$의 그러한 충만 부분범주를 $\textit{Ab}(\mathcal{C})$로 나타낸다.
이를 $\mathcal{C}$ 위의 {\it 집합의 층들의 범주}, 각각 {\it 아벨 층들의 범주}라 한다.
\end{definition}


```

### 원문의 표기와 구별할 사항

- 일반 사이트에서 빈 피복을 바로 F(emptyset)와 연결하는 공식 비고의 표기는 원문 그대로이다. 사이트 가정이나 새로운 대상의 존재를 번역에서 추가하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-165

원문 표현: `separated presheaf / sheaf`

선택한 번역: `분리 전층 / 층`

첫 번째는 모든 피복에 대한 단사성, 두 번째는 동등자 조건이다. 둘을 동의어처럼 합치지 않고, 전층의 공역도 집합과 아벨 군으로 구별한다.

#### KO-ETALE-CHOICE-166

원문 표현: `two restriction maps`

선택한 번역: `서로 다른 두 제한 사상`

i에서 제한하는 사상과 j에서 제한하는 사상을 그대로 유지한다. 가환그림이라는 것만으로 층 조건을 약화하지 않는다.

#### KO-ETALE-CHOICE-167

원문 표현: `empty product / final object / singleton`

선택한 번역: `빈 곱 / 끝 대상 / 원소가 하나인 집합`

공개 번역에서 절 전체의 결론이 빠졌다. 빈 집합이라는 뜻이 아니라 빈 곱의 끝 대상이라는 정확한 내용을 되살린다.

#### KO-ETALE-CHOICE-168

원문 표현: `full subcategory`

선택한 번역: `충만 부분범주`

대상의 일부만 고르는 부분범주이며 그 사이의 모든 사상을 포함한다. 전체 하위 카테고리라는 모호한 표현 대신 정의의 내용을 반영한다.


