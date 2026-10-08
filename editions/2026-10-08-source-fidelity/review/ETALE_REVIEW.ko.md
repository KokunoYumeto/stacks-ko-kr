# 에탈 코호몰로지 번역 수정의 근거

공식 영어 원문을 바꾸지 않고 한국어 번역을 바로잡은 65개 문맥과 382개 선택을 찾아볼 수 있다. 각 항목은 원문, 이전 번역, 수정 번역과 선택 이유를 나란히 보존한다. 원문에 대한 새로운 정리나 증명의 추가 목록이 아니다.

이전에 대조한 기록을 이번 누적판에 통합한 것이며, 이 장의 모든 산문과 모든 전문용어가 독립적인 한국어 학술 문헌으로 검증되었다는 뜻은 아니다. 외부 용례가 없는 경우의 잠정 판단과 검토가 유익한 항목을 숨기지 않는다. 인간 전문가의 검토는 환영하지만 이미 근거를 확인한 번역 수정을 보류하는 조건으로 삼지 않는다.

[현재 편집 가능한 장](../src/etale-cohomology.tex) · [65개 문맥의 기계 판독 기록](ETALE_REPAIRS.json) · [382개 선택의 기계 판독 기록](ETALE_CHOICES.json)

기준 원문: Stacks Project 공식 커밋 `a04446e57ec1fbc252a871afcec7752fb2807b14`. 최초 번역: OpenAI Codex — GPT-5.6 Sol, Ultra effort. 이 검토 색인의 편집과 기존 기록의 통합: OpenAI Codex — GPT-6 Astra, Ultra effort. 기존 기록의 판단을 새 인간 검수로 표시하지 않는다.

## 수정 문맥 찾기

