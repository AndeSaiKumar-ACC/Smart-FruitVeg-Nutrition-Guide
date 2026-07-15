import json
import os
import sqlite3
from typing import Any, Optional

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
DATA_FILE = os.path.join(BASE_DIR, "data", "sample_foods.json")
DB_FILE = os.path.join(BASE_DIR, "data", "nutrition.db")


def get_connection() -> sqlite3.Connection:
    conn = sqlite3.connect(DB_FILE)
    conn.row_factory = sqlite3.Row
    return conn


def initialize_database() -> None:
    conn = get_connection()
    conn.execute(
        """
        CREATE TABLE IF NOT EXISTS foods (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            scientific_name TEXT,
            category TEXT,
            season TEXT,
            color TEXT,
            country TEXT,
            availability TEXT,
            image TEXT,
            description TEXT,
            calories REAL,
            protein REAL,
            carbohydrates REAL,
            fat REAL,
            fiber REAL,
            sugar REAL,
            water_content REAL,
            glycemic_index TEXT,
            vitamins TEXT,
            minerals TEXT,
            health_benefits TEXT,
            storage_tips TEXT,
            preparation_tips TEXT,
            recipes TEXT,
            nutrient_gap TEXT,
            cautions TEXT,
            payload TEXT
        )
        """
    )
    conn.commit()

    count = conn.execute("SELECT COUNT(*) FROM foods").fetchone()[0]
    if count == 0:
        with open(DATA_FILE, "r", encoding="utf-8") as handle:
            rows = json.load(handle)
        for item in rows:
            conn.execute(
                """
                INSERT INTO foods (
                    id, name, scientific_name, category, season, color, country, availability,
                    image, description, calories, protein, carbohydrates, fat, fiber, sugar,
                    water_content, glycemic_index, vitamins, minerals, health_benefits,
                    storage_tips, preparation_tips, recipes, nutrient_gap, cautions, payload
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    item["id"],
                    item["name"],
                    item.get("scientificName"),
                    item.get("category"),
                    item.get("season"),
                    item.get("color"),
                    item.get("country"),
                    item.get("availability"),
                    item.get("image"),
                    item.get("description"),
                    item.get("calories"),
                    item.get("protein"),
                    item.get("carbohydrates"),
                    item.get("fat"),
                    item.get("fiber"),
                    item.get("sugar"),
                    item.get("waterContent"),
                    item.get("glycemicIndex"),
                    json.dumps(item.get("vitamins", {})),
                    json.dumps(item.get("minerals", {})),
                    json.dumps(item.get("healthBenefits", [])),
                    json.dumps(item.get("storageTips", [])),
                    json.dumps(item.get("preparationTips", [])),
                    json.dumps(item.get("recipes", [])),
                    json.dumps(item.get("nutrientGap", [])),
                    json.dumps(item.get("cautions", [])),
                    json.dumps(item),
                ),
            )
        conn.commit()
    conn.close()


def row_to_dict(row: sqlite3.Row) -> dict[str, Any]:
    payload = json.loads(row["payload"]) if row["payload"] else {}
    return {
        **payload,
        "vitamins": json.loads(row["vitamins"] or "{}"),
        "minerals": json.loads(row["minerals"] or "{}"),
        "healthBenefits": json.loads(row["health_benefits"] or "[]"),
        "storageTips": json.loads(row["storage_tips"] or "[]"),
        "preparationTips": json.loads(row["preparation_tips"] or "[]"),
        "recipes": json.loads(row["recipes"] or "[]"),
        "nutrientGap": json.loads(row["nutrient_gap"] or "[]"),
        "cautions": json.loads(row["cautions"] or "[]"),
    }


def get_all_foods() -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute("SELECT * FROM foods ORDER BY name").fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def get_food_by_id(food_id: str) -> Optional[dict[str, Any]]:
    conn = get_connection()
    row = conn.execute("SELECT * FROM foods WHERE id = ?", (food_id,)).fetchone()
    conn.close()
    return row_to_dict(row) if row else None


def search_foods(query: str) -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute(
        "SELECT * FROM foods WHERE lower(name) LIKE ? OR lower(scientific_name) LIKE ? OR lower(description) LIKE ? ORDER BY name",
        (f"%{query.lower()}%", f"%{query.lower()}%", f"%{query.lower()}%"),
    ).fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def get_foods_by_category(category: str) -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute("SELECT * FROM foods WHERE lower(category) = ? ORDER BY name", (category.lower(),)).fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def get_foods_by_season(season: str) -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute("SELECT * FROM foods WHERE lower(season) = ? ORDER BY name", (season.lower(),)).fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def get_foods_by_vitamin(vitamin: str) -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute("SELECT * FROM foods WHERE lower(vitamins) LIKE ? ORDER BY name", (f"%{vitamin.lower()}%",)).fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def get_foods_by_mineral(mineral: str) -> list[dict[str, Any]]:
    conn = get_connection()
    rows = conn.execute("SELECT * FROM foods WHERE lower(minerals) LIKE ? ORDER BY name", (f"%{mineral.lower()}%",)).fetchall()
    conn.close()
    return [row_to_dict(row) for row in rows]


def create_food(payload: dict[str, Any]) -> dict[str, Any]:
    conn = get_connection()
    conn.execute(
        """
        INSERT INTO foods (
            id, name, scientific_name, category, season, color, country, availability,
            image, description, calories, protein, carbohydrates, fat, fiber, sugar,
            water_content, glycemic_index, vitamins, minerals, health_benefits,
            storage_tips, preparation_tips, recipes, nutrient_gap, cautions, payload
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """,
        (
            payload["id"], payload["name"], payload.get("scientificName"), payload.get("category"), payload.get("season"),
            payload.get("color"), payload.get("country"), payload.get("availability"), payload.get("image"),
            payload.get("description"), payload.get("calories"), payload.get("protein"), payload.get("carbohydrates"),
            payload.get("fat"), payload.get("fiber"), payload.get("sugar"), payload.get("waterContent"),
            payload.get("glycemicIndex"), json.dumps(payload.get("vitamins", {})), json.dumps(payload.get("minerals", {})),
            json.dumps(payload.get("healthBenefits", [])), json.dumps(payload.get("storageTips", [])),
            json.dumps(payload.get("preparationTips", [])), json.dumps(payload.get("recipes", [])),
            json.dumps(payload.get("nutrientGap", [])), json.dumps(payload.get("cautions", [])), json.dumps(payload),
        ),
    )
    conn.commit()
    conn.close()
    return payload


def update_food(food_id: str, payload: dict[str, Any]) -> dict[str, Any]:
    conn = get_connection()
    conn.execute(
        """
        UPDATE foods SET name=?, scientific_name=?, category=?, season=?, color=?, country=?, availability=?, image=?, description=?,
        calories=?, protein=?, carbohydrates=?, fat=?, fiber=?, sugar=?, water_content=?, glycemic_index=?, vitamins=?, minerals=?,
        health_benefits=?, storage_tips=?, preparation_tips=?, recipes=?, nutrient_gap=?, cautions=?, payload=? WHERE id=?
        """,
        (
            payload["name"], payload.get("scientificName"), payload.get("category"), payload.get("season"), payload.get("color"),
            payload.get("country"), payload.get("availability"), payload.get("image"), payload.get("description"),
            payload.get("calories"), payload.get("protein"), payload.get("carbohydrates"), payload.get("fat"), payload.get("fiber"),
            payload.get("sugar"), payload.get("waterContent"), payload.get("glycemicIndex"), json.dumps(payload.get("vitamins", {})),
            json.dumps(payload.get("minerals", {})), json.dumps(payload.get("healthBenefits", [])), json.dumps(payload.get("storageTips", [])),
            json.dumps(payload.get("preparationTips", [])), json.dumps(payload.get("recipes", [])), json.dumps(payload.get("nutrientGap", [])),
            json.dumps(payload.get("cautions", [])), json.dumps(payload), food_id,
        ),
    )
    conn.commit()
    conn.close()
    return payload


def delete_food(food_id: str) -> None:
    conn = get_connection()
    conn.execute("DELETE FROM foods WHERE id = ?", (food_id,))
    conn.commit()
    conn.close()
