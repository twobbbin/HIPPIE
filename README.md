
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&color=25364B&height=180&text=HIPPIE&fontSize=55&fontColor=FFFFFF&fontAlignY=38&desc=MRI-based%20Alzheimer%20Disease%20Decision%20Support%20System&descSize=17&descAlignY=68" width="100%" alt="HIPPIE"/>
</div>

<div align="center">

**MRI 기반 알츠하이머병 진단 보조 시스템**

</div>

> 본 저장소는 공동 개발 프로젝트의 Fork로, 전체 시스템과 개인 개발 기여 내용을 정리한 포트폴리오용 저장소입니다.
>
> Original Repository: [2025_HIPPIE_Memora](https://github.com/euntmddus/2025_HIPPIE_Memora)

## 📋 Project Overview

뇌 MRI 영상에서 해마 영역을 자동으로 분할하고 정량적 특징을 추출하여 알츠하이머병 가능성을 분석하는 진단 보조 시스템입니다.

| 항목 | 내용 |
| :--- | :--- |
| 프로젝트명 | HIPPIE - Memora System |
| 개발 연도 | 2025 |
| 개발 인원 | 6인 |
| 프로젝트 유형 | 전공 팀 프로젝트 |
| 담당 역할 | QA, PL, Backend & System Integration |

### Background

MRI 영상에서 해마의 구조적 변화를 정량적으로 분석하고, AI 분석 결과를 의료 영상과 함께 확인할 수 있는 시스템을 구현하고자 기획했습니다.

MRI 업로드부터 해마 분할, 정량 분석, AI 분류, 시각화 및 검사 기록 관리까지 하나의 웹 환경에서 제공하는 것을 목표로 했습니다.

## 👩‍💻 My Contribution

초기에는 시스템 품질 검증을 담당했으며, 이후 백엔드 API와 데이터베이스, MRI 뷰어 연동으로 개발 범위를 확대했습니다.

### Backend Development

- FastAPI 기반 REST API 구현 및 연동
- AI 분석 파이프라인과 웹 서비스 연결
- MRI 분석 결과 및 검사 정보 전달 구조 구현

### Database Integration

- MySQL 기반 환자 및 검사 데이터 관리
- 환자별 검사 이력 및 분석 결과 조회
- 검사별 상세 소견 저장 및 조회 기능 연동

### System Integration

- MRI 분석 결과와 2D·3D 뷰어 연동
- 환자 선택에 따른 데이터 및 화면 상태 관리
- AI 분석 기능과 웹 서비스 간 데이터 흐름 검증

### Project Leadership & QA

- 프로젝트 기능 범위 및 개발 방향 조율
- 팀원별 업무 분담 및 일정 관리
- End-to-End 테스트 및 오류 수정

## 🎬 Demo & Features

### 01. 환자 및 검사 정보 관리

- 환자 목록 및 기본 정보 조회
- 환자별 MRI 검사 이력 확인

<!-- 시연 이미지 추가: readme_assets/patient-management.png -->

### 02. MRI 업로드 및 AI 분석

- NIfTI 및 DICOM ZIP 파일 업로드
- HippMapp3r 기반 해마 영역 자동 분할
- XGBoost 기반 CN/AD 분류 및 정량 지표 제공

<!-- 시연 GIF 추가: readme_assets/mri-analysis.gif -->

### 03. 2D MRI Viewer

- Axial, Sagittal, Coronal 기반 MPR 시각화
- MRI 슬라이스 및 밝기 조절
- 분할된 해마 영역 마스크 오버레이

<!-- 시연 GIF 추가: readme_assets/mri-viewer-2d.gif -->

### 04. 3D Hippocampus Visualization

- 좌·우 해마 영역 3D 시각화
- Plotly 기반 회전 및 확대·축소

<!-- 시연 GIF 추가: readme_assets/mri-viewer-3d.gif -->

### 05. 검사 결과 및 상세 소견 관리

- 검사별 AI 분석 결과 조회
- 환자별 검사 이력 관리
- 상세 소견 저장 및 조회

<!-- 시연 이미지 추가: readme_assets/exam-history.png -->

## 🛠️ Tech Stack

### My Tech Stack

**Backend**

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)

