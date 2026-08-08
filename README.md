# KIT ERP Portal - Kalpataru Institute of Technology, Tiptur 🎓

A complete, production-ready, scalable, and secure College ERP Portal & Student Result Management System custom-engineered for **Kalpataru Institute of Technology (KIT), Tiptur** (Affiliated with **Visvesvaraya Technological University - VTU**, Belagavi).

---

## 🌟 Key Modules & Features

### 🏢 Kalpataru Institute of Technology (KIT Tiptur) Integration
- **VTU Affiliation & Accreditation**: Custom VTU evaluation grade card output, SGPA/CGPA calculations, and official transcript generation.
- **6 Engineering Departments**:
  1. Computer Science & Engineering (CSE)
  2. Information Science & Engineering (ISE)
  3. Electronics & Communication Engineering (ECE)
  4. Artificial Intelligence & Machine Learning (AI & ML)
  5. Mechanical Engineering (MECH)
  6. Civil Engineering (CIVIL)
- **Campus Placement Module**: Tracks top recruiters (TCS, Infosys, Wipro, Accenture, Bosch), LPA packages, and hiring statistics.

### 🔐 Multi-Role Access Control
- **Super Admin / Principal / Administrator**: Executive dashboard, placement stats, department management, student enrollment, semester result calculation, and circular publishing.
- **Faculty / HOD**: Teaching schedule, spreadsheet-style marks entry, daily lecture attendance checklist.
- **Student**: VTU semester marksheet, SGPA/CGPA evolution tracking, Digital KIT Student Identity Card, attendance progress gauge.

---

## 🛠️ Tech Stack

- **Frontend**: React.js 18 (Vite), Tailwind CSS, Framer Motion, Chart.js, Lucide Icons, React Hot Toast
- **Backend**: Node.js & Express.js (MVC Architecture), MySQL (`mysql2/promise` pool)
- **Security**: JWT Authentication, Bcrypt Password Hashing, Helmet, CORS, Morgan

---

## 🗄️ Database Tables (`srms_db`)
1. `users` &bull; 2. `departments` &bull; 3. `courses` &bull; 4. `academic_years` &bull; 5. `semesters` &bull; 6. `subjects` &bull; 7. `faculty` &bull; 8. `faculty_subject_assignments` &bull; 9. `students` &bull; 10. `attendance` &bull; 11. `marks` &bull; 12. `results` &bull; 13. `placements` &bull; 14. `notices` &bull; 15. `events` &bull; 16. `timetable` &bull; 17. `fees` &bull; 18. `audit_logs`

---

## 🔑 Demo Account Credentials

Default Password for ALL seed accounts: `password123`

| Role | Email | Password |
|---|---|---|
| **Super Admin** | `superadmin@srms.edu` | `password123` |
| **Admin** | `admin@srms.edu` | `password123` |
| **Faculty** | `ananya.faculty@srms.edu` | `password123` |
| **Student** | `aarav.student@srms.edu` | `password123` |

---

## 🚀 How to Run locally

### 1. MySQL Setup
```bash
mysql -u root -p < database/schema.sql
mysql -u root -p srms_db < database/seed.sql
```

### 2. Start Backend API
```bash
cd server
npm run dev
```

### 3. Start Frontend Web Portal
```bash
cd client
npm run dev
```
Open **`http://localhost:3000`** in your browser.
