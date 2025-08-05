from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

import random

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class Joke(BaseModel):
    id: int
    joke: str
    
jokes = [
    Joke(id=1, joke="Why don't scientists trust atoms? Because they make up everything!"),
    Joke(id=2, joke="Why did the scarecrow win an award? Because he was outstanding in his field!"),
    Joke(id=3, joke="What do you call fake spaghetti? An impasta!"),
    Joke(id=4, joke="Why did the bicycle fall over? Because it was two-tired!"),
    Joke(id=5, joke="What do you call cheese that isn't yours? Nacho cheese!"),
    Joke(id=6, joke="Why don't skeletons fight each other? They don't have the guts!"),
    Joke(id=7, joke="What do you call a bear with no teeth? A gummy bear!"),
]

@app.get("/joke", response_model=Joke)
async def get_joke():
    return random.choice(jokes)