**Database**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)

**Frontend & Visualization**

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat-square&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat-square&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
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
| Segmentation | HippMapp3r |
| Classification | XGBoost |
| Dataset | ADNI, OASIS-3 |

## 🏗️ System Architecture

```mermaid
flowchart TD
    A["Web Interface"] <-->|REST API| B["FastAPI Server"]
    B --> C["MRI Processing Pipeline"]
    C --> D["DICOM to NIfTI"]
    D --> E["HippMapp3r / Docker"]
    E --> F["Hippocampal Feature Extraction"]
    F --> G["XGBoost Classification"]
    G --> B
    B <--> H[("MySQL")]
    B --> I["2D Canvas / 3D Plotly Viewer"]
    I --> A

    classDef contribution fill:#25364B,color:#FFFFFF,stroke:#475569;
    class A,B,H,I contribution;
```

> 네이비 영역: 개인 주요 개발 참여 영역

## 🗄️ ERD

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

환자 ID와 검사 ID를 기준으로 환자 정보, MRI 검사 기록 및 분석 결과를 관리합니다.

## 🔌 API Specification

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| GET | `/api/patients` | 환자 목록 조회 |
| POST | `/api/process_mri` | MRI 업로드 및 분석 |
| GET | `/api/exams/{exam_id}` | 검사 상세 결과 조회 |
| GET | `/api/patients/{patient_id}/history` | 환자별 검사 이력 조회 |
| POST | `/api/get_plotly_3d` | 해마 3D 시각화 데이터 생성 |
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
| Problem | 환자 변경 이후에도 이전 환자의 MRI 및 분석 결과가 표시되는 문제 |
| Solution | 환자 ID와 검사 ID 기준의 저장·조회 구조 개선 및 화면 상태 관리 |
| Result | 환자별 검사 결과 분리 및 검사 단위 조회 기능 개선 |

### AI 모델 실행 환경 분리

HippMapp3r의 실행 의존성과 웹 서버 실행 환경을 분리하기 위해 Docker 기반 호출 방식을 적용했습니다.

이를 통해 AI 모델과 백엔드 API 간 실행 환경을 구분하고 분석 파이프라인을 연동했습니다.

## 📊 Results

### AI Classification Performance

| Metric | Performance |
| :--- | :---: |
| Accuracy | 약 85% |
| AUC | 약 0.90 |

- Model: XGBoost
- Training Dataset: ADNI Baseline
- External Evaluation Dataset: OASIS-3

※ 프로젝트의 ADNI Baseline 평가에서 보고된 성능입니다.

### Implementation Results

- MRI 업로드부터 분석 결과 조회까지의 통합 프로세스 구현
- 해마 정량 분석 결과와 MRI 뷰어 연동
- 환자 및 검사 단위의 데이터 저장·조회 구현

## 🚀 Getting Started

### Requirements

- Python
- MySQL 8.0
- Docker
- HippMapp3r 실행 환경
- 사용 권한이 확보된 MRI 데이터

현재 저장소는 학술 프로젝트의 개발 결과물을 보관하고 있으며, 독립적인 실행을 위해서는 모델 실행 환경, 데이터베이스 스키마 및 환경 설정에 대한 추가 구성이 필요합니다.

## 💡 Retrospective

AI 모델의 성능뿐만 아니라 실제 서비스에서 데이터가 어떻게 전달되고 저장되는지에 대한 이해가 중요하다는 것을 배웠습니다.

특히 환자 정보와 검사 결과의 정합성을 유지하고 서로 다른 개발 영역을 하나의 시스템으로 연결하는 과정에서 백엔드 개발의 중요성을 체감했습니다.

## 📚 References

- [HippMapp3r](https://github.com/mattcieslak/HippMapp3r)
- [ADNI](https://adni.loni.usc.edu/)
- [OASIS](https://www.oasis-brains.org/)

---

본 프로젝트는 학술 및 교육 목적의 진단 보조 프로토타입이며, 실제 의료적 진단을 대체하지 않습니다.
