<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=16324F&height=200&section=header&text=HIPPIE&fontSize=65&fontColor=ffffff" width="100%" alt="HIPPIE"/>
</div>

<div align="center">

**MRI 기반 알츠하이머병 진단 보조 시스템**

MRI-Based Alzheimer's Disease Diagnostic Support System

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white) ![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white) ![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white) ![XGBoost](https://img.shields.io/badge/XGBoost-16324F?style=flat-square)

[Features](#-key-features) · [Architecture](#-system-architecture) · [Pipeline](#-mri-processing-pipeline) · [ERD](#-erd) · [API](#-api-specification) · [Results](#-model--results) · [Contribution](#-team--contribution) · [Quick Start](#-quick-start)

</div>

> 본 저장소는 공동 개발 프로젝트를 Fork하여 전체 시스템과 개인 개발 기여 내용을 정리한 포트폴리오용 저장소입니다.
>
> [Original Repository](https://github.com/euntmddus/2025_HIPPIE_Memora)

## 📋 Project Overview

뇌 MRI 영상의 해마 영역을 자동으로 분할하고 정량적 특징을 추출하여 알츠하이머병 가능성을 분석하는 진단 보조 프로토타입입니다.

MRI 업로드부터 AI 분석, 2D·3D 시각화, 검사 결과 저장 및 조회까지 하나의 웹 환경으로 통합했습니다.

| 항목 | 내용 |
| :--- | :--- |
| 프로젝트명 | HIPPIE — Memora System |
| 개발 기간 | 2025.08.26 ~ 2025.12.09 (약 3개월) |
| 개발 인원 | 6인 |
| 프로젝트 유형 | 전공 팀 프로젝트 |
| 담당 역할 | QA, PL, Backend & System Integration |

## 🛠️ Tech Stack

### Web & Backend Stack

| Category | Technologies | Usage |
| :--- | :--- | :--- |
| Backend | Python, FastAPI, Pydantic | REST API 및 요청·응답 데이터 처리 |
| Database | MySQL, PyMySQL | 환자·검사별 분석 결과 저장 및 조회 |
| Frontend | HTML, CSS, JavaScript | 웹 인터페이스 및 API 연동 |
| Visualization | Canvas API, Plotly, pako | 2D MRI 및 3D 해마 시각화 연동 |
| Infrastructure | Docker, Linux, WSL | 외부 의료영상 분석 모델 실행 연동 |
| Communication | REST API, JSON, Base64 | 분석 결과 및 영상 데이터 전달 |
| Collaboration | Git, GitHub | 소스코드 및 협업 관리 |

### Project AI & Medical Imaging Stack

| Category | Technologies |
| :--- | :--- |
| Image Conversion | dcm2niix |
| Medical Image Processing | SimpleITK, ANTsPy, NiBabel, Nilearn |
| Segmentation | HippMapp3r |
| Feature Extraction | NumPy, SciPy, Pandas |
| Classification | XGBoost, scikit-learn |
| 3D Mesh Generation | scikit-image, Marching Cubes |
| Dataset | ADNI |

## 🎬 Key Features

### 01. 환자 선택 및 MRI 업로드

환자별 검사 이력을 조회하고 NIfTI 또는 DICOM ZIP 파일을 업로드합니다.

**MRI 업로드 전**

<img src="./readme_assets/patient-management.webp.png" alt="MRI 업로드 전" width="100%"/>

**MRI 업로드 후**

<img src="./readme_assets/patient-management_up.webp.png" alt="MRI 업로드 후" width="100%"/>

| 화면 영역 | 주요 기능 |
| :--- | :--- |
| 좌측 | 환자 목록 및 환자 선택 |
| 중앙 | 2D·3D MRI 시각화 |
| 우측 | 환자 정보, CN/AD 분류 결과, 해마 부피 및 ICV 보정 지표, 상세 소견, 검사 이력 |
| 하단 | 업로드 및 분석 작업 로그 |

### 02. 2D MRI Viewer

축상면(Axial), 시상면(Sagittal), 관상면(Coronal)의 MRI 영상을 제공하며, 단면 이동 및 좌·우 해마 분할 마스크를 확인할 수 있습니다.

<p align="center">
  <img src="./readme_assets/mri-analysis.webp.gif" alt="2D MRI 뷰어 시연" width="480"/>
</p>

### 03. 3D Hippocampus Visualization

좌·우 해마를 3D로 시각화하여 회전, 확대 및 축소를 통해 형태를 확인할 수 있습니다. 좌측 해마는 녹색, 우측 해마는 빨간색으로 구분합니다.

<p align="center">
  <img src="./readme_assets/hippocampus-3d.webp.gif" alt="3D 해마 시각화 시연" width="480"/>
</p>

### 04. 검사 결과 관리

<p align="center">
  <img src="./readme_assets/patient-result.webp.png" alt="MRI 업로드 후" width=300/>
</p>

환자별 검사 이력, 분석 결과 및 상세 소견을 저장하고 조회할 수 있습니다.

## 🏗️ System Architecture

```mermaid
flowchart LR
    UI["Web UI<br/>HTML · CSS · JavaScript"]
    API["FastAPI<br/>REST API · Pydantic"]
    PIPE["MRI Pipeline<br/>dcm2niix · NiBabel · Nilearn"]
    SEG["Docker: HippMapp3r<br/>Segmentation"]
    XGB["XGBoost<br/>CN / AD"]
    DB[("MySQL<br/>patients · mri_exams · mri_results")]
    UI <-->|JSON / Base64| API
    API --> PIPE
    PIPE <-->|docker exec / shared uploads| SEG
    PIPE --> XGB
    API <-->|PyMySQL| DB
    PIPE --> DB
```

| Component | Responsibility |
| :--- | :--- |
| Web UI | 환자 선택, MRI 업로드, 결과 및 검사 이력 표시 |
| FastAPI | REST API, 분석 파이프라인 호출 및 응답 처리 |
| MRI Pipeline | 영상 변환, ICV 추정, 해마 분할 및 정량 피처 추출 |
| HippMapp3r | Docker 컨테이너에서 외부 해마 분할 모델 실행 |
| XGBoost | 정량 및 임상 피처 기반 CN/AD 분류 |
| MySQL | 환자 정보, 검사 기록, 분석 결과 및 소견 저장 |
| Visualization | Canvas API 기반 2D MPR, Marching Cubes 및 Plotly 기반 3D 시각화 |

## 🔄 MRI Processing Pipeline

```mermaid
flowchart LR
    A["DICOM ZIP / NIfTI"] --> B["NIfTI 준비"]
    B --> C["ICV 추정"]
    C --> D["HippMapp3r 분할"]
    D --> E["좌·우 해마 분리<br/>Largest CC"]
    E --> F["10개 피처 추출"]
    F --> G["XGBoost 분류"]
    G --> H["검사·결과 저장<br/>마스크 리샘플링"]
    H --> I["API 응답 / 뷰어"]
```

<details>
<summary><b>분석 요청 시퀀스 보기</b></summary>

```mermaid
sequenceDiagram
    participant UI as Web UI
    participant API as FastAPI
    participant P as MRI Pipeline
    participant S as HippMapp3r
    participant X as XGBoost
    participant DB as MySQL
    UI->>API: POST /api/process_mri
    API->>P: 업로드 파일 및 검사 정보
    P->>P: NIfTI 변환 필요 여부 확인 및 ICV 계산
    P->>S: docker exec (공유 업로드 경로)
    S-->>P: 분할 마스크
    P->>P: 좌우 분리 및 피처 추출
    P->>X: 10개 피처
    X-->>P: CN/AD 예측 확률
    P->>DB: 검사 기록 저장
    P->>P: 마스크 리샘플링 및 Base64 변환
    P->>DB: 분석 결과 저장
    P-->>API: 결과 및 마스크
    API-->>UI: JSON 응답
    UI->>API: POST /api/get_plotly_3d
    API-->>UI: Plotly Figure JSON
```

</details>

## ⚙️ Core Implementation

| 기술 | 구현 방식 | Source |
| :--- | :--- | :--- |
| DICOM Conversion | ZIP 압축 해제 및 dcm2niix 기반 NIfTI 변환 | [file_utils.py](./backend/file_utils.py) |
| Segmentation | 공유 업로드 경로와 Docker CLI를 통한 HippMapp3r 실행 | [mri_pipeline.py](./backend/mri_pipeline.py) |
| Quantitative Analysis | Largest Connected Component, 해마 부피, 비대칭 지수, ICV 보정 및 Z-score | [mri_pipeline.py](./backend/mri_pipeline.py) |
| Classification | 10개 피처를 정해진 순서로 구성해 XGBoost 예측 | [Feature Order](./model/xgb_hippo_features.json) |
| 2D Viewer | NIfTI 파싱, Canvas 기반 3면 단면 및 분할 마스크 표시 | [viewer2d.js](./js/viewer2d.js) |
| 3D Viewer | Marching Cubes로 메시 생성 후 Plotly JSON 반환 | [plot3d_utils.py](./backend/plot3d_utils.py), [viewer3d.js](./js/viewer3d.js) |
| Data Management | 검사 ID 기반 결과·소견 저장 및 환자별 이력 조회 | [db_utils.py](./backend/db_utils.py) |

## 🗄️ ERD

환자 정보, MRI 검사 기록 및 AI 분석 결과의 핵심 테이블 관계입니다.

```mermaid
erDiagram
    patients ||--o{ mri_exams : patient_id
    mri_exams o|--o{ mri_results : exam_id
    patients {
        int id PK
        varchar patient_id UK
        varchar name
        float icv
        int apoe4
    }
    mri_exams {
        int id PK
        varchar patient_id FK
        datetime exam_datetime
    }
    mri_results {
        int id PK
        varchar patient_id
        int exam_id FK
        varchar label
        float prob_cn
        float prob_ad
        int total_hipp_vol
        int left_hipp_vol
        int right_hipp_vol
        float total_hipp_vol_zscore
        float left_hipp_vol_zscore
        float right_hipp_vol_zscore
        text detailed_opinion
        varchar filename
        varchar pred_filepath
    }
```

> 핵심 컬럼 중심의 축약 ERD입니다. 전체 컬럼과 제약조건은 SQL 파일을 참고하세요.

| Table | Description |
| :--- | :--- |
| patients | 환자 기본 정보 |
| mri_exams | 환자별 MRI 검사 기록 |
| mri_results | AI 분석 결과 및 영상 관련 정보 |

> patients와 mri_results는 patient_id를 통한 논리적 참조 관계입니다.

상세 DB 스키마: [memora_db.sql](./memora_db.sql)

## 🔌 API Specification

Source: [backend/main.py](./backend/main.py) |
[schemas.py](./backend/schemas.py)

| Method | Endpoint | Request | Response | Status |
| :--- | :--- | :--- | :--- | :--- |
| GET | `/api/patients` | - | 환자 정보 목록 | 200 |
| POST | `/api/process_mri` | MRI File, Patient ID, 검사 정보 | 분류 결과, 해마 정량 지표, 분할 마스크, 검사 ID | 200 |
| GET | `/api/exams/{exam_id}` | Exam ID | 검사 상세 정보, MRI URL, 분석 결과 및 소견 | 200, 404 |
| GET | `/api/patients/{patient_id}/history` | Patient ID | 환자별 검사 이력 | 200, 500 |
| POST | `/api/get_plotly_3d` | Base64 Mask | Plotly 3D Figure JSON | 200, 400, 500 |
| POST | `/api/exams/{exam_id}/opinion` | Exam ID, Detailed Opinion | 소견 저장 결과 | 200, 500 |

### Processing Strategy

- MRI 분석 및 3D Mesh 생성 API는 `async def`로 선언되어 있습니다.
- 외부 모델 실행 및 영상 처리 함수는 동기 방식으로 호출되며,
  분석 완료 후 결과를 반환합니다.
- 환자 정보, 검사 이력 및 소견 관리 API는
  FastAPI의 동기 핸들러를 통해 처리합니다.

## 📊 Model & Results

**Model Training Pipeline**

`ADNI MRI` → `해마 분할 및 마스크 후처리` → `피처 추출` → `ADNIMERGE Baseline 매칭 및 ICV 정규화` → `XGBoost 학습 및 평가`

| 항목 | 내용 |
| :--- | :--- |
| 분류 대상 | CN / AD |
| 데이터 | ADNI Baseline 매칭 샘플 474개 (CN 296, AD 178) |
| 입력 피처 | 10개 (해마 부피, 비대칭 지수, ICV 보정 지표, AGE, APOE4, 성별) |
| 데이터 분할 | Stratified Train 379 / Test 95 (80:20, random_state=42) |
| 모델 | XGBoost |
| 하이퍼파라미터 탐색 | RandomizedSearchCV, 5-fold, 40 candidates, ROC-AUC |
| Accuracy | 85.26% |
| ROC-AUC | 0.9044 |

### Classification Report (Threshold = 0.5)

| Class | Precision | Recall | F1-score | Support |
| :--- | ---: | ---: | ---: | ---: |
| CN | 0.89 | 0.86 | 0.88 | 59 |
| AD | 0.79 | 0.83 | 0.81 | 36 |
| Macro Avg | 0.84 | 0.85 | 0.85 | 95 |
| Weighted Avg | 0.85 | 0.85 | 0.85 | 95 |

학습 코드 및 기록된 평가 결과: [XGBoost.ipynb](./code/XGBoost.ipynb)

> 위 수치는 노트북에 저장된 기존 실험 결과이며 재실행하거나 독립 외부 데이터로 검증한 결과가 아닙니다. 결측치 중앙값 대체가 데이터 분할 전에 수행되어 평가에 데이터 누수 가능성이 있습니다. 실제 의료적 진단 성능을 의미하지 않습니다.

최종 웹 서비스는 XGBoost와 외부 HippMapp3r를 사용합니다. [초기 OASIS-3 모델 실험](./model/Baseline_OASIS-3_Model/) 및 다른 3D 모델 코드는 최종 서비스 추론과 구분됩니다.

## 🧪 Test & Validation

[tests/](./tests/)에 개발 당시의 단위 테스트, 요구사항 검증 및 통합 테스트 설계 노트북을 보관합니다.

| 검증 자료 | 범위 |
| :--- | :--- |
| 단위 테스트 및 요구사항 검증 노트북 | 피처 구성, 데이터 분할, 모델 평가 및 비교 실험 |
| 통합 테스트 노트북 | FastAPI 요청·응답 및 분류 처리 시나리오의 더미 데이터 기반 예제 |
| 최종 모델 평가 | 실제 학습 데이터 기반 XGBoost 노트북의 저장된 평가 결과 |

일부 노트북에는 Mock Data 실험이 포함되어 있으므로 이를 최종 모델 성능 또는 실제 서비스 통합 테스트 통과 결과로 사용하지 않습니다. 공개용 실행 환경 변경 이후 전체 MRI 처리 및 DB·뷰어 통합 테스트는 아직 재실행하지 않았습니다.

## 🤝 Team & Contribution

6인 공동 개발 프로젝트이며 아래 표는 개인 담당 및 연동 기여 범위입니다.

| Category | Contribution | Source Code |
| :--- | :--- | :--- |
| Project Leading | 개발 일정 관리, 기능 명세 정리 및 시스템 통합 | - |
| Backend | FastAPI 기반 REST API 구현 및 요청·응답 처리 | [main.py](./backend/main.py), [schemas.py](./backend/schemas.py) |
| Pipeline Integration | MRI 분석 파이프라인 및 외부 모델 실행 연동 | [mri_pipeline.py](./backend/mri_pipeline.py), [file_utils.py](./backend/file_utils.py) |
| Database | 환자별 검사 결과 및 상세 소견 저장·조회 | [db_utils.py](./backend/db_utils.py), [memora_db.sql](./memora_db.sql) |
| Visualization | 2D MRI 및 3D 해마 시각화 연동 | [viewer2d.js](./js/viewer2d.js), [viewer3d.js](./js/viewer3d.js) |
| System Integration | API 응답 데이터와 웹 인터페이스 간 연동 | [main.js](./js/main.js) |

## 📁 Project Structure

```text
HIPPIE/
├── backend/          # FastAPI 및 분석 파이프라인
├── js/               # 웹 서비스 및 MRI 뷰어
├── Preprocessing/    # MRI 전처리
├── ICV/              # ICV 관련 처리
├── code/             # 피처 추출 및 XGBoost 학습 노트북
├── model/            # AI 분류 모델
├── tests/            # 테스트
├── assets/           # 서비스 리소스
├── readme_assets/    # README 시연 및 설계 자료
├── index.html
├── style.css
├── memora_db.sql
└── docker-compose.yml
```

## 🚀 Quick Start

> 공개용 실행 설정을 정리한 상태이며 전체 MRI 분석의 재실행 검증은 아직 완료되지 않았습니다. 실제 환자 정보가 아닌 사용 권한이 있는 연구용 영상과 가상 환자 정보만 사용하세요.

필요 환경: Python 3.10 이상, Docker Compose, dcm2niix (PATH 등록).

프로젝트 루트에서 `.env.example`을 `.env`로 복사하고 DB_PASSWORD 및 MYSQL_ROOT_PASSWORD를 직접 설정합니다. 기본 DB 이름은 memora_db입니다.

```bash
docker compose up -d --build
python -m pip install -r backend/requirements.txt
python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
```

별도 터미널에서 프로젝트 루트의 웹 화면을 로컬로 제공합니다.

```bash
python -m http.server 5500 --bind 127.0.0.1
```

- Web: http://127.0.0.1:5500
- API Docs: http://127.0.0.1:8000/docs

MySQL 초기화 SQL은 새 Docker 볼륨에서 실행됩니다. 기존 DB에는 별도 스키마 확인이 필요합니다. 현재 인증 기능이 없는 로컬 연구용 프로토타입으로 외부 네트워크에 공개하지 마세요.

## 📚 References

- [HippMapp3r](https://github.com/mattcieslak/HippMapp3r)
- [ADNI](https://adni.loni.usc.edu/)
- [OASIS](https://www.oasis-brains.org/)

---

본 프로젝트는 학술 및 교육 목적의 진단 보조 프로토타입이며, 실제 의료적 진단을 대체하지 않습니다.

<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=16324F&height=100&section=footer" width="100%" alt="Footer"/>
</div>
