import os
from fastapi import FastAPI, Form
from fastapi.responses import JSONResponse
from pydantic import BaseModel
from dotenv import load_dotenv
from fastapi.middleware.cors import CORSMiddleware
from openai import OpenAI

# Load environment variables from .env file
load_dotenv()

# OpenRouter API setup
client = OpenAI(
    base_url="https://openrouter.ai/api/v1",
    api_key=os.getenv("OPENROUTER_API_KEY")  # Your OpenRouter API key here
)

MODEL = "openai/gpt-4.1"

# FastAPI app initializationQA
app = FastAPI()

# Enable CORS
app.add_middleware(
    CORSMiddleware,
    allow_methods=["*"],
    allow_credentials=True,
    allow_headers=["*"],
    allow_origins=["*"],
)

# === Response Models ===

class ImageResponse(BaseModel):
    suggestions: str

class CropBotResponse(BaseModel):  # Renamed
    response: str

class WeatherInsightsResponse(BaseModel):
    insights: str

# === Tomato and Crop Leaf Diagnosis ===

def generate_suggestions(image_url):
    prompt = f"Please analyze the condition of this crop leaf from the image: {image_url}"
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are a helpful crop plant doctor that provides suggestions based on images of crop leaves, especially tomato and other common crops."
            },
            {
                "role": "user",
                "content": prompt
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

@app.post("/analyze-crop-leaf", response_model=ImageResponse)  # Renamed endpoint
async def analyze_crop_leaf(image_url: str = Form(...)):
    suggestions = generate_suggestions(image_url)
    return JSONResponse(content={"suggestions": suggestions})


# === Tomato and Crop Chatbot ===

def generate_cropbot_response(user_input):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert chatbot (tomato and crop bot) that provides advice and information to farmers about tomato and other crop farming only. Do not respond to anything outside the context of crop farming."
            },
            {
                "role": "user",
                "content": user_input
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

@app.post("/cropbot-chat", response_model=CropBotResponse)  # Renamed endpoint and response model
async def cropbot_chat(query: str = Form(...)):
    chatbot_response = generate_cropbot_response(query)
    return JSONResponse(content={"response": chatbot_response})


# === Weather-Based Advice for Tomato Farmers ===

def generate_overall_recommendation(temperature, humidity, windspeed, pressure):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that provides overall recommendations for tomato farmers based on weather data."
            },
            {
                "role": "user",
                "content": f"The current weather conditions are: Temperature: {temperature}°C, Humidity: {humidity}%, Wind Speed: {windspeed} m/s, Pressure: {pressure} hPa."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

def generate_temperature_recommendation(temperature):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that provides tomato farming advice based on temperature."
            },
            {
                "role": "user",
                "content": f"The current temperature is {temperature}°C."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

def generate_humidity_recommendation(humidity):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that provides tomato farming advice based on humidity."
            },
            {
                "role": "user",
                "content": f"The current humidity level is {humidity}%."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

def generate_pressure_recommendation(pressure):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that provides tomato farming advice based on atmospheric pressure."
            },
            {
                "role": "user",
                "content": f"The current pressure is {pressure} hPa."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

def generate_windspeed_recommendation(windspeed):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that provides tomato farming advice based on wind speed."
            },
            {
                "role": "user",
                "content": f"The current wind speed is {windspeed} m/s."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

def generate_spraying_or_fertilizer_advice(temperature, humidity, windspeed, pressure):
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": "You are an agriculture expert that advises tomato farmers on whether it is a good time for spraying or applying fertilizer based on weather conditions."
            },
            {
                "role": "user",
                "content": f"The current weather conditions are: Temperature: {temperature}°C, Humidity: {humidity}%, Wind Speed: {windspeed} m/s, Pressure: {pressure} hPa. Please advise if it is a good time for spraying or applying fertilizer."
            }
        ],
        temperature=0.0,
    )
    return response.choices[0].message.content

@app.post("/overall-recommendation", response_model=WeatherInsightsResponse)
async def overall_recommendation(
    temperature: float = Form(...),
    humidity: float = Form(...),
    windspeed: float = Form(...),
    pressure: float = Form(...)
):
    insights = generate_overall_recommendation(temperature, humidity, windspeed, pressure)
    return JSONResponse(content={"insights": insights})

@app.post("/temperature-recommendation", response_model=WeatherInsightsResponse)
async def temperature_recommendation(temperature: float = Form(...)):
    insights = generate_temperature_recommendation(temperature)
    return JSONResponse(content={"insights": insights})

@app.post("/humidity-recommendation", response_model=WeatherInsightsResponse)
async def humidity_recommendation(humidity: float = Form(...)):
    insights = generate_humidity_recommendation(humidity)
    return JSONResponse(content={"insights": insights})

@app.post("/pressure-recommendation", response_model=WeatherInsightsResponse)
async def pressure_recommendation(pressure: float = Form(...)):
    insights = generate_pressure_recommendation(pressure)
    return JSONResponse(content={"insights": insights})

@app.post("/windspeed-recommendation", response_model=WeatherInsightsResponse)
async def windspeed_recommendation(windspeed: float = Form(...)):
    insights = generate_windspeed_recommendation(windspeed)
    return JSONResponse(content={"insights": insights})

@app.post("/spraying-or-fertilizer-advice", response_model=WeatherInsightsResponse)
async def spraying_or_fertilizer_advice(
    temperature: float = Form(...),
    humidity: float = Form(...),
    windspeed: float = Form(...),
    pressure: float = Form(...)
):
    insights = generate_spraying_or_fertilizer_advice(temperature, humidity, windspeed, pressure)
    return JSONResponse(content={"insights": insights})
