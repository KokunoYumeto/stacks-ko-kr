[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-051

`section-cech-cohomology`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L1461)

완전 함자가 범주와 동일하다는 오역, 자유 군을 무료 군으로 옮긴 오역, 망각 함자의 건망증이라는 오역을 고친다. 각 차수의 완전열에서 유도 함자 비교까지의 논증을 모두 복원한다.

### 공식 원문

```tex
\section{{\v C}ech cohomology}
\label{section-cech-cohomology}

\noindent
Our next goal is to use descent theory to show that
$H^i(\mathcal{C}, \mathcal{F}^a) = H_{Zar}^i(S, \mathcal{F})$
for all quasi-coherent sheaves $\mathcal{F}$ on $S$, and
any site $\mathcal{C}$ as in Theorem \ref{theorem-quasi-coherent}.
To this end, we introduce {\v C}ech cohomology on sites.
See \cite{ArtinTopologies} and
Cohomology on Sites, Sections \ref{sites-cohomology-section-cech},
\ref{sites-cohomology-section-cech-functor}
and \ref{sites-cohomology-section-cech-cohomology-cohomology}
for more details.

\begin{definition}
\label{definition-cech-complex}
Let $\mathcal{C}$ be a category. Let
$\mathcal{U} = \{U_i \to U\}_{i \in I}$ be a family of morphisms of
$\mathcal{C}$ with fixed target. Assume that all the fibre products
$U_{i_0} \times_U \ldots \times_U U_{i_p}$ exists in $\mathcal{C}$.
Let $\mathcal{F} \in \textit{PAb}(\mathcal{C})$ be an abelian
presheaf. We define the {\it {\v C}ech complex}
$\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$ by
$$
\prod_{i_0 \in I} \mathcal{F}(U_{i_0}) \to
\prod_{i_0, i_1 \in I} \mathcal{F}(U_{i_0} \times_U U_{i_1}) \to
\prod_{i_0, i_1, i_2 \in I}
\mathcal{F}(U_{i_0} \times_U U_{i_1} \times_U U_{i_2}) \to \ldots
$$
where the first term is in degree 0 and the maps are the usual ones.
The {\it {\v C}ech cohomology groups} are defined by
$$
\check{H}^p(\mathcal{U}, \mathcal{F}) =
H^p(\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})).
$$
\end{definition}

\noindent
In the above definition, it is essential to allow the indices
$(i_0, \ldots, i_p)$ to have repetitions.

\begin{lemma}
\label{lemma-cech-presheaves}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
The functor $\check{\mathcal{C}}^\bullet(\mathcal{U}, -)$
is exact on the category $\textit{PAb}(\mathcal{C})$.
\end{lemma}

\noindent
In other words, if $0\to \mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3\to 0$
is a short exact sequence of presheaves of abelian groups, then
$$
0 \to \check{\mathcal{C}}^\bullet\left(\mathcal{U}, \mathcal{F}_1\right)
\to\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_2) \to
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_3)\to 0
$$
is a short exact sequence of complexes.

\begin{proof}
This follows at once from the definition of a short exact sequence of
presheaves. Namely, as the category of abelian presheaves is the category of
functors on some category with values in $\textit{Ab}$, it is automatically an
abelian category: a sequence $\mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3$
is exact in $\textit{PAb}$ if and only if for all
$U \in \Ob(\mathcal{C})$, the sequence
$\mathcal{F}_1(U) \to \mathcal{F}_2(U) \to \mathcal{F}_3(U)$ is exact in
$\textit{Ab}$. So the complex above is merely a product of short exact
sequences in each degree. See also
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-cech-exact-presheaves}.
\end{proof}

\noindent
This shows that $\check{H}^\bullet(\mathcal{U}, -)$ is a $\delta$-functor.
We now proceed to show that it is a universal $\delta$-functor. We thus need to
show that it is an {\it effaceable} functor. We start by recalling the Yoneda
lemma.

\begin{lemma}[Yoneda Lemma]
\label{lemma-yoneda-presheaf}
For any presheaf $\mathcal{F}$ on a category $\mathcal{C}$
and $U \in \Ob(\mathcal{C})$ there is a functorial isomorphism
$$
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F}) =
\mathcal{F}(U).
$$
\end{lemma}

\begin{proof}
See Categories, Lemma \ref{categories-lemma-yoneda}.
\end{proof}

\noindent
Given a set $E$ we denote (in this section)
$\mathbf{Z}[E]$ the free abelian group on $E$. In a formula
$\mathbf{Z}[E] = \bigoplus_{e \in E} \mathbf{Z}$, i.e., $\mathbf{Z}[E]$ is
a free $\mathbf{Z}$-module having a basis consisting of the elements of $E$.
Using this notation we introduce the free abelian presheaf on a
presheaf of sets.

\begin{definition}
\label{definition-free-abelian-presheaf}
Let $\mathcal{C}$ be a category.
Given a presheaf of sets $\mathcal{G}$, we define the
{\it free abelian presheaf on $\mathcal{G}$},
denoted $\mathbf{Z}_\mathcal{G}$, by the rule
$$
\mathbf{Z}_\mathcal{G}(U)
=
\mathbf{Z}[\mathcal{G}(U)]
$$
for $U \in \Ob(\mathcal{C})$
with restriction maps induced by the restriction maps of $\mathcal{G}$.
In the special case $\mathcal{G} = h_U$ we write simply
$\mathbf{Z}_U = \mathbf{Z}_{h_U}$.
\end{definition}

\noindent
The functor $\mathcal{G} \mapsto \mathbf{Z}_\mathcal{G}$ is left adjoint to the
forgetful functor $\textit{PAb}(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$.
Thus, for any presheaf $\mathcal{F}$, there is a canonical isomorphism
$$
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_U, \mathcal{F})
=
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F})
=
\mathcal{F}(U)
$$
the last equality by the Yoneda lemma. In particular, we have the following
result.

\begin{lemma}
\label{lemma-cech-complex-describe}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
The {\v C}ech complex $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$
can be described explicitly as follows
\begin{eqnarray*}
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})
& = &
\left(
\prod_{i_0 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_{U_{i_0}}, \mathcal{F}) \to
\prod_{i_0, i_1 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(
\mathbf{Z}_{U_{i_0} \times_U U_{i_1}}, \mathcal{F}) \to \ldots
\right) \\
& = &
\Hom_{\textit{PAb}(\mathcal{C})}\left(
\left(
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\ldots
\right), \mathcal{F}\right)
\end{eqnarray*}
\end{lemma}

\begin{proof}
This follows from the formula above. See
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-cech-map-into}.
\end{proof}

\noindent
This reduces us to studying only the complex in the first argument of the
last $\Hom$.

\begin{lemma}
\label{lemma-exact}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
The complex of abelian presheaves
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
is exact in all degrees except $0$ in $\textit{PAb}(\mathcal{C})$.
\end{lemma}

\begin{proof}
For any $V\in \Ob(\mathcal{C})$ the complex of abelian groups
$\mathbf{Z}_\mathcal{U}^\bullet(V)$ is
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
where
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{ such that } V \to U_i \to U \text{ equals } \varphi \}.
$$
Set $S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$, so that
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
Thus it suffices to show that for each $S = S_\varphi$, the complex
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
is exact in negative degrees. To see this, we can give an explicit homotopy.
Fix $s\in S$ and define $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$ One easily checks that $K$ is a nullhomotopy for the operator
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
See
Cohomology on Sites, Lemma \ref{sites-cohomology-lemma-homology-complex}
for more details.
\end{proof}

\begin{lemma}
\label{lemma-hom-injective}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
If $\mathcal{I}$ is an injective object of $\textit{PAb}(\mathcal{C})$,
then $\check H^p(\mathcal{U}, \mathcal{I}) = 0$ for all $p > 0$.
\end{lemma}

\begin{proof}
The {\v C}ech complex is the result of applying the functor
$\Hom_{\textit{PAb}(\mathcal{C})}(-, \mathcal{I}) $ to the complex $
\mathbf{Z}^\bullet_\mathcal{U} $, i.e.,
$$
\check H^p(\mathcal{U}, \mathcal{I}) = H^p
(\Hom_{\textit{PAb}(\mathcal{C})} (\mathbf{Z}^\bullet_\mathcal{U},
\mathcal{I})).
$$
But we have just seen that $\mathbf{Z}^\bullet_\mathcal{U}$ is exact in
negative degrees, and the functor $\Hom_{\textit{PAb}(\mathcal{C})}(-,
\mathcal{I})$ is exact, hence $\Hom_{\textit{PAb}(\mathcal{C})}
(\mathbf{Z}^\bullet_\mathcal{U}, \mathcal{I})$ is exact in positive degrees.
\end{proof}

\begin{theorem}
\label{theorem-cech-derived}
Notation and assumptions as in Definition \ref{definition-cech-complex}.
On $\textit{PAb}(\mathcal{C})$ the functors $\check{H}^p(\mathcal{U}, -)$ are
the right derived functors of $\check{H}^0(\mathcal{U}, -)$.
\end{theorem}

\begin{proof}
By the Lemma \ref{lemma-hom-injective}, the functors
$\check H^p(\mathcal{U}, -)$ are universal
$\delta$-functors since they are effaceable.
So are the right derived functors of $\check H^0(\mathcal{U}, -)$. Since they
agree in degree $0$, they agree by the universal property of universal
$\delta$-functors. For more details see
Cohomology on Sites,
Lemma \ref{sites-cohomology-lemma-cech-cohomology-derived-presheaves}.
\end{proof}

\begin{remark}
\label{remark-presheaves-no-topology}
Observe that all of the preceding statements are about presheaves so we haven't
made use of the topology yet.
\end{remark}





```

