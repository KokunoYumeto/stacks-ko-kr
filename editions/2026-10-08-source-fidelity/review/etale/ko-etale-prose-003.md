[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-003

`lemma-monogenic-one`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L14632)

한 원소로 생성되는 확대, 군 스킴의 원점, A-값 점, 모든 올에서의 쌍별 구별, 닫힌 몰입, 차수와 유한 평탄성을 복원한다. 공사·학위·출처·지도 등의 일상어 오역을 문장 단위로 고친다. equation-ses의 완전열은 수식 그대로 두고 A 위의 군 스킴이라는 수식어의 문법적 연결을 회복한다.

### 공식 원문

```tex
\label{lemma-monogenic-one}
We have
$$
A[s, \frac{1}{\pi s + 1}] =
\left(A[t, \frac{1}{\pi^\ell t + 1}]\right)[s]/(\Phi(s) - t)
$$
In particular, the Hopf algebra of $G$ is a monogenic extension
of the Hopf algebra of $H$.
\end{lemma}

\begin{proof}
Follows from the discussion above and the shape of $\Phi(s)$.
In particular, note that using $\Phi(s) = t$ the element
$\frac{1}{\pi^\ell t + 1}$ becomes the element
$\frac{1}{(\pi s + 1)^\ell}$.
\end{proof}

\noindent
Next, let us compute the kernel of $f$. Since the origin of $H$ is
given by $t = 0$ in $H$ we see that the kernel of $f$ is given
by $\Phi(s) = 0$. Now observe that the $A$-valued points
$\sigma_0, \ldots, \sigma_{\ell - 1}$
of $G$ given by
$$
\sigma_i :
s = \frac{\zeta^i - 1}{\pi} = \frac{\zeta^i - 1}{\zeta - 1} =
\zeta^{i - 1} + \zeta^{i - 2} + \ldots + 1,\quad
i = 0, 1, \ldots, \ell - 1
$$
are certainly contained in $\Ker(f)$. Moreover, these are all pairwise
distinct in {\bf all} fibres of $G \to \Spec(A)$. Also, the reader
computes that $\sigma_i +_G \sigma_j = \sigma_{i + j \bmod \ell}$.
Hence we find a closed immersion of group schemes
$$
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A \longrightarrow \Ker(f)
$$
sending $i$ to $\sigma_i$. However, by construction $\Ker(f)$
is finite flat over $\Spec(A)$ of degree $\ell$. Hence we conclude
that this map is an isomorphism. All in all we conclude that
we have a short exact sequence
\begin{equation}
\label{equation-ses}
0 \to
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A
\to G
\to H
\to 0
\end{equation}
of group schemes over $A$.


```

### 이전 번역

```tex
\label{etale-cohomology-lemma-monogenic-one} $$
A[s, \frac{1}{\pi s + 1}] =
\left(A[t, \frac{1}{\pi^\ell t + 1}]\right)[s]/(\Phi(s) - t)
$$ 특히, $G$의 Hopf 대수는 $H$의 Hopf 대수를 단일하게 확장한 것이다. \end{lemma}

\begin{proof} 위의 논의와 $\Phi(s)$의 모양을 따릅니다. 특히, $\Phi(s) = t$를 사용하면 $\frac{1}{\pi^\ell t + 1}$ 요소가 $\frac{1}{(\pi s + 1)^\ell}$ 요소가 된다. \end{proof}

\noindent
다음으로 $f$의 핵을 계산해 보자. $H$의 출처는
에 의해 주어진$t = 0$~에$H$우리는핵~의$f$주어진다
$\Phi(s) = 0$로. 이제 $A$ 값 포인트를 관찰하세요.
$\sigma_0, \ldots, \sigma_{\ell - 1}$
$G$에 의해 제공됨
$$
\sigma_i :
s = \frac{\zeta^i - 1}{\pi} = \frac{\zeta^i - 1}{\zeta - 1} =
\zeta^{i - 1} + \zeta^{i - 2} + \ldots + 1,\quad
i = 0, 1, \ldots, \ell - 1
$$
확실히 $\Ker(f)$에 포함되어 있다. 게다가 이것들은 모두 쌍을 이룬다.
{\bf 모든} 올 $G \to \Spec(A)$에서 구별된다. 또한 독자는
$\sigma_i +_G \sigma_j = \sigma_{i + j \bmod \ell}$을 계산한다.
따라서 스킴 그룹의 닫힌 몰입을 찾습니다.
$$
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A \longrightarrow \Ker(f)
$$
$i$을 $\sigma_i$에게 보냅니다. 그러나 공사로 인해 $\Ker(f)$
유한한 플랫 오버$\Spec(A)$학위$\ell$. 그러므로 우리는 결론을 내린다
이 지도는 동형사상이다. 대체로 우리는 다음과 같이 결론을 내립니다.
짧은 완전열이 있다.
$A$
\begin{equation}
\label{etale-cohomology-equation-ses}
0 \to
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A
\to G
\to H
\to 0
\end{equation}에 대한 그룹 스킴.


```

