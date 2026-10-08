[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-047

`section-fpqc`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L874)

평탄성과 공동 전사성·준콤팩트 조건, 집합론적 제약, 층 조건의 두 판정, 미분 반례와 덧셈군 예를 전부 복원한다. 사라진 조건 (a)도 되살린다.

### 공식 원문

```tex
\section{The fpqc topology}
\label{section-fpqc}
%9.15.09

\noindent
Before doing \'etale cohomology we study a bit the fpqc topology, since
it works well for quasi-coherent sheaves.

\begin{definition}
\label{definition-fpqc-covering}
Let $T$ be a scheme. An {\it fpqc covering} of $T$ is a family
$\{ \varphi_i : T_i \to T\}_{i \in I}$ such that
\begin{enumerate}
\item each $\varphi_i$ is a flat morphism and
$\bigcup_{i\in I} \varphi_i(T_i) = T$, and
\item for each affine open $U \subset T$ there exists a finite
set $K$, a map $\mathbf{i} : K \to I$ and affine opens
$U_{\mathbf{i}(k)} \subset T_{\mathbf{i}(k)}$ such that
$U = \bigcup_{k \in K} \varphi_{\mathbf{i}(k)}(U_{\mathbf{i}(k)})$.
\end{enumerate}
\end{definition}

\begin{remark}
\label{remark-fpqc}
The first condition corresponds to fp, which stands for
{\it fid\`element plat}, faithfully flat in french, and
the second to qc, {\it quasi-compact}. The second part of
the first condition is unnecessary when the second condition holds.
\end{remark}

\begin{example}
\label{example-fpqc-coverings}
Examples of fpqc coverings.
\begin{enumerate}
\item Any Zariski open covering of $T$ is an fpqc covering.
\item A family $\{\Spec(B) \to \Spec(A)\}$ is an fpqc
covering if and only if $A \to B$ is a faithfully flat ring map.
\item If $f: X \to Y$ is flat, surjective and quasi-compact, then $\{ f: X\to
Y\}$ is an fpqc covering.
\item The morphism
$\varphi :
\coprod_{x \in \mathbf{A}^1_k} \Spec(\mathcal{O}_{\mathbf{A}^1_k, x})
\to \mathbf{A}^1_k$,
where $k$ is a field, is flat and surjective. It is not quasi-compact, and
in fact the family $\{\varphi\}$ is not an fpqc covering.
\item Write
$\mathbf{A}^2_k = \Spec(k[x, y])$. Denote $i_x : D(x) \to \mathbf{A}^2_k$
and $i_y : D(y) \to \mathbf{A}^2_k$ the standard opens.
Then the families
$\{i_x, i_y, \Spec(k[[x, y]]) \to \mathbf{A}^2_k\}$
and
$\{i_x, i_y, \Spec(\mathcal{O}_{\mathbf{A}^2_k, 0}) \to \mathbf{A}^2_k\}$
are fpqc coverings.
\end{enumerate}
\end{example}

\begin{lemma}
\label{lemma-site-fpqc}
The collection of fpqc coverings on the category of schemes
satisfies the axioms of site.
\end{lemma}

\begin{proof}
See Topologies, Lemma \ref{topologies-lemma-fpqc}.
\end{proof}

\noindent
It seems that this lemma allows us to define the fpqc site of the category
of schemes. However, there is a set theoretical problem that comes up when
considering the fpqc topology, see
Topologies, Section \ref{topologies-section-fpqc}.
It comes from our requirement that sites are ``small'', but that no small
category of schemes can contain a cofinal system of fpqc coverings of a
given nonempty scheme. Although this does not strictly speaking prevent
us from defining  ``partial'' fpqc
sites, it does not seem prudent to do so. The work-around is to allow
the notion of a sheaf for the fpqc topology (see below) but to prohibit
considering the category of all fpqc sheaves.

\begin{definition}
\label{definition-sheaf-property-fpqc}
Let $S$ be a scheme. The category of schemes over $S$ is denoted
$\Sch/S$. Consider a functor
$\mathcal{F} : (\Sch/S)^{opp} \to \textit{Sets}$, in other words
a presheaf of sets. We say $\mathcal{F}$
{\it satisfies the sheaf property for the fpqc topology}
if for every fpqc covering $\{U_i \to U\}_{i \in I}$ of schemes over $S$
the diagram (\ref{equation-sheaf-axiom}) is an equalizer diagram.
\end{definition}

\noindent
We similarly say that $\mathcal{F}$
{\it satisfies the sheaf property for the Zariski topology} if for
every open covering $U = \bigcup_{i \in I} U_i$ the diagram
(\ref{equation-sheaf-axiom}) is an equalizer diagram. See
Schemes, Definition \ref{schemes-definition-representable-by-open-immersions}.
Clearly, this is equivalent to saying that for every scheme $T$ over $S$ the
restriction of $\mathcal{F}$ to the opens of $T$ is a (usual) sheaf.

\begin{lemma}
\label{lemma-fpqc-sheaves}
Let $\mathcal{F}$ be a presheaf on $\Sch/S$. Then
$\mathcal{F}$ satisfies the sheaf property for the fpqc topology
if and only if
\begin{enumerate}
\item $\mathcal{F}$ satisfies the sheaf property with respect to the
Zariski topology, and
\item for every faithfully flat morphism $\Spec(B) \to \Spec(A)$
of affine schemes over $S$, the sheaf axiom holds for the covering
$\{\Spec(B) \to \Spec(A)\}$. Namely, this means that
$$
\xymatrix{
\mathcal{F}(\Spec(A)) \ar[r] &
\mathcal{F}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(\Spec(B \otimes_A B))
}
$$
is an equalizer diagram.
\end{enumerate}
\end{lemma}

\begin{proof}
See Topologies, Lemma \ref{topologies-lemma-sheaf-property-fpqc}.
\end{proof}

\noindent
An alternative way to think of a presheaf $\mathcal{F}$ on
$\Sch/S$ which satisfies the sheaf condition for the
fpqc topology is as the following data:
\begin{enumerate}
\item for each $T/S$, a usual (i.e., Zariski) sheaf $\mathcal{F}_T$ on
$T_{Zar}$,
\item for every map $f : T' \to T$ over $S$, a restriction mapping
$f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$
\end{enumerate}
such that
\begin{enumerate}
\item[(a)] the restriction mappings are functorial,
\item[(b)] if $f : T' \to T$ is an open immersion then the restriction
mapping $f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$ is an isomorphism, and
\item[(c)] for every faithfully flat morphism
$\Spec(B) \to \Spec(A)$ over $S$, the diagram
$$
\xymatrix{
\mathcal{F}_{\Spec(A)}(\Spec(A)) \ar[r] &
\mathcal{F}_{\Spec(B)}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}_{\Spec(B \otimes_A B)}(\Spec(B \otimes_A B))
}
$$
is an equalizer.
\end{enumerate}
Data (1) and (2) and conditions (a), (b) give the data of a presheaf
on $\Sch/S$ satisfying the sheaf condition for the Zariski topology.
By Lemma \ref{lemma-fpqc-sheaves} condition (c) then suffices to get the
sheaf condition for the fpqc topology.

\begin{example}
\label{example-quasi-coherent}
Consider the presheaf
$$
\begin{matrix}
\mathcal{F} : & (\Sch/S)^{opp} & \longrightarrow & \textit{Ab} \\
& T/S & \longmapsto & \Gamma(T, \Omega_{T/S}).
\end{matrix}
$$
The compatibility of differentials with localization implies that
$\mathcal{F}$ is a sheaf on the Zariski site.
However, it does not satisfy the sheaf condition for the fpqc topology.
Namely, consider the case
$S = \Spec(\mathbf{F}_p)$ and the morphism
$$
\varphi :
V = \Spec(\mathbf{F}_p[v])
\to
U = \Spec(\mathbf{F}_p[u])
$$
given by mapping $u$ to $v^p$. The family $\{\varphi\}$ is an fpqc covering,
yet the restriction mapping
$\mathcal{F}(U) \to \mathcal{F}(V)$
sends the generator $\text{d}u$ to $\text{d}(v^p) = 0$, so
it is the zero map, and the diagram
$$
\xymatrix{
\mathcal{F}(U) \ar[r]^{0} &
\mathcal{F}(V) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(V \times_U V)
}
$$
is not an equalizer. We will see later that $\mathcal{F}$ does in fact
give rise to a sheaf on the \'etale and smooth sites.
\end{example}

\begin{lemma}
\label{lemma-representable-sheaf-fpqc}
Any representable presheaf on $\Sch/S$ satisfies the
sheaf condition for the fpqc topology.
\end{lemma}

\begin{proof}
See
Descent, Lemma \ref{descent-lemma-fpqc-universal-effective-epimorphisms}.
\end{proof}

\noindent
We will return to this later, since the proof of this fact uses
descent for quasi-coherent sheaves, which we will discuss in the next
section. A fancy way of expressing the lemma is to say that
{\it the fpqc topology is weaker than the canonical topology}, or
that the fpqc topology is {\it subcanonical}. In the setting of sites
this is discussed in
Sites, Section \ref{sites-section-representable-sheaves}.

\begin{remark}
\label{remark-fpqc-finest}
The fpqc is finer than the Zariski, \'etale, smooth, syntomic, and fppf
topologies. Hence any presheaf
satisfying the sheaf condition for the fpqc topology will be a
sheaf on the Zariski, \'etale, smooth, syntomic, and fppf
sites. In particular
representable presheaves will be sheaves on the \'etale site of a scheme
for example.
\end{remark}

\begin{example}
\label{example-additive-group-sheaf}
Let $S$ be a scheme.
Consider the additive group scheme $\mathbf{G}_{a, S} = \mathbf{A}^1_S$
over $S$, see
Groupoids, Example \ref{groupoids-example-additive-group}.
The associated representable presheaf is given by
$$
h_{\mathbf{G}_{a, S}}(T) =
\Mor_S(T, \mathbf{G}_{a, S}) =
\Gamma(T, \mathcal{O}_T).
$$
By the above we now know that this is a presheaf of sets which satisfies the
sheaf condition for the fpqc topology. On the other hand, it is clearly
a presheaf of rings as well. Hence we can think of this as a functor
$$
\begin{matrix}
\mathcal{O} : &
(\Sch/S)^{opp} &
\longrightarrow &
\textit{Rings} \\
&
T/S &
\longmapsto &
\Gamma(T, \mathcal{O}_T)
\end{matrix}
$$
which satisfies the sheaf condition for the fpqc topology.
Correspondingly there is a notion of $\mathcal{O}$-module, and so on and
so forth.
\end{example}





```

