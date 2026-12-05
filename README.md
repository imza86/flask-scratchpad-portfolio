# Cloud & DevOps Portfolio & Scratchpad Web App

A full-stack Python Flask web application featuring user authentication, persistent SQLite database storage, a personal portfolio showcase, and Docker containerization.

**Live Demo:** [https://pythonanywhere.com](https://pythonanywhere.com)

---

## Features
- **Authentication & Access Control:** Session-based login/logout using `Flask-Login` with salted password hashing (`Werkzeug Security`) and backend route protection (`POST` restrictions for unauthenticated users).
- **Persistent Scratchpad:** Interactive comment board backed by `SQLite` and `Flask-SQLAlchemy`.
- **Portfolio Showcase:** Dedicated responsive dark-themed `/portfolio/` page highlighting technical skills, certifications, and cloud infrastructure background.
- **Containerized Deployment:** Packaged with a lightweight `python:3.12-slim` Docker image for portable local or cloud execution.

## Tech Stack
- **Backend:** Python 3, Flask, Flask-SQLAlchemy, Flask-Login
- **Database:** SQLite
- **Frontend:** HTML5, Custom CSS (Responsive Dark Theme), Jinja2 Templates
- **DevOps & Hosting:** Git, GitHub, Docker, PythonAnywhere

## Run Locally with Docker

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd flask-scratchpad-portfolio
   ```

2. **Build the Docker image:**
   ```bash
   docker build -t flask-scratchpad-app .
   ```

3. **Run the container:**
   ```bash
   docker run -d -p 5000:5000 --name my-flask-container flask-scratchpad-app
   ```

4. **Open in your browser:**
   Visit `http://localhost:5000`
