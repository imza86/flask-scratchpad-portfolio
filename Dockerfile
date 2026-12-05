FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY flask_app.py .
COPY templates/ templates/
COPY static/ static/

RUN python -c "from flask_app import app, db, User; from werkzeug.security import generate_password_hash; app.app_context().push(); db.create_all(); db.session.add(User(username='tester', password_hash=generate_password_hash('super-secret'))); db.session.commit()"

EXPOSE 5000

CMD ["python", "flask_app.py"]