### 이전 번역

```tex
\section{Čech 코호몰로지} \label{etale-cohomology-section-cech-cohomology}

\noindent
우리의 다음 목표는 하강 이론을 사용하여 다음을 보여주는 것이다.
$H^i(\mathcal{C}, \mathcal{F}^a) = H_{Zar}^i(S, \mathcal{F})$
모두를 위해준연접층 $\mathcal{F}$~에$S$, 그리고
어느사이트 $\mathcal{C}$에서와 같이정리 \ref{etale-cohomology-theorem-quasi-coherent}.
이를 위해 사이트에 Čech 코호몰로지를 소개한다.
\cite{ArtinTopologies} 및
코호몰로지 사이트, 절 \ref{sites-cohomology-section-cech},
\ref{sites-cohomology-section-cech-functor}
그리고 \ref{sites-cohomology-section-cech-cohomology-cohomology}
자세한 내용은

\begin{definition} \label{etale-cohomology-definition-cech-complex} $\mathcal{C}$를 범주로 둡니다. $\mathcal{U} = \{U_i \to U\}_{i \in I}$는 고정 대상이 있는 $\mathcal{C}$의 사상 계열이라고 가정한다. 모든 올곱 $U_{i_0} \times_U \ldots \times_U U_{i_p}$가 $\mathcal{C}$에 존재한다고 가정한다. $\mathcal{F} \in \textit{PAb}(\mathcal{C})$를 아벨 전층으로 둡니다. {\it čech 복합체} $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$를 $$
\prod_{i_0 \in I} \mathcal{F}(U_{i_0}) \to
\prod_{i_0, i_1 \in I} \mathcal{F}(U_{i_0} \times_U U_{i_1}) \to
\prod_{i_0, i_1, i_2 \in I}
\mathcal{F}(U_{i_0} \times_U U_{i_1} \times_U U_{i_2}) \to \ldots
$$로 정의한다. 여기서 첫 번째 항의 단위는 0이고 지도는 일반적인 것이다. {\it Čech 코호몰로지 군}은 $$
\check{H}^p(\mathcal{U}, \mathcal{F}) =
H^p(\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})).
$$ \end{definition}에 의해 정의된다.

\noindent 위의 정의에서는 인덱스 $(i_0, \ldots, i_p)$가 반복되도록 허용하는 것이 필수적이다.

\begin{lemma} \label{etale-cohomology-lemma-cech-presheaves} 정의 \ref{etale-cohomology-definition-cech-complex}와 같은 표기법 및 가정이다. 함자 $\check{\mathcal{C}}^\bullet(\mathcal{U}, -)$는 범주 $\textit{PAb}(\mathcal{C})$와 동일한다. \end{lemma}

\noindent 즉, $0\to \mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3\to 0$가 아벨 군의 전층의 짧은 완전열라면, $$
0 \to \check{\mathcal{C}}^\bullet\left(\mathcal{U}, \mathcal{F}_1\right)
\to\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_2) \to
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_3)\to 0
$$는 복합체의 짧은 완전열이다.

\begin{proof}
이는 짧은 완전열의 정의에서 한 번에 이어집니다.
전층. 즉, abelian 전층의 범주는 다음의 범주이다.
함자 $\textit{Ab}$ 값이 있는 일부 범주에서 자동으로
abelian 범주: 시퀀스 $\mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3$
모두에 대해 $\textit{PAb}$ 필요충분조건은에서 정확한다.
$U \in \Ob(\mathcal{C})$, 시퀀스
$\mathcal{F}_1(U) \to \mathcal{F}_2(U) \to \mathcal{F}_3(U)$는 정확한다.
$\textit{Ab}$. 따라서 위의 복합체 은 단지 짧은 정확한 결과일 뿐이다.
각 학위의 순서. 또한보십시오
코호몰로지 사이트, 보조정리 \ref{sites-cohomology-lemma-cech-exact-presheaves}.
\end{proof}

\noindent 이는 $\check{H}^\bullet(\mathcal{U}, -)$이 $\delta$-함자임을 나타냅니다. 이제 우리는 그것이 보편적인 $\delta$-함자임을 보여줍니다. 따라서 우리는 그것이 {\it 제거 가능} 함자임을 보여줄 필요가 있다. 요네다 보조정리를 회상하는 것부터 시작한다.

\begin{lemma}[요네다 보조정리]
\label{etale-cohomology-lemma-yoneda-presheaf}
누구에게나전층 $\mathcal{F}$에범주 $\mathcal{C}$
그리고 $U \in \Ob(\mathcal{C})$ 함수형 동형사상이 있다.
$$
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F}) =
\mathcal{F}(U).
$$
\end{lemma}

\begin{proof} 범주, 보조정리 \ref{categories-lemma-yoneda}를 참조하라. \end{proof}

\noindent
집합 $E$가 주어지면 (이 절에서)
$\mathbf{Z}[E]$ $E$의 무료 아벨 군이다. 수식에서
$\mathbf{Z}[E] = \bigoplus_{e \in E} \mathbf{Z}$, 즉 $\mathbf{Z}[E]$는
무료$\mathbf{Z}$-가군의 요소로 구성된 기초를 가지고$E$.
이 표기법을 사용하여 우리는 자유 아벨 전층을
집합의 전층.

\begin{definition}
\label{etale-cohomology-definition-free-abelian-presheaf}
$\mathcal{C}$를 범주로 설정한다.
집합 $\mathcal{G}$의 전층이 주어지면 다음을 정의한다.
{\it 무료 아벨리안 전층 위의 $\mathcal{G}$},
$\mathbf{Z}_\mathcal{G}$로 표시되며, 규칙에 따라
$$
\mathbf{Z}_\mathcal{G}(U)
=
\mathbf{Z}[\mathcal{G}(U)]
$$
$U \in \Ob(\mathcal{C})$의 경우
$\mathcal{G}$의 제한 사상에 의해 제한 사상이 유도된다.
특별한 경우에는 $\mathcal{G} = h_U$ 간단히 씁니다.
$\mathbf{Z}_U = \mathbf{Z}_{h_U}$.
\end{definition}

\noindent 함자 $\mathcal{G} \mapsto \mathbf{Z}_\mathcal{G}$는 건망증이 있는 함자 $\textit{PAb}(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$에게 왼쪽 수반이다. 따라서 모든 전층 $\mathcal{F}$에 대해 요네다 보조정리의 마지막 평등인 표준 동형사상 $$
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_U, \mathcal{F})
=
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F})
=
\mathcal{F}(U)
$$가 있다. 특히 다음과 같은 결과를 얻었습니다.

\begin{lemma}
\label{etale-cohomology-lemma-cech-complex-describe}
정의 \ref{etale-cohomology-definition-cech-complex}와 같은 표기법 및 가정.
Čech 복합체 $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$
다음과 같이 명시적으로 설명할 수 있다.
\begin{eqnarray*}
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})
& = &
\left(
\prod_{i_0 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_{U_{i_0}}, \mathcal{F}) \to
\prod_{i_0, i_1 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(
\mathbf{Z}_{U_{i_0} \times_U U_{i_1}}, \mathcal{F}) \to \ldots
\right) \\
& = &
\Hom_{\textit{PAb}(\mathcal{C})}\left(
\left(
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\ldots
\right), \mathcal{F}\right)
\end{eqnarray*}
\end{lemma}

\begin{proof} 이는 위의 공식에 따른 것이다. 사이트, 보조정리 \ref{sites-cohomology-lemma-cech-map-into}의 코호몰로지를 참조하라. \end{proof}

\noindent 이렇게 하면 마지막 $\Hom$의 첫 번째 인수에서 복합체만 연구하게 된다.

\begin{lemma}
\label{etale-cohomology-lemma-exact}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
아벨리안 전층의 복합체
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
$\textit{PAb}(\mathcal{C})$에서 $0$차를 제외한 모든 차수에서 완전하다.
\end{lemma}

\begin{proof}
$V\in \Ob(\mathcal{C})$에 대해 아벨 군의 복합체
$\mathbf{Z}_\mathcal{U}^\bullet(V)$는
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
이다. 여기서
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{이고 } V \to U_i \to U \text{가 } \varphi \text{와 같은 것}\}.
$$
$S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$라 두자. 그러면
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
따라서 각 $S = S_\varphi$에 대해 복합체
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
가 음의 차수에서 완전함을 보이면 충분하다. 이를 위해 명시적인 호모토피를 줄 수 있다.
$s\in S$를 고정하고 $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$로 정의하라. $K$가 다음 작용소의 영호모토피임은 쉽게 확인된다.
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
자세한 내용은 사이트 코호몰로지, 보조정리
\ref{sites-cohomology-lemma-homology-complex}를 참조하라.
\end{proof}

\begin{lemma}
\label{etale-cohomology-lemma-hom-injective}
정의 \ref{etale-cohomology-definition-cech-complex}와 같은 표기법 및 가정.
$\mathcal{I}$가 $\textit{PAb}(\mathcal{C})$의 단사 대상인 경우,
그 다음에$\check H^p(\mathcal{U}, \mathcal{I}) = 0$모두를 위해$p > 0$.
\end{lemma}

\begin{proof} Čech 복합체는 함자 $\Hom_{\textit{PAb}(\mathcal{C})}(-, \mathcal{I}) $를 복합체 $
\mathbf{Z}^\bullet_\mathcal{U} $에 적용한 결과이다. 즉, $$
\check H^p(\mathcal{U}, \mathcal{I}) = H^p
(\Hom_{\textit{PAb}(\mathcal{C})} (\mathbf{Z}^\bullet_\mathcal{U},
\mathcal{I})).
$$ 그러나 우리는 방금 $\mathbf{Z}^\bullet_\mathcal{U}$는 음수로 정확하고 함자 $\Hom_{\textit{PAb}(\mathcal{C})}(-,
\mathcal{I})$는 정확하므로 $\Hom_{\textit{PAb}(\mathcal{C})}
(\mathbf{Z}^\bullet_\mathcal{U}, \mathcal{I})$는 양수로 정확한다. \end{proof}

\begin{theorem} \label{etale-cohomology-theorem-cech-derived} 정의 \ref{etale-cohomology-definition-cech-complex}와 같은 표기법 및 가정이다. $\textit{PAb}(\mathcal{C})$에서 함자 $\check{H}^p(\mathcal{U}, -)$는 $\check{H}^0(\mathcal{U}, -)$의 오른쪽 유도 함자이다. \end{theorem}

\begin{proof} 보조정리 \ref{etale-cohomology-lemma-hom-injective}에 의해 함자 $\check H^p(\mathcal{U}, -)$는 지울 수 있으므로 보편적인 $\delta$-함자이다. $\check H^0(\mathcal{U}, -)$의 오른쪽 유도 함자도 마찬가지이다. $0$ 정도에 동의하므로 보편적인 $\delta$-함자의 보편적인 성질에 따라 동의한다. 자세한 내용은 사이트, 보조정리 \ref{sites-cohomology-lemma-cech-cohomology-derived-presheaves}의 코호몰로지를 참조하라. \end{proof}

\begin{remark} \label{etale-cohomology-remark-presheaves-no-topology} 앞의 모든 진술은 전층에 관한 것이므로 아직 위상을 사용하지 않았습니다. \end{remark}





```

