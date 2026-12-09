-- =========================================================
-- HIPPIE (Memora) Database Schema
-- =========================================================

-- DB 생성
CREATE DATABASE IF NOT EXISTS memora_db
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE memora_db;


-- =========================================================
-- 1. 환자 정보 테이블
-- =========================================================

CREATE TABLE IF NOT EXISTS patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    sex ENUM('M','F') NOT NULL,
    birth_year INT,
    birth_month TINYINT,
    birth_day TINYINT,
    height_cm INT,
    weight_kg INT,
    icv FLOAT,
    apoe4 INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;


-- 샘플 환자 데이터
INSERT IGNORE INTO patients (
    patient_id,
    name,
    sex,
    birth_year,
    birth_month,
    birth_day,
    height_cm,
    weight_kg,
    apoe4
)
VALUES
('P0001', '이은필', 'F', 2004, 5, 10, 165, 60, NULL),
('P0002', '문형서', 'M', 2003, 11, 2, 178, 72, 1),
('P0003', '김하늘', 'F', 1974, 1, 2, 160, 62, 2),
('P0004', '박지훈', 'M', 1983, 11, 3, 181, 80, 0),
('P0005', '최민서', 'F', 1964, 9, 2, 180, 55, 2),
('P0006', '정우진', 'M', 1990, 2, 2, 171, 56, 1),
('P0007', '한예린', 'F', 2011, 4, 7, 157, 90, 0),
('P0008', '오준석', 'M', 1953, 10, 21, 188, 72, NULL);


-- =========================================================
-- 2. MRI 검사 이벤트 테이블
-- db_utils.save_exam() 사용
-- =========================================================

CREATE TABLE IF NOT EXISTS mri_exams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(100) NOT NULL,
    exam_datetime DATETIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_exams_patient (patient_id),

    CONSTRAINT fk_exams_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;


-- =========================================================
-- 3. MRI 분석 결과 테이블
-- db_utils.save_result()
-- db_utils.fetch_exam_by_id()
-- db_utils.fetch_patient_history()
-- db_utils.update_detailed_opinion()
-- =========================================================

CREATE TABLE IF NOT EXISTS mri_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(100) NOT NULL,

    -- AI 분류 결과
    label VARCHAR(10) NOT NULL,
    prob_cn FLOAT,
    prob_ad FLOAT,

    -- 해마 정량 분석 결과
    left_hipp_vol INT,
    right_hipp_vol INT,
    total_hipp_vol INT,

    -- 해마 부피 Z-score
    total_hipp_vol_zscore FLOAT NULL,
    left_hipp_vol_zscore FLOAT NULL,
    right_hipp_vol_zscore FLOAT NULL,

    -- 환자 및 분석 정보
    icv FLOAT,
    age INT,
    sex VARCHAR(10),
    apoe4 INT,

    -- MRI 파일 및 검사 정보
    filename VARCHAR(255),
    exam_id INT NULL,

    -- 상세 소견
    detailed_opinion TEXT NULL,

    -- 마스크 메타데이터
    mask_size_bytes BIGINT NULL,
    mask_md5 VARCHAR(64) NULL,
    mask_sha256 VARCHAR(128) NULL,
    mask_voxel_count INT NULL,
    mask_dims VARCHAR(64) NULL,
    pred_filepath VARCHAR(255) NULL,
    pred_resampled TINYINT DEFAULT 0,

    -- 생성 일시
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    INDEX idx_results_patient (patient_id),
    INDEX idx_results_exam (exam_id),

    CONSTRAINT fk_mri_results_exam
        FOREIGN KEY (exam_id)
        REFERENCES mri_exams(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_general_ci;


-- =========================================================
-- 4. 데이터 조회 및 검증
-- =========================================================

-- 테이블 목록 확인
SHOW TABLES;

-- 환자 정보 조회
SELECT * FROM patients;

-- MRI 검사 이력 조회
SELECT * FROM mri_exams;

-- MRI 분석 결과 조회
SELECT * FROM mri_results;

-- MRI 분석 결과 테이블 구조 확인
SHOW FULL COLUMNS FROM mri_results;

-- 환자별 검사 결과 개수 확인
SELECT
    patient_id,
    COUNT(*) AS count
FROM mri_results
GROUP BY patient_id;

-- 환자별 검사 파일 및 생성 일시 확인
SELECT
    patient_id,
    exam_id,
    filename,
    created_at
FROM mri_results
ORDER BY created_at DESC;


-- =========================================================
-- 5. 검사 이력 초기화 (필요한 경우에만 실행)
-- =========================================================

-- DELETE FROM mri_results WHERE id > 0;
-- DELETE FROM mri_exams WHERE id > 0;