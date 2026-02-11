-- SCHEMA FOR CAMPUS GAP SCANNER (2026)
-- Database: PostgreSQL

-- 1. JOBS TABLE
-- Stores raw data scraped from Naukri/LinkedIn
CREATE TABLE jobs (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    company VARCHAR(255) NOT NULL,
    location VARCHAR(100),
    description TEXT, -- The full raw text for NLP parsing
    posted_date DATE DEFAULT CURRENT_DATE,
    source_url VARCHAR(500) UNIQUE, -- Prevent duplicate entries
    is_active BOOLEAN DEFAULT TRUE
);

-- 2. SKILLS TABLE (The Taxonomy)
-- Stores unique skills (e.g., "Python", "React")
CREATE TABLE skills (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(50) -- e.g., 'Frontend', 'Backend', 'DevOps'
);

-- 3. JOB_SKILLS (Junction Table)
-- Connects Jobs to Skills (Many-to-Many Relationship)
-- One Job has many Skills; One Skill belongs to many Jobs.
CREATE TABLE job_skills (
    job_id INTEGER REFERENCES jobs(id) ON DELETE CASCADE,
    skill_id INTEGER REFERENCES skills(id) ON DELETE CASCADE,
    PRIMARY KEY (job_id, skill_id)
);

-- 4. SYLLABUS TABLE
-- Stores the parsed university curriculum
CREATE TABLE syllabus (
    id SERIAL PRIMARY KEY,
    university_name VARCHAR(255),
    session_year VARCHAR(20), -- e.g., "2024-2028"
    raw_text TEXT, -- The text extracted from PDF
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. GAP_REPORT
-- Stores the analysis results for a student
CREATE TABLE gap_reports (
    id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    syllabus_id INTEGER REFERENCES syllabus(id),
    gap_score NUMERIC(5, 2), -- e.g., 65.50%
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INDEXES (For faster searching)
CREATE INDEX idx_jobs_location ON jobs(location);
CREATE INDEX idx_skills_name ON skills(name);