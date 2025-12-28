from fastapi import FastAPI
from fastapi import status
from pydantic import BaseModel


class Item(BaseModel):
    name: str
    description: str | None = None
    price: float
    in_stock: bool = True


app = FastAPI(
    title="Project Template API",
    version="0.1.0",
    description="Example FastAPI application showcasing project structure.",
)


@app.get("/health", status_code=status.HTTP_200_OK)
def healthcheck() -> dict[str, str]:
    return {"status": "ok"}


@app.post("/items", response_model=Item, status_code=status.HTTP_201_CREATED)
def create_item(item: Item) -> Item:
    return item