### 수정 번역

```tex
\section{Čech 코호몰로지}
\label{etale-cohomology-section-cech-cohomology}

\noindent
다음 목표는 하강 이론을 이용하여, $S$ 위의 모든 준연접층 $\mathcal{F}$와
정리 \ref{etale-cohomology-theorem-quasi-coherent}에서와 같은 임의의 사이트 $\mathcal{C}$에 대해
$H^i(\mathcal{C}, \mathcal{F}^a) = H_{Zar}^i(S, \mathcal{F})$임을 보이는 것이다.
이를 위해 사이트 위의 Čech 코호몰로지를 도입한다.
자세한 내용은 \cite{ArtinTopologies}와 사이트 위의 코호몰로지 장의 절
\ref{sites-cohomology-section-cech}, \ref{sites-cohomology-section-cech-functor},
\ref{sites-cohomology-section-cech-cohomology-cohomology}를 보라.

\begin{definition}
\label{etale-cohomology-definition-cech-complex}
$\mathcal{C}$를 범주라 하고, $\mathcal{U} = \{U_i \to U\}_{i \in I}$를
공역이 같은 $\mathcal{C}$의 사상들의 모임이라 하자.
모든 올곱 $U_{i_0} \times_U \ldots \times_U U_{i_p}$가 $\mathcal{C}$에 존재한다고 가정한다.
$\mathcal{F} \in \textit{PAb}(\mathcal{C})$를 아벨 전층이라 하자.
{\it Čech 복합체} $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$를 다음과 같이 정의한다.
$$
\prod_{i_0 \in I} \mathcal{F}(U_{i_0}) \to
\prod_{i_0, i_1 \in I} \mathcal{F}(U_{i_0} \times_U U_{i_1}) \to
\prod_{i_0, i_1, i_2 \in I}
\mathcal{F}(U_{i_0} \times_U U_{i_1} \times_U U_{i_2}) \to \ldots
$$
여기서 첫 항은 차수 0에 놓이며 사상들은 통상적인 사상들이다.
{\it Čech 코호몰로지 군}은 다음과 같이 정의한다.
$$
\check{H}^p(\mathcal{U}, \mathcal{F}) =
H^p(\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})).
$$
\end{definition}

\noindent
위 정의에서는 지표들 $(i_0, \ldots, i_p)$의 중복을 허용하는 것이 중요하다.

\begin{lemma}
\label{etale-cohomology-lemma-cech-presheaves}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
함자 $\check{\mathcal{C}}^\bullet(\mathcal{U}, -)$는 범주 $\textit{PAb}(\mathcal{C})$ 위에서 완전하다.
\end{lemma}

\noindent
다시 말해, $0\to \mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3\to 0$이
아벨 군의 전층들의 짧은 완전열이면,
$$
0 \to \check{\mathcal{C}}^\bullet\left(\mathcal{U}, \mathcal{F}_1\right)
\to\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_2) \to
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F}_3)\to 0
$$
는 복합체들의 짧은 완전열이다.

\begin{proof}
이는 전층의 짧은 완전열의 정의로부터 곧바로 따른다.
아벨 전층의 범주는 어떤 범주에서 $\textit{Ab}$로 가는 함자들의 범주이므로 자동으로 아벨 범주가 된다.
즉, 열 $\mathcal{F}_1\to \mathcal{F}_2\to \mathcal{F}_3$이 $\textit{PAb}$에서 완전할 필요충분조건은
모든 $U \in \Ob(\mathcal{C})$에 대해 열
$\mathcal{F}_1(U) \to \mathcal{F}_2(U) \to \mathcal{F}_3(U)$이 $\textit{Ab}$에서 완전한 것이다.
따라서 위 복합체는 각 차수에서 짧은 완전열들의 곱일 뿐이다.
사이트 위의 코호몰로지 장의 보조정리 \ref{sites-cohomology-lemma-cech-exact-presheaves}도 보라.
\end{proof}

\noindent
따라서 $\check{H}^\bullet(\mathcal{U}, -)$는 $\delta$-함자이다.
이제 이것이 보편적 $\delta$-함자임을 보이자.
이를 위해서는 이 함자가 {\it 소거 가능}(effaceable)함을 보이면 된다.
먼저 요네다 보조정리를 상기하자.

\begin{lemma}[요네다 보조정리]
\label{etale-cohomology-lemma-yoneda-presheaf}
범주 $\mathcal{C}$ 위의 임의의 전층 $\mathcal{F}$와 $U \in \Ob(\mathcal{C})$에 대해
다음과 같은 함자적 동형사상이 존재한다.
$$
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F}) =
\mathcal{F}(U).
$$
\end{lemma}

\begin{proof}
범주론 장의 보조정리 \ref{categories-lemma-yoneda}를 보라.
\end{proof}

\noindent
집합 $E$가 주어졌을 때, 이 절에서는 $E$ 위의 자유 아벨 군을 $\mathbf{Z}[E]$로 나타낸다.
식으로 쓰면 $\mathbf{Z}[E] = \bigoplus_{e \in E} \mathbf{Z}$이다.
즉, $\mathbf{Z}[E]$는 $E$의 원소들로 이루어진 기저를 갖는 자유 $\mathbf{Z}$-가군이다.
이 표기법을 이용하여 집합의 전층 위의 자유 아벨 전층을 도입한다.

\begin{definition}
\label{etale-cohomology-definition-free-abelian-presheaf}
$\mathcal{C}$를 범주라 하자. 집합의 전층 $\mathcal{G}$가 주어지면,
{\it $\mathcal{G}$ 위의 자유 아벨 전층} $\mathbf{Z}_\mathcal{G}$를
$U \in \Ob(\mathcal{C})$에 대해 다음과 같이 정의한다.
$$
\mathbf{Z}_\mathcal{G}(U)
=
\mathbf{Z}[\mathcal{G}(U)]
$$
제한 사상들은 $\mathcal{G}$의 제한 사상들로부터 유도된다.
특별히 $\mathcal{G} = h_U$인 경우에는 간단히 $\mathbf{Z}_U = \mathbf{Z}_{h_U}$로 쓴다.
\end{definition}

\noindent
함자 $\mathcal{G} \mapsto \mathbf{Z}_\mathcal{G}$는
망각 함자 $\textit{PAb}(\mathcal{C}) \to \textit{PSh}(\mathcal{C})$의 왼쪽 수반이다.
따라서 임의의 전층 $\mathcal{F}$에 대해 다음과 같은 표준 동형사상이 있다.
$$
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_U, \mathcal{F})
=
\Hom_{\textit{PSh}(\mathcal{C})}(h_U, \mathcal{F})
=
\mathcal{F}(U)
$$
마지막 등식은 요네다 보조정리에 의한 것이다. 특히 다음 결과를 얻는다.

\begin{lemma}
\label{etale-cohomology-lemma-cech-complex-describe}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
Čech 복합체 $\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})$는 다음과 같이 명시적으로 나타낼 수 있다.
\begin{eqnarray*}
\check{\mathcal{C}}^\bullet(\mathcal{U}, \mathcal{F})
& = &
\left(
\prod_{i_0 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}_{U_{i_0}}, \mathcal{F}) \to
\prod_{i_0, i_1 \in I}
\Hom_{\textit{PAb}(\mathcal{C})}(
\mathbf{Z}_{U_{i_0} \times_U U_{i_1}}, \mathcal{F}) \to \ldots
\right) \\
& = &
\Hom_{\textit{PAb}(\mathcal{C})}\left(
\left(
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\ldots
\right), \mathcal{F}\right)
\end{eqnarray*}
\end{lemma}

\begin{proof}
이는 위 공식으로부터 따른다. 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-cech-map-into}를 보라.
\end{proof}

\noindent
따라서 마지막 $\Hom$의 첫 번째 인수에 놓인 복합체만 연구하면 된다.

\begin{lemma}
\label{etale-cohomology-lemma-exact}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
아벨리안 전층의 복합체
\begin{align*}
\mathbf{Z}_\mathcal{U}^\bullet \quad : \quad
\bigoplus_{i_0 \in I} \mathbf{Z}_{U_{i_0}} \leftarrow
\bigoplus_{i_0, i_1 \in I} \mathbf{Z}_{U_{i_0} \times_U U_{i_1}} \leftarrow
\bigoplus_{i_0, i_1, i_2 \in I}
\mathbf{Z}_{U_{i_0} \times_U U_{i_1} \times_U U_{i_2}} \leftarrow
\ldots
\end{align*}
$\textit{PAb}(\mathcal{C})$에서 $0$차를 제외한 모든 차수에서 완전하다.
\end{lemma}

\begin{proof}
$V\in \Ob(\mathcal{C})$에 대해 아벨 군의 복합체
$\mathbf{Z}_\mathcal{U}^\bullet(V)$는
$$
\begin{matrix}
\mathbf{Z}\left[
\coprod_{i_0\in I} \Mor_\mathcal{C}(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[
\coprod_{i_0, i_1 \in I}
\Mor_\mathcal{C}(V, U_{i_0} \times_U U_{i_1})\right]
\leftarrow \ldots = \\
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}\left[\coprod_{i_0 \in I} \Mor_\varphi(V, U_{i_0})\right]
\leftarrow
\mathbf{Z}\left[\coprod_{i_0, i_1\in I} \Mor_\varphi(V, U_{i_0}) \times
\Mor_\varphi(V, U_{i_1})\right]
\leftarrow
\ldots
\right)
\end{matrix}
$$
이다. 여기서
$$
\Mor_{\varphi}(V, U_i)
=
\{ V \to U_i \text{이고 } V \to U_i \to U \text{가 } \varphi \text{와 같은 것}\}.
$$
$S_\varphi = \coprod_{i\in I} \Mor_\varphi(V, U_i)$라 두자. 그러면
$$
\mathbf{Z}_\mathcal{U}^\bullet(V)
=
\bigoplus_{\varphi : V \to U}
\left(
\mathbf{Z}[S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi] \leftarrow
\mathbf{Z}[S_\varphi \times S_\varphi \times S_\varphi] \leftarrow
\ldots \right).
$$
따라서 각 $S = S_\varphi$에 대해 복합체
\begin{align*}
\mathbf{Z}[S] \leftarrow
\mathbf{Z}[S \times S] \leftarrow
\mathbf{Z}[S \times S \times S] \leftarrow \ldots
\end{align*}
가 음의 차수에서 완전함을 보이면 충분하다. 이를 위해 명시적인 호모토피를 줄 수 있다.
$s\in S$를 고정하고 $K: n_{(s_0, \ldots, s_p)} \mapsto n_{(s, s_0,
\ldots, s_p)}.$로 정의하라. $K$가 다음 작용소의 영호모토피임은 쉽게 확인된다.
$$
\delta :
\eta_{(s_0, \ldots, s_p)}
\mapsto
\sum\nolimits_{i = 0}^p (-1)^p \eta_{(s_0, \ldots, \hat s_i, \ldots, s_p)}.
$$
자세한 내용은 사이트 코호몰로지, 보조정리
\ref{sites-cohomology-lemma-homology-complex}를 참조하라.
\end{proof}

\begin{lemma}
\label{etale-cohomology-lemma-hom-injective}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
$\mathcal{I}$가 $\textit{PAb}(\mathcal{C})$의 단사 대상이면,
모든 $p > 0$에 대해 $\check H^p(\mathcal{U}, \mathcal{I}) = 0$이다.
\end{lemma}

\begin{proof}
Čech 복합체는 복합체 $\mathbf{Z}^\bullet_\mathcal{U}$에
함자 $\Hom_{\textit{PAb}(\mathcal{C})}(-, \mathcal{I})$를 적용하여 얻는다. 즉,
$$
\check H^p(\mathcal{U}, \mathcal{I}) = H^p
(\Hom_{\textit{PAb}(\mathcal{C})} (\mathbf{Z}^\bullet_\mathcal{U},
\mathcal{I})).
$$
이다. 앞에서 $\mathbf{Z}^\bullet_\mathcal{U}$가 음의 차수에서 완전함을 보았고,
함자 $\Hom_{\textit{PAb}(\mathcal{C})}(-, \mathcal{I})$도 완전하므로,
$\Hom_{\textit{PAb}(\mathcal{C})}(\mathbf{Z}^\bullet_\mathcal{U}, \mathcal{I})$는 양의 차수에서 완전하다.
\end{proof}

\begin{theorem}
\label{etale-cohomology-theorem-cech-derived}
표기와 가정은 정의 \ref{etale-cohomology-definition-cech-complex}와 같다.
$\textit{PAb}(\mathcal{C})$ 위에서 함자들 $\check{H}^p(\mathcal{U}, -)$는
$\check{H}^0(\mathcal{U}, -)$의 오른쪽 유도 함자들이다.
\end{theorem}

\begin{proof}
보조정리 \ref{etale-cohomology-lemma-hom-injective}에 의해 함자들 $\check H^p(\mathcal{U}, -)$는
소거 가능하므로 보편적 $\delta$-함자들이다.
$\check H^0(\mathcal{U}, -)$의 오른쪽 유도 함자들도 마찬가지이다.
이들은 차수 $0$에서 일치하므로, 보편적 $\delta$-함자의 보편 성질에 의해 일치한다.
자세한 내용은 사이트 위의 코호몰로지 장의 보조정리
\ref{sites-cohomology-lemma-cech-cohomology-derived-presheaves}를 보라.
\end{proof}

\begin{remark}
\label{etale-cohomology-remark-presheaves-no-topology}
앞의 모든 진술은 전층에 관한 것이므로, 아직 위상을 사용하지 않았다는 점을 주목하자.
\end{remark}


```