### 이전 번역

```tex
\section{fpqc 위상} \label{etale-cohomology-section-fpqc} %9.15.09

\noindent 에탈 코호몰로지를 수행하기 전에 fpqc 위상에 대해 조금 공부한다. 이는 준연접층에 잘 작동하기 때문이다.

\begin{definition}
\label{etale-cohomology-definition-fpqc-covering}
$T$를 스킴으로 설정한다. {\it fpqc 피복}는 $T$의 제품군이다.
$\{ \varphi_i : T_i \to T\}_{i \in I}$ 이렇게
\begin{enumerate}
\item 각 $\varphi_i$는 평탄 사상이고
$\bigcup_{i\in I} \varphi_i(T_i) = T$ 그리고
\item 각 아핀 개방 $U \subset T$에 대해 유한이 존재한다.
집합 $K$, 지도 $\mathbf{i} : K \to I$ 및 아핀이 열립니다.
$U_{\mathbf{i}(k)} \subset T_{\mathbf{i}(k)}$ 이렇게
$U = \bigcup_{k \in K} \varphi_{\mathbf{i}(k)}(U_{\mathbf{i}(k)})$.
\end{enumerate}
\end{definition}

\begin{remark} \label{etale-cohomology-remark-fpqc} 첫 번째 조건은 fp에 해당하며, 이는 프랑스어로 {\it fid\`element plat}, 충실히 평탄을 의미하며, qc에 이어 두 번째, {\it 준소형}. 첫 번째 조건의 두 번째 부분은 두 번째 조건이 유지되는 경우 불필요한다. \end{remark}

\begin{example} \label{etale-cohomology-example-fpqc-coverings} fpqc 피복의 예이다. \begin{enumerate} \item $T$의 모든 Zariski 오픈 피복은 fpqc 피복이다. \item 패밀리 $\{\Spec(B) \to \Spec(A)\}$는 fpqc 피복 필요충분조건은 $A \to B$는 충실히 평탄 환 맵이다. \item $f: X \to Y$가 평면적이고 전사적이며 준압축이면 $\{ f: X\to
Y\}$는 fpqc 피복이다. \item 사상 $\varphi :
\coprod_{x \in \mathbf{A}^1_k} \Spec(\mathcal{O}_{\mathbf{A}^1_k, x})
\to \mathbf{A}^1_k$는 $k$가 체인 경우 단순하고 전사적이다. 준컴팩트하지 않으며 실제로 $\{\varphi\}$ 계열은 fpqc 피복이 아닙니다. \item $\mathbf{A}^2_k = \Spec(k[x, y])$를 씁니다. $i_x : D(x) \to \mathbf{A}^2_k$ 및 $i_y : D(y) \to \mathbf{A}^2_k$ 표준이 열림을 나타냅니다. 그런 다음 $\{i_x, i_y, \Spec(k[[x, y]]) \to \mathbf{A}^2_k\}$ 및 $\{i_x, i_y, \Spec(\mathcal{O}_{\mathbf{A}^2_k, 0}) \to \mathbf{A}^2_k\}$ 계열은 fpqc 피복이다. \end{enumerate} \end{example}

\begin{lemma} \label{etale-cohomology-lemma-site-fpqc} 스킴의 범주에 있는 fpqc 피복의 컬렉션은 사이트의 공리를 충족한다. \end{lemma}

\begin{proof} 위상, 보조정리 \ref{topologies-lemma-fpqc}를 참조하라. \end{proof}

\noindent 이 보조정리를 사용하면 스킴의 범주의 fpqc 사이트를 정의할 수 있는 것 같습니다. 그러나 fpqc 위상을 고려할 때 집합 이론적 문제가 발생한다. 위상, 절 \ref{topologies-section-fpqc}를 참조하라. 이는 사이트가 ``작은''이라는 요구 사항에서 비롯되지만, 스킴의 작은 범주는 비어 있지 않은 주어진 스킴의 fpqc 피복의 동종 시스템을 포함할 수 없다. 엄밀히 말하면 이것이 ``부분'' fpqc 사이트 정의를 막는 것은 아니지만, 그렇게 하는 것이 현명해 보이지는 않습니다. 해결 방법은 fpqc 위상(아래 참조)에 대해 층 개념을 허용하지만 모든 fpqc 층의 범주 고려를 금지하는 것이다.

\begin{definition} \label{etale-cohomology-definition-sheaf-property-fpqc} $S$를 스킴이라 하자. $S$ 위의 스킴들의 범주를 $\Sch/S$로 나타낸다. 함자 $\mathcal{F} : (\Sch/S)^{opp} \to \textit{Sets}$, 즉 집합의 전층을 생각하자. $\mathcal{F}$가 모든 fpqc 피복 $\{U_i \to U\}_{i \in I}$ 중 $S$ 위의 스킴들로 이루어진 것에 대하여 도식 (\ref{etale-cohomology-equation-sheaf-axiom})이 등화자 도식이 되면, {\it fpqc 위상에 대한 층 조건을 만족한다}고 한다. \end{definition}

\noindent
마찬가지로 $\mathcal{F}$
{\it 자리스키 위상에 대한 층 조건을 만족한다}고 한다.
피복 $U = \bigcup_{i \in I} U_i$ 다이어그램을 열 때마다
(\ref{etale-cohomology-equation-sheaf-axiom})는 등화자 도식이다. 보다
스킴, 정의 \ref{schemes-definition-representable-by-open-immersions}.
분명히 이것은 모든 사람에 대해 다음과 같이 말하는 것과 같습니다.스킴 $T$~ 위에$S$그만큼
$\mathcal{F}$의 $T$ 개방에 대한 제한은 (일반적인) 층이다.

\begin{lemma}
\label{etale-cohomology-lemma-fpqc-sheaves}
$\mathcal{F}$를 $\Sch/S$에서 전층으로 설정한다. 그 다음에
$\mathcal{F}$는 fpqc 위상에 대해 층 성질을 충족한다.
필요충분조건은
\begin{enumerate}
\item $\mathcal{F}$는 층 성질을 만족한다.
자리스키 위상, 그리고
\item 모든 충실히 평탄 사상 $\Spec(B) \to \Spec(A)$
$S$에 대한 아핀 스킴의 층 공리는 피복에 대해 유지된다.
$\{\Spec(B) \to \Spec(A)\}$. 즉, 이는 다음을 의미한다.
$$
\xymatrix{
\mathcal{F}(\Spec(A)) \ar[r] &
\mathcal{F}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(\Spec(B \otimes_A B))
}
$$
등화자 도식이다.
\end{enumerate}
\end{lemma}

\begin{proof} 위상, 보조정리 \ref{topologies-lemma-sheaf-property-fpqc}를 참조하라. \end{proof}

\noindent
전층 $\mathcal{F}$를 생각하는 또 다른 방법
$\Sch/S$는 층 조건을 만족한다.
fpqc 위상 는 다음 데이터와 같습니다.
\begin{enumerate}
\item 각 $T/S$에 대해 평소(예: Zariski) 층 $\mathcal{F}_T$
$T_{Zar}$,
\item 모든 사상 $f : T' \to T$ 중 $S$ 위의 것에 대하여, 제한 사상
$f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$
\end{enumerate}
그렇게
\begin{enumerate}
\item[()] 제한 매핑은 기능적이다.
\item[(b)] $f : T' \to T$가 열린 몰입인 경우 제한 사항은 다음과 같습니다.
매핑 $f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$은 동형사상이고
\item[(c)] 모든 충실히 평탄 사상
$\Spec(B) \to \Spec(A)$ 오버 $S$, 다이어그램
$$
\xymatrix{
\mathcal{F}_{\Spec(A)}(\Spec(A)) \ar[r] &
\mathcal{F}_{\Spec(B)}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}_{\Spec(B \otimes_A B)}(\Spec(B \otimes_A B))
}
$$
이퀄라이저이다.
\end{enumerate}
데이터 (1) 및 (2) 및 조건 (), (b)는 전층의 데이터를 제공한다.
자리스키 위상에 대해 층 조건을 만족하는 $\Sch/S$에서.
보조정리 \ref{etale-cohomology-lemma-fpqc-sheaves} 조건 (c)에 의해 다음을 얻는 데 충분한다.
층 조건 fpqc 위상에 대한 것이다.

\begin{example}
\label{etale-cohomology-example-quasi-coherent}
전층을 고려해보세요.
$$
\begin{matrix}
\mathcal{F} : & (\Sch/S)^{opp} & \longrightarrow & \textit{Ab} \\
& T/S & \longmapsto & \Gamma(T, \Omega_{T/S}).
\end{matrix}
$$
국소화와 차동 장치의 호환성은 다음을 의미한다.
$\mathcal{F}$는 Zariski 사이트의 층이다.
그러나 fpqc 위상에 대해서는 층 조건을 만족하지 않습니다.
즉, 경우를 고려
$S = \Spec(\mathbf{F}_p)$ 및 사상
$$
\varphi :
V = \Spec(\mathbf{F}_p[v])
\to
U = \Spec(\mathbf{F}_p[u])
$$
$u$을 $v^p$에 매핑하여 제공된다. $\{\varphi\}$ 계열은 fpqc 피복이다.
아직 제한 매핑
$\mathcal{F}(U) \to \mathcal{F}(V)$
생성기 $\text{d}u$를 $\text{d}(v^p) = 0$로 보냅니다.
그것은 제로 맵이고 다이어그램입니다
$$
\xymatrix{
\mathcal{F}(U) \ar[r]^{0} &
\mathcal{F}(V) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(V \times_U V)
}
$$
이퀄라이저가 아닙니다. $\mathcal{F}$가 실제로 수행된다는 사실은 나중에 살펴보자.
에탈에 층이 생기고 사이트가 부드러워집니다.
\end{example}

\begin{lemma} \label{etale-cohomology-lemma-representable-sheaf-fpqc} $\Sch/S$에서 표현 가능한 모든 전층은 fpqc 위상에 대한 층 조건을 충족한다. \end{lemma}

\begin{proof} 하강, 보조정리 \ref{descent-lemma-fpqc-universal-effective-epimorphisms} 참조. \end{proof}

\noindent 이 사실의 증명은 준연접층에 대해 하강을 사용하므로 이에 대해 나중에 다시 설명하겠습니다. 이에 대해서는 다음 절에서 논의하겠습니다. 보조정리를 표현하는 멋진 방법은 {\it fpqc 위상이 정식 위상}보다 약하거나 fpqc 위상이 다음과 같다고 말하는 것이다. {\it 하위 표준}. 사이트 설정에서 이는 사이트, 절 \ref{sites-section-representable-sheaves}에서 논의된다.

\begin{remark} \label{etale-cohomology-remark-fpqc-finest} fpqc는 Zariski, 에탈, 매끄러운, 신토믹 및 fppf 위상보다 더 미세한다. 따라서 fpqc 위상에 대해 층 조건을 만족하는 모든 전층은 Zariski, 에탈, 매끄러운, 신토믹 및 fppf 사이트에서 층이 된다. 특히 표현 가능한 전층은 예에 대한 스킴의 에탈 사이트에서 층이 된다. \end{remark}

\begin{example}
\label{etale-cohomology-example-additive-group-sheaf}
$S$를 스킴으로 설정한다.
첨가제 그룹 스킴 $\mathbf{G}_{a, S} = \mathbf{A}^1_S$을 고려하라.
$S$ 이상, 참조
그룹형, 예 \ref{groupoids-example-additive-group}.
연관된 표현 가능 전층은 다음과 같이 제공된다.
$$
h_{\mathbf{G}_{a, S}}(T) =
\Mor_S(T, \mathbf{G}_{a, S}) =
\Gamma(T, \mathcal{O}_T).
$$
위의 내용을 통해 이제 이것이 집합의 전층라는 것을 알 수 있다.
층 조건 fpqc 위상에 대한 것이다. 한편으로는 분명히
환의 전층도 마찬가지이다. 따라서 우리는 이것을 함자로 생각할 수 있다.
$$
\begin{matrix}
\mathcal{O} : &
(\Sch/S)^{opp} &
\longrightarrow &
\textit{Rings} \\
&
T/S &
\longmapsto &
\Gamma(T, \mathcal{O}_T)
\end{matrix}
$$
이는 fpqc 위상에 대해 층 조건을 만족한다.
이에 따라 $\mathcal{O}$-가군 등의 개념이 있다.
등등.
\end{example}





```

