from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from app.database import (
    create_food,
    delete_food,
    get_all_foods,
    get_food_by_id,
    get_foods_by_category,
    get_foods_by_mineral,
    get_foods_by_season,
    get_foods_by_vitamin,
    initialize_database,
    search_foods,
    update_food,
)

app = FastAPI(title="Smart FruitVeg Nutrition Guide API")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

initialize_database()


@app.get("/")
def root() -> dict[str, object]:
    return {
        "message": "Smart FruitVeg Nutrition Guide API is running",
        "endpoints": ["/health", "/foods", "/docs"],
    }


@app.get("/health")
def health_check() -> dict[str, str]:
    return {"status": "ok"}


@app.get("/foods")
def list_foods() -> list[dict]:
    return get_all_foods()


@app.get("/foods/search")
def search_food(query: str = Query(default="")) -> list[dict]:
    return search_foods(query)


@app.get("/foods/{food_id}")
def get_food(food_id: str) -> dict:
    food = get_food_by_id(food_id)
    if not food:
        raise HTTPException(status_code=404, detail="Food not found")
    return food


@app.get("/foods/category/{category}")
def foods_by_category(category: str) -> list[dict]:
    return get_foods_by_category(category)


@app.get("/foods/season/{season}")
def foods_by_season(season: str) -> list[dict]:
    return get_foods_by_season(season)


@app.get("/foods/vitamin/{vitamin}")
def foods_by_vitamin(vitamin: str) -> list[dict]:
    return get_foods_by_vitamin(vitamin)


@app.get("/foods/mineral/{mineral}")
def foods_by_mineral(mineral: str) -> list[dict]:
    return get_foods_by_mineral(mineral)


@app.post("/admin/food", status_code=201)
def add_food(payload: dict) -> dict:
    return create_food(payload)


@app.put("/admin/food/{food_id}")
def edit_food(food_id: str, payload: dict) -> dict:
    return update_food(food_id, payload)


@app.delete("/admin/food/{food_id}")
def remove_food(food_id: str) -> dict[str, str]:
    delete_food(food_id)
    return {"message": "Food deleted"}
