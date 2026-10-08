# 곡선: 수식 안에 남아 있던 영어 문구 12곳의 한국어 수정

공식 원문의 수학적 진술을 보존하면서 독자용 영어 문구를 한국어로 옮겼다. 이전에 기록한 원문 읽기 복원 2곳과 번역 오류 수정 2곳도 그대로 포함한다. 이 기록은 해당 12곳의 근거를 설명하며 장 전체의 문장이나 용어를 새로 검증했다고 주장하지 않는다.

[수정한 LaTeX](../src/curves.tex) · [기계 검증](KO-CURVES_LOCALIZATION_VALIDATION.json) · [모든 선택 기록](KO-CURVES_LOCALIZATION_CHOICES.json) · [열람한 전거](KO-CURVES_LOCALIZATION_CANON.json)

수정: OpenAI Codex — GPT-6 Astra (`gpt-6-astra`), effort Ultra. 인간 전문가의 검토를 받은 것으로 표시하지 않는다. 특히 아래 마지막 항목의 유도와 점의 고정이라는 표현에 대한 전문 검토를 환영한다.

## 공통 전거와 적용 범위

[서울대 대학원 강의노트](https://www.math.snu.ac.kr/~ckhan/bookchapter1.pdf)의 인쇄 7, 8, 32, 82쪽을 실제로 읽었다. 논리 접속사와 양화 구문, 고정하다라는 동사의 용례만 참고했다. 곡선 이론의 수학적 내용은 고정된 공식 Stacks 원문을 따른다.

## KO-CURVES-L10N-001

[공식 원문 808행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L808) · `lemma-closed-subscheme-reduced-gorenstein` · 수정본 672행

두 아이디얼층의 표현을 동시에 제시하는 항목 (2)이다.

수정 전:
```tex
\mathcal{I}=i_*\mathcal{I}'\quad\text{and}\quad \mathcal{J}=j_*\mathcal{J}'
```

수정 후:
```tex
\mathcal{I}=i_*\mathcal{I}'\quad\text{그리고}\quad \mathcal{J}=j_*\mathcal{J}'
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-002

[공식 원문 1548행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L1548) · `lemma-genus-smooth` · 수정본 1318행

종수 g에 대한 차원과 차수의 두 등식을 동시에 주장한다.

수정 전:
```tex
\dim_kH^0(X,\Omega_{X/k})=g \quad\text{and}\quad \deg(\Omega_{X/k})=2g-2
```

수정 후:
```tex
\dim_kH^0(X,\Omega_{X/k})=g \quad\text{그리고}\quad \deg(\Omega_{X/k})=2g-2
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-003

[공식 원문 3721행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L3721) · `lemma-bound-geometric-genus-curve` · 수정본 3193행

밑변환으로 얻는 H⁰와 H¹의 두 등식을 함께 사용한다.

수정 전:
```tex
H^0(C_t,\mathcal{O}_{C_t})=\overline{k} \quad\text{and}\quad \dim_{\overline{k}}H^1(C_t,\mathcal{O}_{C_t})= \dim_\kappa H^1(C,\mathcal{O}_C)
```

수정 후:
```tex
H^0(C_t,\mathcal{O}_{C_t})=\overline{k} \quad\text{그리고}\quad \dim_{\overline{k}}H^1(C_t,\mathcal{O}_{C_t})= \dim_\kappa H^1(C,\mathcal{O}_C)
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-004

[공식 원문 5047행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L5047) · `lemma-genus-in-nodal-family-of-curves` · 수정본 4387행

유도 직상의 올에 대한 코호몰로지 등식의 지표 범위이다.

수정 전:
```tex
H^i(P\otimes_{\mathcal{O}_S}^{\mathbf{L}}\kappa(s))= H^i(X_s,\mathcal{O}_{X_s}) \text{ for }i\geq1
```

수정 후:
```tex
H^i(P\otimes_{\mathcal{O}_S}^{\mathbf{L}}\kappa(s))= H^i(X_s,\mathcal{O}_{X_s}) \quad\text{(모든 }i\geq1\text{에 대하여)}
```

등식이 i≥1인 각 정수에 대하여 성립한다는 원문의 범위를 모든 i≥1에 대하여로 명시한다. 문장 끝 이다와 자연스럽게 이어지도록 이 범위를 괄호 속 독자용 문구로 표시한다.

전거: 연습문제 1.3의 항목 i), 인쇄 7쪽 / PDF 11쪽.

대안 비교: 어떤은 존재 양화로 바뀌므로 부적절하다. i=1로 좁히면 바로 다음 문장의 별도 소멸 논증을 진술에 합쳐 버린다.

근거의 한계: 전칭 범위를 표현하는 한국어 구문만 뒷받침한다. 지표의 범위는 공식 원문의 i≥1을 그대로 보존한다.

## KO-CURVES-L10N-005

[공식 원문 5263행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L5263) · `lemma-etale-local-structure-nodal-family` · 수정본 4582행

T₁과 T₂라는 두 좌표 원소의 정의를 함께 제시한다.

수정 전:
```tex
T_1=(\alpha+t\beta)U+((1-t)\beta+\gamma)V \quad\text{and}\quad T_2= \frac{(\alpha+(1-t)\beta)U+(t\beta+\gamma)V} {\alpha+\beta+\gamma}
```

수정 후:
```tex
T_1=(\alpha+t\beta)U+((1-t)\beta+\gamma)V \quad\text{그리고}\quad T_2= \frac{(\alpha+(1-t)\beta)U+(t\beta+\gamma)V} {\alpha+\beta+\gamma}
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-006

[공식 원문 5663행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L5663) · `lemma-global-generation` · 수정본 4940행

같은 증명에서 사용하는 두 가환 도표를 함께 제시한다.

수정 전:
```tex
\vcenter{ \xymatrix{ 0 \ar[r] & \mathcal{I}\mathcal{L} \ar[r] \ar[d] & \mathcal{L} \ar[r] \ar[d] & \mathcal{L}/\mathcal{I}\mathcal{L} \ar[r] \ar[d] & 0 \\ 0 \ar[r] & \mathcal{I}'\mathcal{L}|_Y \ar[r] & \mathcal{L}|_Y \ar[r] & \mathcal{L}|_Y/\mathcal{I}'\mathcal{L}|_Y \ar[r] & 0 } } \quad\text{and}\quad \vcenter{ \xymatrix{ \mathcal{I}\mathcal{L} \ar[r]_\varphi \ar[d] & \omega_X \\ \mathcal{I}'\mathcal{L}|_Y \ar[r]^{\varphi''} & \omega_Y \ar[u] } }
```

수정 후:
```tex
\vcenter{ \xymatrix{ 0 \ar[r] & \mathcal{I}\mathcal{L} \ar[r] \ar[d] & \mathcal{L} \ar[r] \ar[d] & \mathcal{L}/\mathcal{I}\mathcal{L} \ar[r] \ar[d] & 0 \\ 0 \ar[r] & \mathcal{I}'\mathcal{L}|_Y \ar[r] & \mathcal{L}|_Y \ar[r] & \mathcal{L}|_Y/\mathcal{I}'\mathcal{L}|_Y \ar[r] & 0 } } \quad\text{그리고}\quad \vcenter{ \xymatrix{ \mathcal{I}\mathcal{L} \ar[r]_\varphi \ar[d] & \omega_X \\ \mathcal{I}'\mathcal{L}|_Y \ar[r]^{\varphi''} & \omega_Y \ar[u] } }
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-007

[공식 원문 5746행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L5746) · `example-rational-tail` · 수정본 5012행

유리 꼬리 수축의 0차 및 1차 직상에 대한 두 성질이다.

수정 전:
```tex
c_*\mathcal{O}_X=\mathcal{O}_{X'} \quad\text{and}\quad R^1c_*\mathcal{O}_X=0
```

수정 후:
```tex
c_*\mathcal{O}_X=\mathcal{O}_{X'} \quad\text{그리고}\quad R^1c_*\mathcal{O}_X=0
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-008

[공식 원문 5911행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L5911) · `lemma-no-rational-tail-semiample-genus-geq-2` · 수정본 5165행

전역생성 논증에서 동시에 필요한 두 부등식이다.

수정 전:
```tex
\deg(\omega_X^{\otimes m})>-2\chi(\mathcal{O}_X) \quad\text{and}\quad \deg(\omega_X^{\otimes m})+\chi(\mathcal{O}_X)> \dim_kH^1(X,\mathcal{O}_X).
```

수정 후:
```tex
\deg(\omega_X^{\otimes m})>-2\chi(\mathcal{O}_X) \quad\text{그리고}\quad \deg(\omega_X^{\otimes m})+\chi(\mathcal{O}_X)> \dim_kH^1(X,\mathcal{O}_X).
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-009

[공식 원문 6023행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L6023) · `example-rational-bridge` · 수정본 5270행

교점의 개수에 따라 갈리는 두 완비 국소환의 선택 관계이다.

수정 전:
```tex
\mathcal{O}_{Y,y}^\wedge\cong k'[[s,t]]/(st) \quad\text{or}\quad \mathcal{O}_{Y,y}^\wedge\cong \{f\in k''[[s]]:f(0)\in k'\}
```

수정 후:
```tex
\mathcal{O}_{Y,y}^\wedge\cong k'[[s,t]]/(st) \quad\text{또는}\quad \mathcal{O}_{Y,y}^\wedge\cong \{f\in k''[[s]]:f(0)\in k'\}
```

두 가지 가능한 완비 국소환 중 해당하는 경우를 제시한다. 또는은 한국어 대수학 문맥에서 실제 사용되는 선택 접속사이며 앞 문장의 2점 또는 1점 구분과 호응한다.

전거: 기약원의 정의, 인쇄 32쪽 / PDF 36쪽.

대안 비교: 그리고로 바꾸면 두 동형을 동시에 주장하는 것으로 읽힐 수 있다.

근거의 한계: 선택 접속사의 용례만 뒷받침한다. 두 완비 국소환의 분류는 공식 원문이 수학적 근거이다.

## KO-CURVES-L10N-010

[공식 원문 6057행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L6057) · `example-rational-bridge` · 수정본 5300행

유리 다리 수축의 0차 및 1차 직상에 대한 두 성질이다.

수정 전:
```tex
c_*\mathcal{O}_X=\mathcal{O}_Y \quad\text{and}\quad R^1c_*\mathcal{O}_X=0
```

수정 후:
```tex
c_*\mathcal{O}_X=\mathcal{O}_Y \quad\text{그리고}\quad R^1c_*\mathcal{O}_X=0
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-011

[공식 원문 6481행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L6481) · `lemma-characterize-contraction-to-stable` · 수정본 5692행

안정 곡선으로의 수축의 올에 대한 두 코호몰로지 등식이다.

수정 전:
```tex
H^1(X_y,\mathcal{O}_{X_y})=0 \quad\text{and}\quad H^0(X_y,\mathcal{O}_{X_y})=\kappa(y)
```

수정 후:
```tex
H^1(X_y,\mathcal{O}_{X_y})=0 \quad\text{그리고}\quad H^0(X_y,\mathcal{O}_{X_y})=\kappa(y)
```

두 식 또는 두 도표를 함께 제시하는 접속사이다. 실제 대학원 수학 문헌에서 그리고로 병렬 진술을 연결하는 용례를 확인했다. 명제의 동시 성립을 보존한다.

전거: 명제 1.1, 그리고 뒤의 두 항목, 인쇄 8쪽 / PDF 12쪽.

대안 비교: 또는은 선택 관계로 바뀌므로 쓰지 않는다. 원문에 없는 인과 관계도 덧붙이지 않는다.

근거의 한계: 논리적 접속과 성인 수학 문체의 근거이다. 곡선 이론의 전문용어를 검증한 근거는 아니다.

## KO-CURVES-L10N-012

[공식 원문 6708행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L6708) · `lemma-nodal-vector-fields` · 수정본 5890행

정규화의 예외점 집합 S의 모든 점을 고정하는 유도라는 조건이다.

수정 전:
```tex
\text{Der}_k(\mathcal{O}_X,\mathcal{O}_X)= \{D'\in\text{Der}_k(\mathcal{O}_{X^\nu},\mathcal{O}_{X^\nu})\mid D'\text{ fixes every }x^\nu\in S\}
```

수정 후:
```tex
\text{Der}_k(\mathcal{O}_X,\mathcal{O}_X)= \{D'\in\text{Der}_k(\mathcal{O}_{X^\nu},\mathcal{O}_{X^\nu})\mid D'\text{가 모든 }x^\nu\in S\text{를 고정한다}\}
```

원문의 fixes every를 모든 … 를 고정한다로 옮긴다. 해당 증명은 D(u)∈(u), D(v)∈(v)를 통해 유도가 두 점의 아이디얼을 보존함을 설명한다. 기존 한국어 증명의 고정한다와도 일치한다. 원문에 없는 D′(x)=x 같은 등식을 추가하지 않는다.

전거: 명제 1.9, 원점을 고정하는 자기동형사상, 인쇄 82쪽 / PDF 86쪽.

대안 비교: 점을 자기 자신으로 보낸다는 함수식이나 모든 점에서 영이라는 별도 조건으로 다시 쓰지 않는다. 미분 작용과 보통의 점 사상을 혼동할 수 있기 때문이다.

근거의 한계: 전거는 고정하다라는 수학적 동사의 실제 용례를 뒷받침하지만 자기동형사상에 관한 문장이다. 유도에 이 동사를 적용하는 한국어 전문 용례까지 확인한 것은 아니다. 그 적용은 공식 원문과 이 보조정리의 증명에 근거한 잠정적 판단으로 남긴다.

## 검증 및 이어질 작업

12개 수식의 독자용 문구만 바뀌었다. 수학 기호의 순서, 모든 식별자와 참조, 환경 순서는 그대로이다. 수정의 역변환은 이전 작업본과 기존 공개판의 바이트를 각각 정확히 복원한다. 남아 있던 12개 영어 문구의 목록은 모두 처리되었다.

현재는 후속 공개판에 통합하기 위한 수정본이다. 기존 공개 PDF를 새로 만들었다고 주장하지 않는다. 공개판과 같은 의존성과 글꼴로 단독 장을 빌드했으며, 수정 수식이 있는 12개 페이지(8, 15, 36, 49, 51, 55, 56, 57, 58, 59, 63, 65쪽)를 실제로 확인했다. 수정된 수식은 읽을 수 있고 잘림이나 겹침이 없다. 총 67쪽 전부를 새로 시각 검토했다는 뜻은 아니다.

이 단독 빌드에는 다른 장의 보조파일이 없으므로 외부 참조에 물음표가 남는다. 장 내부 참조는 모두 연결된다. 이번 12개 문구 밖의 긴 줄에 관한 overfull hbox 경고 2개와 제58쪽 머리말의 좁은 간격도 숨기지 않는다. 따라서 이 내부 점검 PDF를 완성된 누적 공개판으로 배포하지 않는다. [검사 기록](KO-CURVES_LOCALIZATION_VISUAL_REVIEW.json)에 실제 PDF와 이미지의 해시, 확인 범위와 한계를 남겼다. 다음 단계는 검증된 한국어 수정들을 누적판에 통합하고 그 실제 결과를 검증하는 것이다.