### 수정 번역

```tex
\section{fpqc 위상}
\label{etale-cohomology-section-fpqc}

\noindent
에탈 코호몰로지를 다루기 전에 fpqc 위상을 조금 살펴보자.
이 위상은 준연접층을 다루는 데 잘 맞기 때문이다.

\begin{definition}
\label{etale-cohomology-definition-fpqc-covering}
$T$를 스킴이라 하자. $T$의 {\it fpqc 피복}이란 다음 조건들을 만족하는 모임
$\{ \varphi_i : T_i \to T\}_{i \in I}$이다.
\begin{enumerate}
\item 각 $\varphi_i$가 평탄 사상이고 $\bigcup_{i\in I} \varphi_i(T_i) = T$이다.
\item 각 아핀 열린 부분집합 $U \subset T$에 대해 유한 집합 $K$,
사상 $\mathbf{i} : K \to I$, 그리고 아핀 열린 부분집합들
$U_{\mathbf{i}(k)} \subset T_{\mathbf{i}(k)}$가 존재하여
$U = \bigcup_{k \in K} \varphi_{\mathbf{i}(k)}(U_{\mathbf{i}(k)})$가 성립한다.
\end{enumerate}
\end{definition}

\begin{remark}
\label{etale-cohomology-remark-fpqc}
첫 번째 조건은 fp에 해당한다. 이는 프랑스어로 충실하게 평탄하다는 뜻인
{\it fid\`element plat}의 약자이다. 두 번째 조건은 qc, 즉 {\it 준콤팩트}에 해당한다.
두 번째 조건이 성립하면 첫 번째 조건의 두 번째 부분은 불필요하다.
\end{remark}

\begin{example}
\label{etale-cohomology-example-fpqc-coverings}
다음은 fpqc 피복의 예들이다.
\begin{enumerate}
\item $T$의 모든 자리스키 열린 피복은 fpqc 피복이다.
\item 모임 $\{\Spec(B) \to \Spec(A)\}$가 fpqc 피복일 필요충분조건은
$A \to B$가 충실하게 평탄한 환 사상인 것이다.
\item $f: X \to Y$가 평탄하고 전사이며 준콤팩트이면 $\{ f: X\to Y\}$는 fpqc 피복이다.
\item $k$가 체일 때 사상
$\varphi : \coprod_{x \in \mathbf{A}^1_k} \Spec(\mathcal{O}_{\mathbf{A}^1_k, x}) \to \mathbf{A}^1_k$는
평탄하고 전사이다. 그러나 준콤팩트는 아니며, 실제로 모임 $\{\varphi\}$는 fpqc 피복이 아니다.
\item $\mathbf{A}^2_k = \Spec(k[x, y])$로 쓰고,
$i_x : D(x) \to \mathbf{A}^2_k$와 $i_y : D(y) \to \mathbf{A}^2_k$를 표준 열린 부분집합의 포함 사상이라 하자.
그러면 모임 $\{i_x, i_y, \Spec(k[[x, y]]) \to \mathbf{A}^2_k\}$와
$\{i_x, i_y, \Spec(\mathcal{O}_{\mathbf{A}^2_k, 0}) \to \mathbf{A}^2_k\}$는 fpqc 피복이다.
\end{enumerate}
\end{example}

\begin{lemma}
\label{etale-cohomology-lemma-site-fpqc}
스킴의 범주에서 fpqc 피복들의 모임은 사이트의 공리들을 만족한다.
\end{lemma}

\begin{proof}
위상들 장의 보조정리 \ref{topologies-lemma-fpqc}를 보라.
\end{proof}

\noindent
이 보조정리를 통해 스킴의 범주에 fpqc 사이트를 정의할 수 있을 것처럼 보인다.
그러나 fpqc 위상을 고려할 때에는 집합론적 문제가 생긴다.
위상들 장의 절 \ref{topologies-section-fpqc}를 보라.
우리는 사이트가 ``작다''고 요구하지만, 어떤 작은 스킴 범주도
주어진 비어 있지 않은 스킴의 fpqc 피복들의 공종인 계를 포함할 수 없다는 것이 문제이다.
엄밀히 말해 이것이 ``부분적인'' fpqc 사이트의 정의를 막지는 않지만,
그렇게 하는 것은 신중한 선택이 아닌 듯하다.
이를 피하기 위해 fpqc 위상에 대한 층이라는 개념은 아래와 같이 허용하되,
모든 fpqc 층들의 범주를 고려하는 것은 금한다.

\begin{definition}
\label{etale-cohomology-definition-sheaf-property-fpqc}
$S$를 스킴이라 하자. $S$ 위의 스킴들의 범주를 $\Sch/S$로 나타낸다.
함자 $\mathcal{F} : (\Sch/S)^{opp} \to \textit{Sets}$, 즉 집합의 전층을 생각하자.
$S$ 위의 스킴들의 모든 fpqc 피복 $\{U_i \to U\}_{i \in I}$에 대해
그림 (\ref{etale-cohomology-equation-sheaf-axiom})이 동등자 그림이면,
$\mathcal{F}$가 {\it fpqc 위상에 대한 층 조건을 만족한다}고 한다.
\end{definition}

\noindent
마찬가지로 모든 열린 피복 $U = \bigcup_{i \in I} U_i$에 대해
그림 (\ref{etale-cohomology-equation-sheaf-axiom})이 동등자 그림이면,
$\mathcal{F}$가 {\it 자리스키 위상에 대한 층 조건을 만족한다}고 한다.
스킴 장의 정의 \ref{schemes-definition-representable-by-open-immersions}를 보라.
이는 $S$ 위의 모든 스킴 $T$에 대해,
$\mathcal{F}$를 $T$의 열린 부분집합들에 제한하면 통상적인 층이 된다는 말과 분명히 동치이다.

\begin{lemma}
\label{etale-cohomology-lemma-fpqc-sheaves}
$\mathcal{F}$를 $\Sch/S$ 위의 전층이라 하자.
$\mathcal{F}$가 fpqc 위상에 대한 층 조건을 만족할 필요충분조건은 다음과 같다.
\begin{enumerate}
\item $\mathcal{F}$가 자리스키 위상에 대한 층 조건을 만족한다.
\item $S$ 위의 아핀 스킴 사이의 모든 충실하게 평탄한 사상 $\Spec(B) \to \Spec(A)$에 대해,
피복 $\{\Spec(B) \to \Spec(A)\}$에 대한 층 공리가 성립한다.
즉, 다음 그림이 동등자 그림이다.
$$
\xymatrix{
\mathcal{F}(\Spec(A)) \ar[r] &
\mathcal{F}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(\Spec(B \otimes_A B))
}
$$
\end{enumerate}
\end{lemma}

\begin{proof}
위상들 장의 보조정리 \ref{topologies-lemma-sheaf-property-fpqc}를 보라.
\end{proof}

\noindent
fpqc 위상에 대한 층 조건을 만족하는 $\Sch/S$ 위의 전층 $\mathcal{F}$를
다음 자료로 생각할 수도 있다.
\begin{enumerate}
\item 각 $T/S$에 대해 $T_{Zar}$ 위의 통상적인 층, 즉 자리스키 층 $\mathcal{F}_T$.
\item $S$ 위의 모든 사상 $f : T' \to T$에 대해 제한 사상
$f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$.
\end{enumerate}
이 자료는 다음 조건들을 만족해야 한다.
\begin{enumerate}
\item[(a)] 제한 사상들은 함자적이다.
\item[(b)] $f : T' \to T$가 열린 몰입이면 제한 사상
$f^{-1}\mathcal{F}_T \to \mathcal{F}_{T'}$는 동형사상이다.
\item[(c)] $S$ 위의 모든 충실하게 평탄한 사상 $\Spec(B) \to \Spec(A)$에 대해
다음 그림은 동등자이다.
$$
\xymatrix{
\mathcal{F}_{\Spec(A)}(\Spec(A)) \ar[r] &
\mathcal{F}_{\Spec(B)}(\Spec(B)) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}_{\Spec(B \otimes_A B)}(\Spec(B \otimes_A B))
}
$$
\end{enumerate}
자료 (1), (2)와 조건 (a), (b)는 자리스키 위상에 대한 층 조건을 만족하는
$\Sch/S$ 위의 전층을 정한다.
보조정리 \ref{etale-cohomology-lemma-fpqc-sheaves}에 의해 여기에 조건 (c)를 더하면
fpqc 위상에 대한 층 조건을 얻기에 충분하다.

\begin{example}
\label{etale-cohomology-example-quasi-coherent}
다음 전층을 생각하자.
$$
\begin{matrix}
\mathcal{F} : & (\Sch/S)^{opp} & \longrightarrow & \textit{Ab} \\
& T/S & \longmapsto & \Gamma(T, \Omega_{T/S}).
\end{matrix}
$$
미분과 국소화의 양립성에 의해 $\mathcal{F}$는 자리스키 사이트 위의 층이다.
그러나 fpqc 위상에 대한 층 조건은 만족하지 않는다.
실제로 $S = \Spec(\mathbf{F}_p)$인 경우와 $u$를 $v^p$로 보내어 주어지는 사상
$$
\varphi :
V = \Spec(\mathbf{F}_p[v])
\to
U = \Spec(\mathbf{F}_p[u])
$$
를 생각하자. 모임 $\{\varphi\}$는 fpqc 피복이지만,
제한 사상 $\mathcal{F}(U) \to \mathcal{F}(V)$는 생성원 $\text{d}u$를
$\text{d}(v^p) = 0$으로 보낸다. 따라서 이 사상은 영사상이며, 그림
$$
\xymatrix{
\mathcal{F}(U) \ar[r]^{0} &
\mathcal{F}(V) \ar@<1ex>[r] \ar@<-1ex>[r] &
\mathcal{F}(V \times_U V)
}
$$
은 동등자가 아니다. 뒤에서 $\mathcal{F}$가 실제로 에탈 사이트와 매끄러운 사이트에서는
층을 준다는 것을 볼 것이다.
\end{example}

\begin{lemma}
\label{etale-cohomology-lemma-representable-sheaf-fpqc}
$\Sch/S$ 위의 모든 표현 가능 전층은 fpqc 위상에 대한 층 조건을 만족한다.
\end{lemma}

\begin{proof}
하강 장의 보조정리 \ref{descent-lemma-fpqc-universal-effective-epimorphisms}를 보라.
\end{proof}

\noindent
이 사실의 증명은 다음 절에서 논의할 준연접층의 하강을 사용하므로 나중에 다시 살펴볼 것이다.
이 보조정리를 좀 더 추상적으로 표현하면
{\it fpqc 위상은 표준 위상보다 약하다}, 또는 fpqc 위상이 {\it 준표준}이라고 할 수 있다.
사이트의 경우는 사이트 장의 절 \ref{sites-section-representable-sheaves}에서 논의한다.

\begin{remark}
\label{etale-cohomology-remark-fpqc-finest}
fpqc 위상은 자리스키, 에탈, 매끄러운, 신토믹, fppf 위상보다 더 섬세하다.
따라서 fpqc 위상에 대한 층 조건을 만족하는 모든 전층은
자리스키, 에탈, 매끄러운, 신토믹, fppf 사이트 위의 층이 된다.
특히 예를 들어 표현 가능 전층은 스킴의 에탈 사이트 위의 층이 된다.
\end{remark}

\begin{example}
\label{etale-cohomology-example-additive-group-sheaf}
$S$를 스킴이라 하자. $S$ 위의 덧셈군 스킴 $\mathbf{G}_{a, S} = \mathbf{A}^1_S$를 생각하자.
군대상 장의 예 \ref{groupoids-example-additive-group}를 보라.
이에 대응하는 표현 가능 전층은 다음과 같이 주어진다.
$$
h_{\mathbf{G}_{a, S}}(T) =
\Mor_S(T, \mathbf{G}_{a, S}) =
\Gamma(T, \mathcal{O}_T).
$$
앞의 논의에 의해 이것은 fpqc 위상에 대한 층 조건을 만족하는 집합의 전층이다.
한편 이것은 분명히 환의 전층이기도 하다. 따라서 이를 함자
$$
\begin{matrix}
\mathcal{O} : &
(\Sch/S)^{opp} &
\longrightarrow &
\textit{Rings} \\
&
T/S &
\longmapsto &
\Gamma(T, \mathcal{O}_T)
\end{matrix}
$$
로 생각할 수 있으며, 이 함자는 fpqc 위상에 대한 층 조건을 만족한다.
이에 대응하여 $\mathcal{O}$-가군 등의 개념도 얻어진다.
\end{example}


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-182

원문 표현: `flat / faithfully flat / quasi-compact`

선택한 번역: `평탄 / 충실하게 평탄 / 준콤팩트`

평면적·단순·준압축으로 흩어진 어형을 개념에 맞게 복원한다. KMS 평탄성은 한정된 어휘 증거이며 전체 fpqc 정의의 근거는 공식 원문이다.

#### KO-ETALE-CHOICE-183

원문 표현: `fpqc covering finite affine condition`

선택한 번역: `각 아핀 열린 부분집합의 유한 선택 조건`

각 U에 대해 K, 지표 사상, 아핀 열린 부분집합들이 존재한다는 양화 순서와 합집합 등식을 그대로 유지한다.

#### KO-ETALE-CHOICE-184

원문 표현: `five examples`

선택한 번역: `다섯 예를 모두 보존`

단일 충실 평탄 피복, 준콤팩트 조건, 국소환들의 합이 주는 반례, 두 평면 피복을 모두 남긴다. 기호 검사로만 넘어가지 않고 긍정·부정 결론을 각각 읽었다.

#### KO-ETALE-CHOICE-185

원문 표현: `cofinal / small category`

선택한 번역: `공종 / 작은 범주`

동종 시스템이라는 뜻이 아니다. 모든 피복을 작은 범주 안의 계로 포착할 수 없다는 원문의 집합론적 제약을 유지한다.

#### KO-ETALE-CHOICE-186

원문 표현: `for every scheme / sheaf property`

선택한 번역: `모든 스킴 / 층 조건`

사람에 관한 말이 아니다. 각 기저 스킴에서 열린 부분집합에 제한하는 조건과 fpqc 조건을 구별한다.

#### KO-ETALE-CHOICE-187

원문 표현: `if and only if`

선택한 번역: `필요충분조건`

자리스키 조건과 모든 충실 평탄 아핀 피복의 조건이 함께 필요충분함을 문장으로 완성한다.

#### KO-ETALE-CHOICE-188

원문 표현: `condition (a) / functorial`

선택한 번역: `조건 (a) / 함자적`

두 곳에서 사라진 문자 a를 복원한다. 기능적이라는 일반어 대신 사상의 합성·항등과 양립한다는 기존 함자성을 유지한다.

#### KO-ETALE-CHOICE-189

원문 표현: `differentials and localization`

선택한 번역: `미분과 국소화`

차동 장치는 수학적 개념이 아니다. du가 0으로 보내지는 영사상 반례와 해당 층 조건 실패를 연결한다.

#### KO-ETALE-CHOICE-190

원문 표현: `canonical / subcanonical`

선택한 번역: `표준 / 준표준`

하위 표준이라는 품질 평가가 아니라 표현 가능 전층이 층이라는 뜻의 위상 성질이다. 새 한국어 학술 전거를 확보했다고 주장하지 않으며 설명 문맥에 따른 잠정 선택이다.

#### KO-ETALE-CHOICE-191

원문 표현: `finer and weaker topologies`

선택한 번역: `더 섬세한 / 더 약한 위상`

fpqc가 열거된 다섯 위상보다 섬세하다는 방향과 표준 위상보다 약하다는 방향을 둘 다 확인했다.

#### KO-ETALE-CHOICE-192

원문 표현: `additive group scheme`

선택한 번역: `덧셈군 스킴`

첨가제 그룹이라는 오역을 제거한다. 표현 가능 전층이 환 값도 갖는다는 뒤의 논증과 O-가군의 연결을 유지한다.