- [lemma-annihilated-by-degree](etale/ko-etale-prose-001.md): 국소 자유 조건, 동치류, 소멸, 외승, 절단, 부호 지표, 곡면 및 고유성의 뜻을 문장 전체에서 복원한다. class를 수업, free를 무료, power를 전력, map을 지도로 옮긴 오역은 수학적 내용을 훼손했다. 공식 원문의 수학적 주장이나 미해결 여부를 현대의 주장으로 바꾸지 않는다.
- [remark-natural-proof](etale/ko-etale-prose-002.md): excise는 이 문맥에서 절제를 뜻한다. 소비세 납부가 아니며, X와 그 콤팩트화 사이의 방향과 앞의 따름정리에 대한 지시를 복원한다. 원문이 아직 전개하지 않았다고 말한 이론을 새로 추가하지 않는다.
- [lemma-monogenic-one](etale/ko-etale-prose-003.md): 한 원소로 생성되는 확대, 군 스킴의 원점, A-값 점, 모든 올에서의 쌍별 구별, 닫힌 몰입, 차수와 유한 평탄성을 복원한다. 공사·학위·출처·지도 등의 일상어 오역을 문장 단위로 고친다. equation-ses의 완전열은 수식 그대로 두고 A 위의 군 스킴이라는 수식어의 문법적 연결을 회복한다.
- [lemma-locally-constant-on-connected](etale/ko-etale-prose-004.md): 프로유한은 유한과 다르다. 군의 위상 조건을 되살리고, 범주 동치가 곱을 보존하여 덧셈 구조를 옮긴다는 논증을 온전한 한국어 문장으로 다시 옮긴다. products와 addition을 상품과 추가 항목처럼 해석하지 않는다.
- [lemma-locally-constant-on-connected-geom-unibranch](etale/ko-etale-prose-005.md): 보편 위상동형사상과 동형사상을 구별하고, 연속 전사·일반점·줄기·자명한 관성 작용·인수분해의 흐름을 복원한다. finite module은 이 문맥에서 유한 생성 가군이며 바탕 집합의 유한성과 다르다. 원문이 N_i를 도입하고 곧 H_i를 쓰는 불일치는 원문 충실성 때문에 그대로 두고 아래에서 분리해 지적한다.
- [remark-functorial-locally-constant-on-connected](etale/ko-etale-prose-006.md): 연속 준동형을 동형사상으로 강화한 오역을 고친다. 당김과 호환되는 대상은 보조정리 자체가 아니라 그 범주 동치들이다. 화살표 방향, 당김 기호와 도식은 보존한다.
- [lemma-connected-ctf-locally-constant](etale/ko-etale-prose-007.md): 복합체의 존재를 완전한 조건문으로 연결하고, 유도범주에서 동형이 아닌 경우 교집합이 비어 있다는 함의 방향을 복원한다. 열린 사상에서 서로소 열린 피복을 얻고 연결성을 쓰는 논증을 유지한다. perfect complex는 새로운 완전성 가정이 아니라 원문의 전문 용어이며 영어를 함께 적어 exact complex와의 혼동을 줄인다.
- [section-computation](etale/ko-etale-prose-008.md): 표준 열린집합, 고차 코호몰로지, 비자명한 피복, 분기 가능성, 사영 콤팩트화, 자유 작용과 원시근을 포함하는 절 전체를 다시 옮긴다. 기존 번역의 파급효과·무료·어떤 사람들에게는 등의 다의어 오역을 제거한다. canonical과 비표준적인 두 동일시의 구별, 독자에게 맡긴 확인, 소멸 증명의 유보를 보존한다.
- [theorem-sheafification](etale/ko-etale-prose-009.md): 유향 여극한·전층 사상·함자적 동형의 조건을 복원한다. functorial을 함수라고 바꾸지 않는다. 마지막 원문은 자연사상 자체를 왼쪽 수반이라 부르는 부정확한 문장이다. 이를 조용히 층화 함자에 관한 정정문으로 바꾸지 않고 원문과 별도 논평을 구별한다.
- [lemma-stalk-gives-point](etale/ko-etale-prose-010.md): 기하적 올, 사이트의 점, 줄기 함자, 유한 극한의 보존 및 피복의 전사성 사이의 논증을 완전한 문장으로 연결한다. 분리된 합집합 대신 서로소 합, 싱글톤 대신 한 원소 집합으로 뜻을 명확히 한다. 두 줄기의 같은 여극한이라는 결론과 모든 참조를 보존한다.
- [lemma-zero-over-image](etale/ko-etale-prose-011.md): 절단이 영인 가장 큰 열린집합을 정의하는 제한조건과 층 조건의 사용을 복원한다. 가장 큰 모든 열린집합이라는 잘못된 읽기를 막는다. (3)의 가정·결론 방향과 에탈 근방의 존재를 되살리고, 이어지는 줄기의 동형류에 관한 문장도 함께 고친다.
- [lemma-exact](etale/ko-etale-prose-012.md): degree를 각도, exact를 일상적인 정확함으로 옮긴 진술을 복합체의 차수와 완전성으로 복원한다. 충분히 읽을 수 있는 증명은 다시 쓰지 않는다. 원문의 (-1)^p 부호, n/eta 표기 및 빈 S의 처리 문제는 번역 단계에서 수정하지 않는다.
- [theorem-topological-invariance](etale/ko-etale-prose-013.md): 정수적 사상·보편 위상동형사상·충만충실성·본질적 전사성·아핀으로의 귀착·붙임·실효적 하강을 전체 논증에 맞게 복원한다. 빠진 성질 (A)의 이름과 코사이클 조건도 되살린다. 두 증명에서 반복되는 귀착 부분을 임의로 줄이지 않고 모두 옮긴다. 마지막 원문이 생략한 세부 사항을 새 증명으로 채우지 않는다.
- [lemma-glue-etale-sheaf-section](etale/ko-etale-prose-014.md): 절단을 가진 사상에 대한 하강이다. section을 책의 절로, sending을 배상으로 옮기지 않는다. 당김의 함자성과 준역함자를 복원한다.
- [lemma-glue-etale-sheaf-integral-surjective](etale/ko-etale-prose-015.md): 정수적 사상이라는 가정, 두 밀어내기 사상으로 만든 균등화자와 준역, 기하점에서의 확인 및 밑변환과의 교환을 복원한다. commute는 통근이 아니다. 원문의 any collection 표현과 finite라는 참조는 원문대로 남기고 임의로 강화·수정하지 않는다.
- [lemma-glue-etale-sheaf-proper-surjective](etale/ko-etale-prose-016.md): 고유 사상의 경우 적용할 보조정리만 교체하는 원문 논리를 명료하게 옮긴다. 원래 수학적 결론이나 참조에는 변화가 없다. 호소라는 어색한 표현을 적용으로 바꾼 언어적 수선이다.
- [lemma-glue-etale-sheaf-check-after-base-change](etale/ko-etale-prose-017.md): 전사 정수적/고유 사상의 양자택일과 두 밑변환 범주의 동치라는 가정을 함께 보존한다. 적분·정역 가정으로 바꾸지 않는다.
- [lemma-glue-etale-sheaf-fppf-cover](etale/ko-etale-prose-018.md): 평면적이라는 flat의 오역을 평탄으로 고치고, 국소 유한 표시 조건과 두 밑변환 각각에서 확인하는 귀착을 되살린다. 아핀을 친하다로 옮기지 않는다.
- [lemma-glue-etale-sheaf-fppf](etale/ko-etale-prose-019.md): 피복의 서로소 합 사상에 앞 보조정리를 적용하는 문장을 복원한다. formal argument를 공식적인 인수로 직역하지 않고 형식적 논증으로 옮긴다.
- [section-glueing-etale](etale/ko-etale-prose-020.md): 도입부·정의 전체: 사라진 ph/fppf 결과를 복원하고, 공역이 고정된 모음·코사이클 조건·유효성의 필요충분조건을 연결된 문장으로 번역한다. 내림차순은 하강 이론이 아니다. commute를 출퇴근으로 옮기지 않는다.
- [lemma-glue-etale-sheaf-modification](etale/ko-etale-prose-021.md): 고유 사상과 닫힌 몰입의 조건, 2-올곱의 대상, 준역 구성, 닫힌 부분 안팎의 줄기 계산을 모두 복원한다. set은 집합이라는 명사가 아니라 놓자는 동사이고 identification은 신분증이 아니다.
- [lemma-h-descent-etale-sheaves](etale/ko-etale-prose-022.md): 올 범주와 밑 사이트의 관계 및 세 조건을 확인하는 논증을 복원한다. 유한 표시는 유한 표현이 아니며, 네 사상 조건과 Y의 아핀 조건을 빠짐없이 보존한다.
- [section-blow-up-square](etale/ko-etale-prose-023.md): 제목과 도입부의 blow up은 사각형을 날려 버리라는 명령이 아니다. 공식 정의와 같은 한국어 판본의 평탄성 장을 함께 읽고 블로업 사각형으로 통일한다.
- [lemma-blow-up-square-cohomological-descent](etale/ko-etale-prose-024.md): 유한형 준연접 아이디얼, 아래로 유계인 단사 층 복합체, 수반, 완전성, 유사동형사상 및 줄기 계산을 완전한 증명으로 복원한다. 단순한 준동형사상과 유사동형사상의 혼동을 피한다.
- [lemma-blow-up-square-etale-cohomology](etale/ko-etale-prose-025.md): 명제의 조건과 긴 완전열 및 두 증명을 모두 복원한다. 둘째 증명에서 ph 층화가 쌍대 카르테시안 그림이라는 단계와 적용하는 사이트를 빠뜨리지 않는다. 첫째 증명의 깨진 괄호는 한국어 문장 수선이다.
- [lemma-blow-up-square-equivalence](etale/ko-etale-prose-026.md): 두 차례 열거된 대상·사상·양립 조건과 존재 결론, 수반 사상 및 삼각형의 사상 논증을 모두 복원한다. 인접 항목은 수반을 뜻하지 않는다. 공식 원문의 여러 수학적 이상은 별도로 기록하고 고치지 않는다.
- [section-blow-up-h](etale/ko-etale-prose-027.md): 거의 블로업은 폭발할 뻔했다는 뜻이 아니라 네 조건으로 정의된 개념이다. 국소 주아이디얼, 지지, 고유성·유한 표시, 충만충실성과 본질적 상을 각각 복원한다.
- [lemma-blow-up-square-h](etale/ko-etale-prose-028.md): 본질적 상에 속한다는 가정과 지정된 사상들의 유사동형 조건을 연결한다. 층화된 밀어붙임 그림과 단사성에 기초한 짧은 증명을 유지한다.
- [proposition-check-h](etale/ko-etale-prose-029.md): X가 아핀인 모든 거의 블로업 사각형에 대한 필요충분조건이다. 범위·양화사·양방향을 보존하고 깨진 한국어 논리 연결을 고친다.
- [lemma-refine-check-h](etale/ko-etale-prose-030.md): 두 생성자 예까지 포함한 모든 지정 사각형에 대한 필요충분조건을 복원한다. 앞 명제에만 명시된 아핀 조건을 여기 새 가정으로 보태지 않는다.
- [section-cohomology-O-h](etale/ko-etale-prose-031.md): 빠진 환 달린 사이트 조건을 복원하고, Frobenius 계의 여극한을 환의 층 범주에서 취한다는 정의를 명료화한다. set을 집합으로 잘못 읽지 않는다.
- [lemma-h-sheaf-colim-F](etale/ko-etale-prose-032.md): 아핀을 유사하다로 옮긴 부분, 고차 코호몰로지 소멸의 이유, 두 예 각각에서 짧은 완전열로 귀착하는 논증을 복원한다.
- [proposition-h-cohomology-structure-sheaf](etale/ko-etale-prose-033.md): 준콤팩트·준분리 조건과 Frobenius 여극한, 두 사이트 사이의 유도 직접상 논증을 복원한다. for some K는 어떤 사람들에게가 아니라 존재하는 대상 K에 대한 말이다.
- [section-introduction](etale/ko-etale-prose-034.md): 에탈 위상 자체와 그 위상에서 아벨 층의 코호몰로지를 구별하고, 원래 강의와 강의록 작성자의 귀속을 그대로 유지한다.
- [section-skip](etale/ko-etale-prose-035.md): 사라진 성질 (A), 사상/정역 혼동, lower shriek의 비명 오역, 장절 안내의 깨진 연결을 고친다. 건너뛰어도 되는 범위를 원문과 동일하게 둔다.
- [section-prologue](etale/ko-etale-prose-036.md): 양의 표수·사영성·복소점·고차 코호몰로지 소멸과 그 이유를 복원한다. 두 식 안의 잘못된 한국어 조사만 고치고 수학 기호는 보존한다.
- [section-etale-topology](etale/ko-etale-prose-037.md): 유한 사상의 조건과 열린 상에 대한 빠진 결론을 되살린다. 피복의 공동 전사성, 제한 사상의 함자성, 모든 피복의 동등자 공리를 문장으로 정확히 연결한다.
- [section-feats](etale/ko-etale-prose-038.md): 유한체 계수, 꼬임 계수와 정수 계수의 차이, 2차원 구면과의 위상동형을 복원한다. 원문의 등식과 범위는 유지한다.
- [section-nontorsion](etale/ko-etale-prose-039.md): 계의 지표 n, 극한 방향, 층들의 양립 조건을 완전한 한국어 문장으로 재구성한다. 비꼬임을 꼬임없음이라는 더 강한 일반 가정으로 바꾸지 않는다.
- [section-sheaf-theory](etale/ko-etale-prose-040.md): 사이트 위의 가군·코호몰로지가 사이트 자체의 소유 관계처럼 읽히던 문장을 고친다. 이 절의 설명 범위를 확대하지 않는다.
- [section-presheaves](etale/ko-etale-prose-041.md): 전층의 반변 함자 정의, 절단과 제한, 합성·항등 조건, 작은 범주 관례, 표현 가능성과 요네다 전단사를 빠짐없이 복원한다.
- [section-sites](etale/ko-etale-prose-042.md): 고정 공역을 분명히 하고 세분, 국소성, 기저 변환, 크기 관례와 위상공간의 예를 복원한다. 각주와 양화사도 유지한다.
- [section-sheaves](etale/ko-etale-prose-043.md): 모든 피복에 대한 단사성·동등자 조건을 복원하고, 빈 곱·끝 대상·한 원소라는 누락된 내용을 되살린다. 충만 부분범주라는 뜻도 분명하게 한다.
- [section-G-sets](etale/ko-etale-prose-044.md): 군 작용·반변성·준역함자·궤도 분해·고정점 계산을 전체 논증으로 복원한다. 번역, 제품, 역수 등 다른 뜻으로 바뀐 수학 용어를 고친다.
- [section-sheafification](etale/ko-etale-prose-045.md): 층화 정리 앞의 정의와 피복 사상의 독립성 증명을 복원한다. 이미 수정된 정리와 뒤의 문단은 바이트 그대로 보존한다.
- [section-cohomology](etale/ko-etale-prose-046.md): 충분한 단사 대상, 절단 함자의 오른쪽 유도, 단사 분해와 왼쪽 완전성의 역할을 모두 복원한다. 참조 장 이름도 더 이상 분사나 사이트의 가군으로 오해되지 않게 한다.
- [section-fpqc](etale/ko-etale-prose-047.md): 평탄성과 공동 전사성·준콤팩트 조건, 집합론적 제약, 층 조건의 두 판정, 미분 반례와 덧셈군 예를 전부 복원한다. 사라진 조건 (a)도 되살린다.
- [section-fpqc-descent](etale/ko-etale-prose-048.md): 충실 평탄 하강의 전체 논증을 복원한다. 하강 데이터와 유효성의 존재 조건, 가환그림, 양의 차수에서의 완전성, 세 단계의 밑변환 논증을 구분하여 옮긴다.
- [section-quasi-coherent](etale/ko-etale-prose-049.md): 환이 주어진 사이트를 고리 모양의 사이트로 옮긴 오역을 제거한다. 모든 대상에서의 피복 존재, 자유 가군 사상의 여핵, 네 가정, 큰 사이트와 작은 사이트의 구분을 전부 되살린다.
- [example-additive-group-sheaf](etale/ko-etale-prose-050.md): 이 복원 작업의 이전 배치가 Groupoids를 군대상으로 잘못 옮겼다. 군대상과 준군은 다른 개념이다. 실제 한국어 참조 장 제목 준군 스킴을 확인하여 고친다. 이 오류는 공개 번역자에게 귀속하지 않는다.
- [section-cech-cohomology](etale/ko-etale-prose-051.md): 완전 함자가 범주와 동일하다는 오역, 자유 군을 무료 군으로 옮긴 오역, 망각 함자의 건망증이라는 오역을 고친다. 각 차수의 완전열에서 유도 함자 비교까지의 논증을 모두 복원한다.
- [section-cech-ss](etale/ko-etale-prose-052.md): 단사 대상과 단사 사상의 차이, 이중 복합체의 행과 열, 양의 차수에서의 완전성, 두 페이지 사이의 논리 연결을 복원한다. 체코라는 나라 이름으로 번역된 Čech 제목도 바로잡는다.
- [section-big-small](etale/ko-etale-prose-053.md): 다섯 위상에 해당하는 사상 조건을 정확히 대응시키고, 사이트의 크기·부분 우주·닫힘 성질·세분 조건을 논리적인 문장으로 복원한다. 잘못 분리된 제목과 종교적인 추기경이라는 오역도 고친다.
- [section-etale-topos](etale/ko-etale-prose-054.md): 집합의 층들의 범주라는 정의, 작은 토포스와 큰 토포스의 선택 의존성 차이, 아핀 부분범주 사이의 동치 및 준역함자에 의한 피복 보존을 복원한다.
- [section-cohomology-quasi-coherent](etale/ko-etale-prose-055.md): 아핀·평탄·코사이클의 오역과 생략된 일반성, 세분 방향, 국소 소멸의 양화, 귀납 증명 및 일반 경우의 생략 범위를 문맥 전체에서 복원한다.
- [section-examples-sheaves](etale/ko-etale-prose-056.md): 세 층의 정의·표현 가능성·상수층의 두 위상에 대한 층화 및 구조층을 전체 문맥에서 복원한다. 준군 스킴이라는 실제 참조 장 제목도 일치시킨다.
- [section-picard-groups](etale/ko-etale-prose-057.md): 정식 ID라는 오역을 표준적인 동일시로 고치고, 가역 가군·준연접 가군의 관계와 사이트의 구조층을 정확히 설명한다.
- [section-etale-morphism](etale/ko-etale-prose-058.md): 매끄러움의 여러 기저에 대한 조건, 계수와 자유 가군, 축소성과 기약성의 차이, 표준 에탈의 인수분해 증명 및 국소화 조건을 복원한다.
- [section-etale-covering](etale/ko-etale-prose-059.md): 평탄성·준콤팩트성 증명, 큰 사이트와 작은 사이트의 대상 조건, 제한 함자의 완전성과 단사 대상 보존을 정확히 연결한다.
- [section-kummer](etale/ko-etale-prose-060.md): 두 위상의 쿠머 완전열, 두 반복 증명, 가역층과 자명화의 쌍, 동형류의 군, 체흐와 토르서의 두 구성 및 다섯 검증 사항을 모두 복원한다.
- [section-stalks](etale/ko-etale-prose-061.md): 기하점, 근방과 줄기의 정의, 두 보조정리의 전체 증명, 줄기 사상의 방향을 복원한다. 이미 수정한 점을 주는 함자의 보조정리와 증명은 바이트 단위로 그대로 보존한다.
- [lemma-stalk-exact](etale/ko-etale-prose-062.md): 줄기 함자의 완전성, 줄기에 의한 단사·전사·완전성 판정, 큰 사이트의 점, 모든 작은 에탈 토포스의 점을 기하점으로 표현하는 전체 증명을 복원한다.
- [lemma-points-small-etale-site](etale/ko-etale-prose-063.md): 앞선 로컬 초안이 U→S를 에탈 사이트의 사상이라고 썼으나 여기서는 그 사이트의 대상이다. 이는 공개 번역에서 온 오류가 아니라 이번 복원 작업에서 만든 표현을 고친 것이다.
- [section-points-topologies](etale/ko-etale-prose-064.md): 점의 존재와 일부 점의 명시적 구성, 보수적 족이 되지 않는다는 부정, 국소 대수의 분할 조건과 역방향을 모두 복원한다.
- [section-support](etale/ko-etale-prose-065.md): 지지집합이 지원으로 흩어진 제목과 문장, 층과 절단의 서로 다른 정의, 덧셈의 합집합 조건, 상들의 합집합 및 단위원 절단 논증을 복원한다.


