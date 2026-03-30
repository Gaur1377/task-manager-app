# 📌 Project Submission Details

---

# 🚀 Step-by-Step Setup Instructions

## 🔹 1. Clone the Repository

```bash
git clone https://github.com/your-username/task-manager-app.git
cd task-manager-app
```

---

## 🔹 2. Backend Setup (FastAPI)

### 📦 Install Dependencies

```bash
pip install fastapi uvicorn sqlalchemy
```

---

### ▶️ Run Backend Server

```bash
python -m uvicorn main:app --reload
```

---

### 🌐 Verify Backend

Open browser:

```
http://localhost:8000/docs
```

---

### ⚠️ Enable CORS (Important for Flutter Web)

Add this in `main.py`:

```python
from fastapi.middleware.cors import CORSMiddleware

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

---

## 🔹 3. Frontend Setup (Flutter)

### 📦 Install Dependencies

```bash
flutter pub get
```

---

### 🔗 Configure API URL

In `lib/services/api_service.dart`:

```dart
final String baseUrl = "http://localhost:8000";
```

### Platform Notes:

* Flutter Web → `http://localhost:8000`
* Android Emulator → `http://10.0.2.2:8000`

---

### ▶️ Run Flutter App

```bash
flutter run
```

---

## 🔹 4. Test Application

* Create a task
* Update task status
* Delete task
* Refresh list

---

# 🏗️ Track Selection

### ✅ Chosen Track: **Track A – Full-Stack Builder**

**Reason:**

* Implemented both **frontend (Flutter)** and **backend (FastAPI)**
* Built a complete **REST API + UI integration**
* Used database (SQLite) for persistence

---

# 🌟 Stretch Goal (Optional)

### ✅ Implemented:

* 🔗 Task Dependency ("Blocked By" feature)
* ✔ Prevent marking task as "Done" if dependency not completed

---

# 🤖 AI Usage Report

AI tools (like ChatGPT) were used as a **learning assistant**, not a replacement for coding.

### ✅ How AI Was Used:

* Debugging API connection issues (CORS, HTTP/HTTPS)
* Fixing Flutter errors (state, API calls, navigation)
* Improving code structure and best practices
* Understanding FastAPI + Flutter integration
* Generating boilerplate code and refining it

---

### ❌ What Was NOT Done by AI:

* Complete project copy-paste without understanding
* Blindly using code without testing
* Skipping debugging or logic design

---

### 💡 Learning Outcome:

* Gained strong understanding of:

  * Full-stack architecture
  * REST API integration
  * Flutter state management
  * Debugging real-world issues

---

# 🎯 Conclusion

This project demonstrates the ability to:

* Build a full-stack application
* Connect frontend with backend APIs
* Debug real-world integration issues
* Write clean, maintainable code

---
