# Campus-to-Career Gap Scanner: AI-Powered Syllabus Alignment Tool 🎓🚀

![Build Status](https://img.shields.io/badge/Status-Prototype-orange)
![Python](https://img.shields.io/badge/Backend-Flask%203.0%20%7C%20Python%203.12-blue)
![React](https://img.shields.io/badge/Frontend-React%2019-61DAFB)
![NLP](https://img.shields.io/badge/AI-spaCy%20v3.7-green)
![Database](https://img.shields.io/badge/Database-PostgreSQL%2016-336791)

> **A Final Year Project submitted for the Bachelor of Computer Applications (BCA)**
> **Session:** 2024-2028
> **University:** Cluster University Srinagar, GDC Bemina
> **Department:** Department of Computer Applications

---

## 📖 Executive Summary

The Indian IT sector operates on a rapid **6-month innovation cycle** (e.g., the rise of GenAI, Vector DBs, React 19). In contrast, university curricula typically undergo bureaucratic revision every **3-5 years**.

This creates a **"Temporal Mismatch,"** resulting in graduates who are academically qualified but unemployable for modern roles.

**The Gap Scanner** is an intelligent, full-stack web application that bridges this divide by:
1.  **Automating Market Research:** Scraping real-time job data from major portals (Naukri, LinkedIn, Indeed) to identify current skill demands.
2.  **Natural Language Processing (NLP):** Extracting technical keywords from unstructured job descriptions using `spaCy`.
3.  **Quantitative Gap Analysis:** Comparing market demand vectors against the user's uploaded syllabus PDF.
4.  **Actionable Intelligence:** Generating personalized learning roadmaps to fill the identified gaps.

---

## 🏗️ System Architecture

The application follows a **Three-Tier Architecture** to ensure modularity and scalability:

### 1. Presentation Layer (Frontend)
* **Tech:** React.js, Tailwind CSS, Chart.js.
* **Role:** Provides an interactive dashboard for students to upload syllabi and visualize skill gaps (Bar Charts, Pie Charts).
* **Key Feature:** "Demo Mode" toggle for offline presentations.

### 2. Application Layer (Backend)
* **Tech:** Python (Flask), Selenium WebDriver, BeautifulSoup4.
* **Role:** Handles API requests, orchestrates the scraping agents, and processes text data.
* **AI Engine:** Uses `spaCy` (en_core_web_sm) with a custom `PhraseMatcher` to normalize skill variations (e.g., mapping "ReactJS", "React.js", and "React Native" to a single Canonical ID).

### 3. Data Layer (Persistence)
* **Tech:** PostgreSQL.
* **Role:** Stores normalized Job Data, Skill Taxonomies, and User Progress.
* **Schema:** 3rd Normal Form (3NF) design to prevent data redundancy.

---

## 📂 Project Structure

```text
Campus-Gap-Scanner/
│
├── 📁 backend/                 # Python/Flask Logic
│   ├── app.py                  # API Entry Point
│   ├── config.py               # Settings (Debug Mode, DB URI)
│   ├── scraper_service.py      # Selenium & BS4 Logic
│   ├── nlp_engine.py           # spaCy Skill Extraction
│   ├── models.py               # SQLAlchemy Database Models
│   └── requirements.txt        # Python Dependencies
│
├── 📁 frontend/                # React UI
│   ├── public/                 # Static Assets
│   └── src/
│       ├── components/         # Reusable UI (Charts, Cards)
│       ├── pages/              # Dashboard.js, Login.js
│       ├── services/           # API Connection Logic
│       └── App.js              # Main Router
│
├── 📁 data/                    # Data storage & Mocks
│   ├── mock_jobs.json          # STATIC DATA for Viva/Demo
│   ├── skill_taxonomy.json     # Master list of 200+ skills
│   └── syllabus_cus_2020-2028.pdf   # Cluster University Syllabus Sample
│
├── 📁 documentation/           # Project Reports
│   ├── Project_Report_Final.pdf
│   └── Architecture_Diagrams/
│
└── README.md                   # This file

```

---

## ⚙️ Installation & Setup Guide

### Prerequisites

* **Python:** v3.10 or higher
* **Node.js:** v18 or higher
* **PostgreSQL:** Local installation or Cloud URI

### Step 1: Backend Configuration

```bash
# Navigate to backend folder
cd backend

# Create Virtual Environment (Recommended)
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Install Dependencies
pip install -r requirements.txt

# Run the Flask Server
python app.py
# Server will start at http://localhost:5000

```

### Step 2: Frontend Configuration

```bash
# Open a new terminal and navigate to frontend
cd frontend

# Install Node Modules
npm install

# Start React Dev Server
npm start
# UI will open at http://localhost:3000

```

---

## 🚀 "Demo Mode" (Viva Presentation Strategy)

**Context:** Web scraping in 2026-2027 & 2028 is heavily restricted by anti-bot measures (CAPTCHAs, IP bans). Real-time scraping during a 10-minute Viva presentation is risky and slow.

**Solution:** The system includes a **"Simulation Mode"**.

1. Open `backend/config.py`.
2. Set `USE_MOCK_DATA = True`.
3. The system will bypass Selenium and load instant data from `data/mock_jobs.json`.
4. **Result:** Immediate, crash-free visualization of charts and graphs for the examiner.

---

## 🤖 Statement on AI-Assisted Development

In strict adherence to academic integrity and modern software engineering standards (2026), this project utilized Generative AI tools (Claude 3.5 Sonnet / Google Gemini) as **Technical Collaborators**.

**Scope of AI Usage:**

* **Boilerplate Generation:** Rapid scaffolding of HTML/CSS layouts and SQL schema definitions.
* **Algorithm Optimization:** Suggesting "Exponential Backoff" logic for the Selenium scraper to respect `robots.txt` policies.
* **Documentation:** Generating inline code comments and docstrings for better maintainability.

**Student Contribution:**

* **System Architecture:** Designed the entire data flow and 3-tier structure.
* **Logic Verification:** Manually reviewed and debugged all AI-generated code.
* **Integration:** Connected the Flask API to the React Frontend and PostgreSQL database.

---

## 🔮 Future Roadmap

* **RAG (Retrieval-Augmented Generation):** Allow students to "Chat with their Syllabus" using LLMs to find specific missing topics.
* **Vector Database Integration:** Migrate from PostgreSQL text search to Pinecone/ChromaDB for semantic skill matching (e.g., understanding that "ml" and "machine learning" are the same without hardcoded lists).
* **University API:** Expose an endpoint for Cluster University Admins to download aggregate gap reports.

---

## 👨‍💻 Developer Info

* **Name:** Omar Rashid Lone
* **Roll Number:** 2401302
* **Course:** BCA Final Year (Batch 2024)
* **Institution:** Cluster University Srinagar (GDC Bemina)
* **Contact:** mail.omarrashidlone@gmail.com

---

> *"Bridging the gap between Campus Curriculum and Career Reality."*
