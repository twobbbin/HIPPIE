<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&color=25364B&height=180&text=HIPPIE&fontSize=55&fontColor=FFFFFF&fontAlignY=38&desc=MRI-based%20Alzheimer%20Disease%20Decision%20Support%20System&descSize=17&descAlignY=68" width="100%" alt="HIPPIE"/>
</div>

<div align="center">

**MRI 기반 알츠하이머병 진단 보조 시스템**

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

### Background

MRI 영상의 해마 구조를 정량적으로 분석하고 AI 분류 결과를 의료 영상과 함께 확인할 수 있는 시스템을 목표로 기획했습니다.

## 👩‍💻 My Contribution

초기에는 품질 검증을 담당했으며, 이후 백엔드 API와 데이터베이스, MRI 뷰어 연동까지 개발 범위를 확대했습니다. 최종적으로 PL을 맡아 팀의 개발 방향과 일정을 조율했습니다.

| 담당 영역 | 주요 기여 |
| :--- | :--- |
| Backend | FastAPI 기반 REST API 구현 및 AI 분석 파이프라인 연동 |
| Database | MySQL 기반 환자·검사별 결과 저장 및 조회, 상세 소견 연동 |
| System Integration | MRI 분석 결과와 웹 뷰어 연동, 환자별 화면 상태 관리 |
| PL & QA | 기능 범위 및 일정 조율, 업무 분담, 통합 테스트와 오류 수정 |

## 🎬 Demo & Features

### 01. 환자 선택 및 MRI 업로드

- 환자 기본 정보 및 검사 이력 조회
- NIfTI 및 DICOM ZIP 파일 업로드

<!-- 공개 허용 및 비식별 처리된 이미지 준비 후 아래 주석 해제
![환자 선택 및 MRI 업로드](readme_assets/patient-management.webp)
-->

### 02. AI 분석 및 2D MRI Viewer

- HippMapp3r 기반 좌·우 해마 영역 분할
- 해마 부피, ICV 보정 지표, Z-score 및 CN/AD 분류 결과 제공
- Axial, Sagittal, Coronal 기반 2D MPR 시각화 및 마스크 오버레이

<!-- 공개 허용 및 비식별 처리된 이미지 준비 후 아래 주석 해제
![MRI 분석 결과 및 2D 뷰어](readme_assets/mri-analysis.webp)
-->

### 03. 3D Hippocampus Visualization

- Plotly 기반 좌·우 해마 3D 시각화
- 회전, 확대 및 축소를 통한 형태 확인

<!-- 원본 데이터 및 파생 시각화 공개 허용 확인 후 아래 주석 해제
![3D 해마 시각화](readme_assets/hippocampus-3d.webp)
-->

### 04. 검사 결과 및 상세 소견 관리

- 환자별 검사 이력 및 검사 단위 분석 결과 조회
- 검사별 상세 소견 저장 및 조회

<!-- 공개 허용 및 비식별 처리된 이미지 준비 후 아래 주석 해제
![검사 결과 관리](readme_assets/exam-history.webp)
-->

## 🛠️ Tech Stack

### My Tech Stack

**Backend**

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)

**Database**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)

**Frontend & Visualization**