### 원문의 표기와 구별할 사항

- 원문 lemma-exact의 (-1)^p, n/eta의 혼용, 빈 S에서 s를 고르는 문제는 이전 대조와 마찬가지로 따로 기록하며 기준 번역에서 고치지 않는다.
- 보편 delta-함자라는 주장을 effaceable과 연결하는 원문의 문장을 그대로 옮긴다. 추가 가정이나 새 증명을 넣지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-213

원문 표현: `Cech complex and repeated indices`

선택한 번역: `Čech 복합체와 지표 중복`

첫 항의 차수는 단위가 아니다. 모든 올곱의 존재 가정과 지표 중복 허용을 명시적으로 보존한다.

#### KO-ETALE-CHOICE-214

원문 표현: `exact functor`

선택한 번역: `완전 함자`

함자가 범주와 같다는 뜻이 아니다. 바로 뒤의 짧은 완전열을 보존한다는 원문 설명에 맞추어 고친다. KMS 완전열의 한정된 어휘 근거를 사용한다.

#### KO-ETALE-CHOICE-215

원문 표현: `objectwise exactness and products`

선택한 번역: `대상별 완전성과 각 차수에서의 곱`

모든 대상에 대한 필요충분조건, 함자 범주의 아벨성, 각 차수의 짧은 완전열의 곱이라는 결론을 전부 되살린다.