## 전거 기록

아래 기록에는 실제 용례, 출처 링크 및 적용 범위가 포함된다. 사전의 한 단어가 해당 문장 전체의 정당성을 자동으로 입증한다고 해석하지 않는다.

- [KO-ETALE_BATCH11_CONSULTED_CANON.json](KO-ETALE_BATCH11_CONSULTED_CANON.json)
- [KO-ETALE_BATCH12_CONSULTED_CANON.json](KO-ETALE_BATCH12_CONSULTED_CANON.json)
- [KO-ETALE_BATCH14_CONSULTED_CANON.json](KO-ETALE_BATCH14_CONSULTED_CANON.json)
- [KO-ETALE_BATCH16_CONSULTED_CANON.json](KO-ETALE_BATCH16_CONSULTED_CANON.json)
- [KO-ETALE_BATCH18_CONSULTED_CANON.json](KO-ETALE_BATCH18_CONSULTED_CANON.json)
- [KO-ETALE_BATCH19_CONSULTED_CANON.json](KO-ETALE_BATCH19_CONSULTED_CANON.json)
- [KO-ETALE_BATCH21_CONSULTED_CANON.json](KO-ETALE_BATCH21_CONSULTED_CANON.json)
- [KO-ETALE_BATCH9_CONSULTED_CANON.json](KO-ETALE_BATCH9_CONSULTED_CANON.json)
- [KO-ETALE_CONSULTED_CANON.json](KO-ETALE_CONSULTED_CANON.json)
