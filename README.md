
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=rect&color=25364B&height=180&text=HIPPIE&fontSize=55&fontColor=FFFFFF&fontAlignY=38&desc=MRI-based%20Alzheimer's%20Disease%20Decision%20Support%20System&descSize=16&descAlignY=68" width="100%" alt="HIPPIE"/>
</div>

<div align="center">

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=flat-square&logo=javascript&logoColor=black)
![XGBoost](https://img.shields.io/badge/XGBoost-FF6600?style=flat-square)

**MRI 기반 알츠하이머병 진단 보조 시스템**

</div>

> 본 저장소는 공동 개발 프로젝트의 Fork로, 전체 시스템과 개인 개발 기여 내용을 정리한 포트폴리오용 저장소입니다.
>
> Original Repository: [2025_HIPPIE_Memora](https://github.com/euntmddus/2025_HIPPIE_Memora)

## 📋 Project Overview

뇌 MRI 영상에서 해마 영역을 자동으로 분할하고 정량적 특징을 추출하여 알츠하이머병 가능성을 분석하는 진단 보조 시스템입니다.

MRI 영상 업로드부터 AI 분석, 2D·3D 시각화, 검사 결과 저장 및 조회까지 하나의 웹 환경에서 제공하도록 구현했습니다.

| 항목 | 내용 |
| :--- | :--- |
| 프로젝트명 | HIPPIE - Memora System |
| 개발 연도 | 2025 |
| 개발 인원 | 6인 |
| 프로젝트 유형 | 전공 팀 프로젝트 |
| 담당 역할 | QA, PL, 백엔드 및 시스템 연동 |

## 👩‍💻 My Contribution

초기에는 시스템 품질 검증을 담당했으며, 이후 백엔드 API와 데이터베이스, MRI 뷰어 연동으로 개발 범위를 확대했습니다. 최종적으로 PL을 맡아 팀의 개발 방향과 일정을 조율했습니다.

### Backend Development

- FastAPI 기반 REST API 구현 및 연동
- MRI 분석 파이프라인과 웹 서비스 연결
- 분석 결과 및 검사 정보 전달 구조 구현

### Database Integration

- MySQL 기반 환자 및 검사 데이터 관리
- 환자별 검사 이력과 분석 결과 조회 기능 구현
- 검사별 상세 소견 저장 및 조회 연동

### System Integration

- MRI 분석 결과와 2D·3D 뷰어 연동
- 환자 선택에 따른 검사 결과 및 화면 상태 관리
- AI 분석 기능과 웹 서비스 간 데이터 흐름 검증

### Project Leadership & QA

- 프로젝트 기능 범위 및 개발 방향 조율
- 팀원별 업무 분담 및 일정 관리
- End-to-End 테스트 및 오류 수정

## 🛠️ Tech Stack

### My Tech Stack

| Category | Technology |
| :--- | :--- |
| Backend | Python, FastAPI |
| Database | MySQL |
| Frontend | HTML, CSS, JavaScript |
| Visualization | HTML Canvas, Plotly |
| Environment | Docker, Git, GitHub |

### Project Tech Stack

| Category | Technology |
| :--- | :--- |
| Medical Image Processing | NiBabel, Nilearn, NumPy, SciPy |
| Preprocessing | SimpleITK, ANTsPy, dcm2niix |
| Segmentation | HippMapp3r |
| Classification | XGBoost |
| Dataset | ADNI, OASIS-3 |

## 🏗️ System Architecture

```mermaid
flowchart TD
    A["Web Interface"] <-->|REST API| B["FastAPI Server"]
    B --> C["MRI Processing Pipeline"]
    C --> D["DICOM to NIfTI Conversion"]
    D --> E["HippMapp3r - Docker"]
    E --> F["Hippocampal Feature Extraction"]
    F --> G["XGBoost Classification"]
    G --> B
    B <--> H[("MySQL")]
    B --> I["2D MRI / 3D Visualization"]
    I --> A

    classDef contribution fill:#25364B,color:#FFFFFF,stroke:#475569;
    class B,H,I contribution;
```

> 네이비 영역: 개인 주요 개발 참여 영역

## ⚙️ Key Features

| 기능 | 설명 |
| :--- | :--- |
| 환자 관리 | 환자 정보 및 검사 이력 조회 |
| MRI 업로드 | NIfTI 및 DICOM ZIP 파일 업로드 |
| 해마 분할 | HippMapp3r 기반 좌·우 해마 영역 추출 |
| 정량 분석 | 해마 부피, 비대칭 지수, ICV 보정 지표 계산 |
| AI 분류 | XGBoost 기반 CN/AD 분류 |
| MRI 뷰어 | Axial, Sagittal, Coronal 기반 2D MPR 시각화 |
| 3D 시각화 | Plotly 기반 해마 영역 시각화 |
| 검사 기록 관리 | 분석 결과 및 상세 소견 저장·조회 |

## 🔌 REST API

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| GET | `/api/patients` | 환자 목록 조회 |
| POST | `/api/process_mri` | MRI 업로드 및 분석 |
| GET | `/api/exams/{exam_id}` | 검사 상세 결과 조회 |
| GET | `/api/patients/{patient_id}/history` | 환자별 검사 이력 조회 |
| POST | `/api/get_plotly_3d` | 3D 시각화 데이터 생성 |
| POST | `/api/exams/{exam_id}/opinion` | 검사 상세 소견 저장 |

## 🗄️ Database

```mermaid
erDiagram
    patients ||--o{ mri_exams : has
    mri_exams ||--o{ mri_results : contains
```

| Table | Description |
| :--- | :--- |
| patients | 환자 기본 정보 |
| mri_exams | 환자별 MRI 검사 기록 |
| mri_results | 분석 결과, 해마 정량 지표 및 상세 소견 |

환자 ID와 검사 ID를 기준으로 데이터를 관리하여 검사별 분석 결과와 상세 소견을 조회할 수 있도록 구성했습니다.

## 🤖 AI Model

### Input Features

- Left / Right / Total Hippocampal Volume
- Hippocampal Asymmetry Index
- ICV-normalized Volume
- Age, Sex, APOE4

### Classification

- Model: XGBoost
- Training Dataset: ADNI Baseline
- External Evaluation Dataset: OASIS-3

| Metric | Performance |
| :--- | :--- |
| Accuracy | 약 85% |
| AUC | 약 0.90 |

해당 성능은 프로젝트의 ADNI Baseline 평가에서 보고된 결과입니다.

## 🔧 Troubleshooting

### 환자 변경 시 이전 검사 결과가 표시되는 문제

**Problem**

환자를 변경한 이후에도 이전 환자의 MRI 및 분석 결과가 화면에 남아 있는 문제가 발생했습니다.

**Solution**

- 환자 ID와 검사 ID 기준으로 저장 및 조회 구조 수정
- 환자 선택에 따른 MRI 데이터 및 화면 상태 관리
- 검사 이력 조회와 상세 결과 조회 기능 연동

**Result**

환자별 검사 데이터와 분석 결과를 구분하여 조회할 수 있도록 개선했으며, 이전 환자의 결과가 혼재하는 문제를 해결했습니다.

## 📁 Project Structure

```text
HIPPIE/
├── backend/
│   ├── main.py
│   ├── config.py
│   ├── db_utils.py
│   ├── file_utils.py
│   ├── mri_pipeline.py
│   ├── plot3d_utils.py
│   ├── schemas.py
│   └── requirements.txt
├── js/
│   ├── main.js
│   ├── patients.js
│   ├── state.js
│   ├── viewer2d.js
│   └── viewer3d.js
├── Preprocessing/
├── ICV/
├── model/
├── tests/
├── assets/
├── web/
├── index.html
├── style.css
├── memora_db.sql
└── docker-compose.yml
```

## 💡 Retrospective

AI 모델의 성능뿐만 아니라 실제 서비스에서 데이터가 어떻게 전달되고 저장되는지에 대한 이해가 중요하다는 것을 배웠습니다.

특히 환자 정보와 검사 결과의 정합성을 유지하고, 서로 다른 개발 영역을 하나의 시스템으로 연결하는 경험을 통해 백엔드 개발의 중요성을 체감했습니다.

PL 역할을 수행하면서 기능 우선순위 설정과 팀원 간 개발 방향 조율의 중요성도 배울 수 있었습니다.

## 📚 References

- [HippMapp3r](https://github.com/mattcieslak/HippMapp3r)
- [ADNI](https://adni.loni.usc.edu/)
- [OASIS](https://www.oasis-brains.org/)

---

본 프로젝트는 학술 및 교육 목적의 진단 보조 프로토타입이며, 실제 의료적 진단을 대체하지 않습니다.
