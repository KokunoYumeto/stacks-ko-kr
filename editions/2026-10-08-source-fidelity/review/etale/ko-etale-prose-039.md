[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-039

`section-nontorsion`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L379)

계의 지표 n, 극한 방향, 층들의 양립 조건을 완전한 한국어 문장으로 재구성한다. 비꼬임을 꼬임없음이라는 더 강한 일반 가정으로 바꾸지 않는다.

### 공식 원문

```tex
\section{Nontorsion coefficients}
\label{section-nontorsion}

\noindent
To study nontorsion coefficients, one makes the following definition:
$$
H_\etale^i (X, \mathbf{Q}_\ell) :=
\left( \lim_n H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z}) \right)
\otimes_{\mathbf{Z}_\ell} \mathbf{Q}_\ell.
$$
The symbol $\lim_n$ denote the {\it limit} of the system of
cohomology groups $H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z})$ indexed
by $n$, see
Categories, Section \ref{categories-section-posets-limits}.
Thus we will need to study systems of sheaves satisfying some compatibility
conditions.





```

### 이전 번역

```tex
\section{비꼬임 계수}
\label{etale-cohomology-section-nontorsion}

\noindent
비꼬임 계수를 연구하려면 다음과 같이 정의를 만듭니다.
$$
H_\etale^i (X, \mathbf{Q}_\ell) :=
\left( \lim_n H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z}) \right)
\otimes_{\mathbf{Z}_\ell} \mathbf{Q}_\ell.
$$
$\lim_n$ 기호는 {\it 극한}를 나타냅니다.
코호몰로지 군 $H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z})$ 색인이 생성됨
$n$로, 참조
범주론, 절 \ref{categories-section-posets-limits}.
따라서 우리는 어느 정도 호환성을 만족하는 층 시스템을 연구해야 할 것이다.
정황.





```

### 수정 번역

```tex
\section{비꼬임 계수}
\label{etale-cohomology-section-nontorsion}

\noindent
비꼬임 계수를 연구하기 위해 다음과 같이 정의한다.
$$
H_\etale^i (X, \mathbf{Q}_\ell) :=
\left( \lim_n H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z}) \right)
\otimes_{\mathbf{Z}_\ell} \mathbf{Q}_\ell.
$$
기호 $\lim_n$은 $n$을 지표로 하는 코호몰로지 군들의 계
$H_\etale^i(X, \mathbf{Z}/\ell^n\mathbf{Z})$의 {\it 극한}을 뜻한다.
범주론 장의 절 \ref{categories-section-posets-limits}를 보라.
따라서 우리는 어떤 양립 조건들을 만족하는 층들의 계를 연구해야 한다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-153

원문 표현: `nontorsion`

선택한 번역: `비꼬임`

여기의 예는 Q_l 계수이지만 nontorsion을 일반적으로 torsion-free와 동치라고 단정하지 않는다. 원문의 범위를 보존하는 잠정 표기이며 KMS 꼬임없음과 구별한다.

#### KO-ETALE-CHOICE-154

원문 표현: `limit of a system indexed by n`

선택한 번역: `n을 지표로 하는 계의 극한`

여극한으로 바꾸지 않고 n이 무엇의 지표인지 명시한다. compatibility conditions는 별도의 정황이 아니라 계의 양립 조건이다.


