# Smart FruitVeg Nutrition Guide

A cross-platform nutrition guide application built with Flutter for the frontend and FastAPI for the backend.

## Features
- Search fruits and vegetables
- Rich food detail pages
- Nutrition summary and health benefits
- Offline-ready backend with local JSON sample data
- Responsive Material 3 UI

## Project structure
- frontend/ - Flutter application
- backend/ - FastAPI server and sample data

## Run backend
```bash
cd backend
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --host 127.0.0.1 --port 8000
```

## Run frontend
Flutter must be installed locally to build and run the mobile/web app.

```bash
cd frontend
flutter pub get
flutter run -d chrome
```

## API endpoints
- GET /health
- GET /foods
- GET /foods/{id}
- GET /foods/search
- GET /foods/category/{category}
- GET /foods/season/{season}
- GET /foods/vitamin/{vitamin}
- GET /foods/mineral/{mineral}
- POST /admin/food
- PUT /admin/food/{id}
- DELETE /admin/food/{id}
