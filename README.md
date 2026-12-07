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

![시스템 아키텍처](./readme_assets/software-architecture.webp.png)

## ⏱️ Sequence Diagram

![MRI 분석 시퀀스 다이어그램](./readme_assets/sequence-diagram.webp.png)

## 🗄️ ERD

핵심 테이블 관계입니다.

## ERD

```mermaid
erDiagram
    patients ||--o{ mri_exams : "has (FK, ON DELETE CASCADE)"
    mri_exams |o--o{ mri_results : "produces (FK, ON DELETE SET NULL)"
    patients ||..o{ mri_results : "patient_id (논리적 참조, FK 없음)"

    patients {
        int id PK "AUTO_INCREMENT"
        varchar patient_id UK "환자 ID"
        varchar name "환자 이름"
        enum sex "M / F"
        int birth_year
        tinyint birth_month
        tinyint birth_day
        int height_cm
        int weight_kg
        float icv "두개내 용적"
        int apoe4 "APOE4 대립유전자 수"
        timestamp created_at
    }

    mri_exams {
        int id PK "AUTO_INCREMENT"
        varchar patient_id FK "patients.patient_id"
        datetime exam_datetime "검사 일시"
        timestamp created_at
    }

    mri_results {
        int id PK "AUTO_INCREMENT"
        varchar patient_id "환자 ID (INDEX)"
        int exam_id FK "mri_exams.id, NULL 허용"
        varchar label "CN or AD"
        float prob_cn "CN 확률"
        float prob_ad "AD 확률"
        int left_hipp_vol "좌측 해마 부피"
        int right_hipp_vol "우측 해마 부피"
        int total_hipp_vol "전체 해마 부피"
        float icv
        int age
        varchar sex
        int apoe4
        varchar filename "업로드 파일명"
        bigint mask_size_bytes "마스크 메타데이터"
        varchar mask_md5
        varchar mask_sha256
        int mask_voxel_count
        varchar mask_dims
        varchar pred_filepath
        tinyint pred_resampled "default 0"
        timestamp created_at
    }
```

| Table | Description |
| :--- | :--- |
| patients | 환자 기본 정보 |
| mri_exams | 환자별 MRI 검사 기록 |
| mri_results | AI 분석 결과 및 영상 관련 정보 |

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
├── backend/          # FastAPI 및 분석 파이프라인
├── js/               # 웹 서비스 및 MRI 뷰어
├── Preprocessing/    # MRI 전처리
├── ICV/              # ICV 관련 처리
├── model/            # AI 분류 모델
├── tests/            # 테스트
├── assets/           # 서비스 리소스
├── readme_assets/    # README 시연 및 설계 자료
├── index.html
├── style.css
├── memora_db.sql
└── docker-compose.yml
```

## 📊 Model & Results

**Model Training Pipeline**

`ADNI MRI` → `해마 분할 및 마스크 후처리` → `피처 추출` → `ADNIMERGE 매칭 및 ICV 정규화` → `XGBoost 학습 및 평가`

| 항목 | 내용 |
| :--- | :--- |
| 분류 대상 | CN / AD |
| 데이터 | ADNI Baseline, 474명 |
| 입력 피처 | 10개 (해마 부피, 비대칭 지수, ICV 보정 지표, AGE, APOE4, 성별) |
| 데이터 분할 | Train 80% / Test 20% |
| 모델 | XGBoost |
| Accuracy | 약 85% |
| AUC | 약 0.90 |

성능은 프로젝트 학습·평가 문서에 보고된 값이며, 임상 진단 성능을 의미하지 않습니다.

## 📚 References

- [HippMapp3r](https://github.com/mattcieslak/HippMapp3r)
- [ADNI](https://adni.loni.usc.edu/)
- [OASIS](https://www.oasis-brains.org/)

---

본 프로젝트는 학술 및 교육 목적의 진단 보조 프로토타입이며, 실제 의료적 진단을 대체하지 않습니다.
