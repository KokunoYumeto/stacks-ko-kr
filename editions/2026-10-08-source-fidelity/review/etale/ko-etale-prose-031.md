[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-031

`section-cohomology-O-h`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L23636)

빠진 환 달린 사이트 조건을 복원하고, Frobenius 계의 여극한을 환의 층 범주에서 취한다는 정의를 명료화한다. set을 집합으로 잘못 읽지 않는다.

### 공식 원문

```tex
\section{Cohomology of the structure sheaf in the h topology}
\label{section-cohomology-O-h}

\noindent
Let $p$ be a prime number. Let $(\mathcal{C}, \mathcal{O})$ be a ringed site
with $p\mathcal{O} = 0$. Then we set $\colim_F \mathcal{O}$
equal to the colimit in the category of sheaves of rings of the system
$$
\mathcal{O} \xrightarrow{F} \mathcal{O} \xrightarrow{F}
\mathcal{O} \xrightarrow{F} \ldots
$$
where $F : \mathcal{O} \to \mathcal{O}$, $f \mapsto f^p$
is the Frobenius endomorphism.


```

### 이전 번역

```tex
\section{코호몰로지 의 구조층 h 위상} \label{etale-cohomology-section-cohomology-O-h}

\noindent
$p$를 소수로 둡니다. $(\mathcal{C}, \mathcal{O})$을 사이트로 설정한다.
$p\mathcal{O} = 0$로. 그런 다음 집합 $\colim_F \mathcal{O}$
시스템의 환의 층의 범주에 있는 여극한과 같습니다.
$$
\mathcal{O} \xrightarrow{F} \mathcal{O} \xrightarrow{F}
\mathcal{O} \xrightarrow{F} \ldots
$$
여기서 $F : \mathcal{O} \to \mathcal{O}$, $f \mapsto f^p$
프로베니우스 내형성(자기준동형)이다.


```

### 수정 번역

```tex
\section{h 위상에서 구조층의 코호몰로지}
\label{etale-cohomology-section-cohomology-O-h}

\noindent
$p$를 소수라 하고, $(\mathcal{C}, \mathcal{O})$를 $p\mathcal{O} = 0$인
환 달린 사이트라 하자. $\colim_F \mathcal{O}$를 환의 층들의 범주에서 계
$$
\mathcal{O} \xrightarrow{F} \mathcal{O} \xrightarrow{F}
\mathcal{O} \xrightarrow{F} \ldots
$$
의 여극한으로 정의한다. 여기서 $F : \mathcal{O} \to \mathcal{O}$,
$f \mapsto f^p$는 프로베니우스 자기준동형이다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-124

원문 표현: `ringed site`

선택한 번역: `환 달린 사이트`

공개 한국어에서 빠진 ringed를 복원했다. 사이트와 구조층의 쌍에 대한 원문의 가정이다.

#### KO-ETALE-CHOICE-125

원문 표현: `colimit in sheaves of rings`

선택한 번역: `환의 층들의 범주에서의 여극한`

단지 집합들의 극한으로 바꾸지 않으며, Frobenius로 주어진 전이 사상과 여극한 방향을 유지한다.

#### KO-ETALE-CHOICE-126

원문 표현: `Frobenius endomorphism`

선택한 번역: `프로베니우스 자기준동형`

KMS homomorphism의 준동형 표기를 적용하되 endomorphism의 자기 대상을 명시한다. 내형성이라는 뜻 불분명한 조어를 쓰지 않는다.