### 수정 번역

```tex
\label{etale-cohomology-lemma-monogenic-one}
다음 등식이 성립한다.
$$
A[s, \frac{1}{\pi s + 1}] =
\left(A[t, \frac{1}{\pi^\ell t + 1}]\right)[s]/(\Phi(s) - t)
$$
특히 $G$의 Hopf 대수는 $H$의 Hopf 대수 위에서 한 원소로 생성되는 확대이다.
\end{lemma}

\begin{proof}
위의 논의와 $\Phi(s)$의 형태로부터 따른다.
특히 $\Phi(s) = t$를 이용하면 원소 $\frac{1}{\pi^\ell t + 1}$이
원소 $\frac{1}{(\pi s + 1)^\ell}$이 된다는 점에 주목하자.
\end{proof}

\noindent
다음으로 $f$의 핵을 계산하자. $H$의 원점은 $H$에서 $t = 0$으로
주어지므로, $f$의 핵은 $\Phi(s) = 0$으로 주어진다.
이제 다음과 같이 주어지는 $G$의 $A$-값 점들
$\sigma_0, \ldots, \sigma_{\ell - 1}$을 보자.
$$
\sigma_i :
s = \frac{\zeta^i - 1}{\pi} = \frac{\zeta^i - 1}{\zeta - 1} =
\zeta^{i - 1} + \zeta^{i - 2} + \ldots + 1,\quad
i = 0, 1, \ldots, \ell - 1
$$
이 점들은 분명히 $\Ker(f)$에 속한다. 또한 $G \to \Spec(A)$의
{\bf 모든} 올에서 서로 다르다. 독자는
$\sigma_i +_G \sigma_j = \sigma_{i + j \bmod \ell}$임을 계산할 수 있다.
따라서 $i$를 $\sigma_i$로 보내는 군 스킴의 닫힌 몰입
$$
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A \longrightarrow \Ker(f)
$$
을 얻는다. 한편 구성에 의해 $\Ker(f)$는 $\Spec(A)$ 위에서
차수가 $\ell$인 유한 평탄 스킴이다. 따라서 이 사상은 동형사상이다.
결국 다음 짧은 완전열을 얻는다.
\begin{equation}
\label{etale-cohomology-equation-ses}
0 \to
\underline{\mathbf{Z}/\ell \mathbf{Z}}_A
\to G
\to H
\to 0
\end{equation}
이는 $A$ 위의 군 스킴들의 열이다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-023

원문 표현: `monogenic extension`

선택한 번역: `한 원소로 생성되는 확대`

확대 대수를 하나의 원소로 생성한다는 뜻을 풀어 쓴다. 단일하게라는 모호한 부사는 쓰지 않으며 유일한 확대라는 뜻도 아니다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-024

원문 표현: `the origin`

선택한 번역: `원점`

군 스킴의 t=0인 원점을 가리킨다. 자료의 출처가 아니며 H의 어느 점인지 수식으로 그대로 지정한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-025

원문 표현: `-valued points`

선택한 번역: `-값 점들`

A 위의 점을 뜻하는 명사구를 G 및 각 sigma_i와 연결한다. 통계 점수나 관찰 지시문으로 바꾸지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-026

원문 표현: `pairwise`

선택한 번역: `서로 다르다`

모든 올에서 점들이 쌍별로 서로 다르다는 주장을 복원한다. 점들을 쌍으로 짓는다는 뜻이 아니다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-027

원문 표현: `closed immersion of group schemes`

선택한 번역: `군 스킴의 닫힌 몰입`

군 스킴 사상의 종류와 i를 sigma_i로 보내는 방향을 유지한다. 함수의 정의와 표시수식을 같은 문장으로 연결한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-028

원문 표현: `by construction`

선택한 번역: `구성에 의해`

바로 앞의 수학적 구성을 근거로 하는 논증이다. 공사를 뜻하지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-029

원문 표현: `finite flat`

선택한 번역: `유한 평탄`

Spec(A) 위 유한 평탄성과 차수 ell을 함께 보존한다. flat을 평면으로, degree를 학위로 옮기지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-030

원문 표현: `short exact sequence`

선택한 번역: `짧은 완전열`

A 위 군 스킴들의 완전열이라는 문장을 equation-ses에 연결한다. A를 홀로 떠 있는 수식으로 남기지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