#### KO-ETALE-CHOICE-216

원문 표현: `effaceable`

선택한 번역: `소거 가능(effaceable)`

제거 가능·지울 수 있다는 서로 다른 표현을 한 개념으로 묶는다. 사전 검색은 비어 있으므로 한정된 잠정 번역이며 원어를 첫 용례에 함께 둔다. 없는 한국어 학술 전거를 주장하지 않는다.

#### KO-ETALE-CHOICE-217

원문 표현: `Yoneda functorial isomorphism`

선택한 번역: `요네다의 함자적 동형사상`

함수형이라는 형용사가 아니라 전층과 대상에 대한 함자적 성질이다. 원문의 전칭 및 Hom의 인수를 유지한다.

#### KO-ETALE-CHOICE-218

원문 표현: `free abelian group / basis`

선택한 번역: `자유 아벨 군 / 기저`

무료라는 경제적 의미를 제거한다. KMS free Abelian group 항목의 자유 아벨군을 실제 읽었다. 기저가 집합 E의 원소들로 이루어진다는 정의를 생략하지 않는다.

#### KO-ETALE-CHOICE-219

원문 표현: `free abelian presheaf`

선택한 번역: `자유 아벨 전층`

집합 값 전층에서 값별로 자유 아벨 군을 만드는 규칙, 유도되는 제한 사상, 표현 가능 전층의 특별한 경우를 모두 보존한다.