![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat-square&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat-square&logo=css3&logoColor=white)
![Canvas](https://img.shields.io/badge/HTML%20Canvas-475569?style=flat-square)
![Plotly](https://img.shields.io/badge/Plotly-3F4F75?style=flat-square&logo=plotly&logoColor=white)

**Environment & Collaboration**

![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)

### Project AI & Medical Imaging Stack

| Category | Technology |
| :--- | :--- |
| Preprocessing | SimpleITK, ANTsPy, dcm2niix |
| Medical Imaging | NiBabel, Nilearn, NumPy, SciPy |
| Segmentation | HippMapp3r (외부 모델) |
| Classification | XGBoost |
| Dataset | ADNI, OASIS-3 |

## 🏗️ System Architecture

현재 공개 저장소의 구현을 기준으로, 웹 화면과 API, 모델 실행 환경, 데이터 저장 구조를 구분했습니다.

```mermaid
flowchart LR
    USER["사용자"] --> WEB["Web Interface<br/>HTML · CSS · JavaScript"]
    WEB <-->|REST API| API["FastAPI<br/>REST Endpoints"]
    API --> PIPE["MRI Processing<br/>Pipeline"]
    PIPE --> CONV["DICOM ZIP → NIfTI<br/>dcm2niix"]
    PIPE -->|docker exec| SEG["HippMapp3r<br/>Docker"]
    SEG -->|Segmentation Mask| FEAT["Feature Extraction<br/>Volume · ICV · Asymmetry"]
    FEAT --> XGB["XGBoost<br/>CN / AD"]
    XGB -->|분석 결과| PIPE
    PIPE --> DB[("MySQL")]
    API <--> DB
    PIPE --> FS[("MRI / Mask Files")]
    API <--> FS
    API --> VIEW["2D Canvas / 3D Plotly"]
    VIEW --> WEB

    classDef owned fill:#25364B,color:#FFFFFF,stroke:#475569;
    classDef external fill:#E2E8F0,color:#25364B,stroke:#94A3B8;
    class API,DB,VIEW owned;
    class SEG,XGB external;
```

> 네이비 영역: 개인 주요 개발 참여 영역. 해마 분할에는 외부 HippMapp3r 모델을 사용했습니다.

### MRI Analysis Sequence

```mermaid
sequenceDiagram
    actor User as 사용자
    participant Web as Web Interface
    participant API as FastAPI
    participant Pipeline as MRI Pipeline
    participant Docker as HippMapp3r / Docker
    participant Model as XGBoost
    participant DB as MySQL

    User->>Web: 환자 선택 및 MRI 업로드
    Web->>API: POST /api/process_mri
    API->>Pipeline: 파일 및 환자·검사 정보 전달
    alt DICOM ZIP
        Pipeline->>Pipeline: dcm2niix로 NIfTI 변환
    else NIfTI
        Pipeline->>Pipeline: NIfTI 사용
    end
    Pipeline->>Pipeline: ICV 확인 및 계산
    Pipeline->>Docker: 해마 분할 실행
    Docker-->>Pipeline: Segmentation Mask
    Pipeline->>Pipeline: 좌·우 해마 분리 및 정량 피처 계산
    Pipeline->>Model: 피처 입력
    Model-->>Pipeline: CN/AD 분류 확률
    Pipeline->>DB: 검사 기록 및 분석 결과 저장
    DB-->>Pipeline: 검사 정보 반환
    Pipeline-->>API: 분석 결과 및 마스크
    API-->>Web: JSON 응답
    Web-->>User: 분석 결과 및 MRI 시각화
```

## 🗄️ ERD

현재 공개 SQL의 핵심 테이블 관계를 나타낸 논리 ERD입니다.

```mermaid
erDiagram
    patients ||--o{ mri_exams : has
    mri_exams o|--o{ mri_results : contains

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
        int exam_id FK
        varchar patient_id
        varchar label
        float prob_cn
        float prob_ad
        int left_hipp_vol
        int right_hipp_vol
        int total_hipp_vol
        float icv
        varchar filename
        varchar pred_filepath
    }
```

환자 ID와 검사 ID를 이용하여 검사 이력과 분석 결과를 관리합니다.

## 🔌 API Specification

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| GET | `/api/patients` | 환자 목록 조회 |
| POST | `/api/process_mri` | MRI 업로드 및 분석 |
| GET | `/api/exams/{exam_id}` | 검사 상세 결과 조회 |
| GET | `/api/patients/{patient_id}/history` | 환자별 검사 이력 조회 |
| POST | `/api/get_plotly_3d` | 3D 시각화 데이터 생성 |
| POST | `/api/exams/{exam_id}/opinion` | 검사 상세 소견 저장 |

API 구현 코드: [backend/main.py](./backend/main.py)

## 📁 Project Structure

```text
HIPPIE/
├── backend/              # FastAPI 및 분석 파이프라인
│   ├── main.py
│   ├── config.py
│   ├── db_utils.py
│   ├── file_utils.py
│   ├── mri_pipeline.py
│   ├── plot3d_utils.py
│   └── schemas.py
├── js/                   # 웹 서비스 및 MRI 뷰어
│   ├── main.js
│   ├── patients.js
│   ├── state.js
│   ├── viewer2d.js
│   └── viewer3d.js
├── Preprocessing/        # MRI 전처리
├── ICV/                  # ICV 관련 처리
├── model/                # AI 분류 모델
├── tests/                # 테스트 코드
├── assets/               # 서비스 리소스
├── index.html
├── style.css
├── memora_db.sql
└── docker-compose.yml
```

## 🔧 Troubleshooting

### 환자 변경 시 이전 검사 결과가 표시되는 문제

| 구분 | 내용 |
| :--- | :--- |
| Problem | 환자 변경 이후에도 이전 환자의 MRI 및 분석 결과가 표시됨 |
| Solution | 환자 ID·검사 ID 기준 저장 및 조회 구조 개선, 환자별 화면 상태 관리 |
| Result | 환자별 검사 결과 분리 및 검사 단위 조회 기능 개선 |

### AI 모델 실행 환경 분리

HippMapp3r의 실행 의존성과 웹 서버 환경을 분리하기 위해 Docker 기반 호출 방식을 적용했습니다. 모델 실행과 API 간 연동을 통해 분석 파이프라인을 구성했습니다.

## 📊 Results

### Model Training Pipeline

```mermaid
flowchart TD
    A["ADNI T1 MRI"] --> B["HippMapp3r Segmentation"]
    B --> C["Largest Connected Component<br/>좌·우 마스크 정제"]
    C --> D["Hippocampal Feature Extraction"]
    D --> E["이상치 제외"]
    E --> F["ADNIMERGE 매칭<br/>PTID · DX_bl · AGE · PTGENDER · APOE4 · ICV"]
    F --> G["ICV Normalization"]
    G --> H["10개 피처 구성"]
    H --> I["Stratified 80:20 Split"]
    I --> J["XGBoost 학습 및 평가"]
```

| 항목 | 내용 |
| :--- | :--- |
| 학습·평가 데이터 | ADNI Baseline, 474명 (프로젝트 문서 기준) |
| 분류 대상 | CN / AD |
| 데이터 분할 | Train 80% / Test 20%, Stratified |
| 모델 | XGBoost |
| 입력 피처 | 10개 |
| Accuracy | 약 85% |
| AUC | 약 0.90 |

**Input Features**

- 좌·우·총 해마 부피 (3개)
- 해마 비대칭 지수 (1개)
- ICV 보정 좌·우·총 해마 부피 (3개)
- AGE, APOE4, SEX_FEMALE (3개)

성과는 프로젝트 학습·평가 문서에 보고된 값입니다. OASIS-3를 이용한 외부 데이터 평가를 지원하며, 실제 임상 진단 성능을 의미하지 않습니다.

### Implementation Results

- MRI 업로드부터 분석 결과 조회까지 통합 프로세스 구현
- 해마 정량 분석 결과와 2D·3D 뷰어 연동
- 환자 및 검사 단위의 데이터 저장·조회 구현

## 🚀 Getting Started

필요 환경: Python, MySQL 8.0, Docker, HippMapp3r, 사용 권한이 확보된 MRI 데이터.

현재 저장소는 학술 프로젝트의 개발 결과물 보관용입니다. 독립 실행을 위해서 모델 실행 환경, 데이터베이스 스키마와 환경 설정을 추가로 구성해야 합니다.

## 💡 Retrospective

AI 모델의 성능뿐 아니라 실제 서비스의 데이터 전달과 저장 구조가 중요하다는 것을 배웠습니다. 환자 정보와 검사 결과의 정합성을 유지하고 여러 개발 영역을 하나의 시스템으로 연결하면서 백엔드 개발의 중요성을 체감했습니다.

## 📚 References

- [HippMapp3r](https://github.com/mattcieslak/HippMapp3r)
- [ADNI](https://adni.loni.usc.edu/)
- [OASIS](https://www.oasis-brains.org/)

---

본 프로젝트는 학술 및 교육 목적의 진단 보조 프로토타입이며, 실제 의료적 진단을 대체하지 않습니다.
