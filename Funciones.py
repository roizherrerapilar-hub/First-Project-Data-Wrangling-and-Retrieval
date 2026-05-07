import pandas as pd

def extract_genres_regex(text):
    return re.findall(r"'name': '([^']+)'", text)

def get_movie_data(title):
    url = "https://www.omdbapi.com/"
    
    params = {
        "apikey": OMDB_API_KEY,
        "t": title
    }
    
    response = requests.get(url, params=params)
    data = response.json()
    
    return {
        "title": title,
        "imdbRating": data.get("imdbRating"),
        "imdbVotes": data.get("imdbVotes"),
        "Metascore": data.get("Metascore"),
        "Awards": data.get("Awards"),
        "imdbID": data.get("imdbID")
    }