#### KO-ETALE-CHOICE-220

원문 표현: `forgetful functor / left adjoint`

선택한 번역: `망각 함자 / 왼쪽 수반`

건망증이 있는 함자는 오역이다. 어떤 구조를 잊는지 공역으로 드러내며 수반 방향을 보존한다. KMS 수반함자는 어휘 근거지만 망각의 별도 학술 용례는 확보하지 못했다.

#### KO-ETALE-CHOICE-221

원문 표현: `last equality by Yoneda`

선택한 번역: `마지막 등식은 요네다 보조정리에 의한다`

평등이라는 일반어를 등식으로 복원한다. 앞의 수반 동형과 요네다에 의한 마지막 등식의 역할을 구별한다.

#### KO-ETALE-CHOICE-222

원문 표현: `previous lemma-exact`

선택한 번역: `이전 검증 문맥을 바이트 그대로 재사용`

명제와 호모토피 증명은 이미 대조되어 있으므로 다시 쓰지 않는다. 앞뒤 문맥을 고친 뒤에도 이전 문맥이 정확히 한 번 그대로 들어 있는지 검사한다.

#### KO-ETALE-CHOICE-223

원문 표현: `injective presheaf vanishing`

선택한 번역: `단사 전층의 고차 Čech 코호몰로지 소멸`

모든 양의 p라는 범위를 되살리고, 반변 Hom을 적용해 음의 차수의 완전성이 양의 차수의 완전성으로 옮겨지는 논증을 유지한다.

#### KO-ETALE-CHOICE-224

원문 표현: `universal derived functors`

선택한 번역: `보편 성질을 이용한 유도 함자의 일치`

0 정도에 동의한다는 오역을 0차에서 일치한다는 말로 고친다. 두 보편 delta-함자에 관한 논증과 위상을 아직 사용하지 않았다는 한계를 유지한다.


