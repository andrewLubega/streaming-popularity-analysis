# Streaming Popularity Analysis



## Question

Which track traits go with higher popularity on Spotify, and does the answer change by genre?

## Findings

**Genre goes with popularity more than any audio trait.**

- **Genre explains about 38% of the variation in popularity,** compared with about 4% for instrumentalness, the strongest trait overall.
- **The same trait can go either way.** Louder tracks tend to be more popular in k-pop (0.55) but less popular in Iranian music (-0.47), even though loudness looks weak overall (0.08).
- **Zero scores change the rankings.** Soul averages 23.1 with zero-popularity tracks and 50.7 without them. Pop-film and k-pop rank highest either way.

## Dashboard

[View the interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/mukisa.lubega/viz/WhatGoesWithPopularityonSpotify/SpotifyPopularity)

![Spotify popularity dashboard](images/dashboard.png)

## Dashboard

_Tableau Public link and screenshot to be added._

## Data

The Spotify Tracks Dataset by Maharshi Pandya, available on [Kaggle](https://www.kaggle.com/datasets/maharshipandya/-spotify-tracks-dataset). It has about 114,000 rows covering genre, length, audio features and a 0 to 100 popularity score. The raw file is not stored in this repo.

## Method

1. Check data quality, missing values and tracks with zero popularity
2. Separate tracks from genres, since one track can appear under several genres
3. Load both tables into SQLite and query them with SQL
4. Compare popularity by genre, length and explicit label
5. Measure how strongly each audio feature relates to popularity
6. Publish the results in a Tableau dashboard

## Limitations

- The data has roughly 1,000 tracks per genre, so results describe this sample, not all of Spotify.
- Popularity is based mostly on plays and how recent they are, so it favors current tracks.
- These are links, not causes.
- I kept 6,479 tracks with a score of 0 but reported genre averages both with and without them, since they cluster in a few genres.

## How to run

1. Clone this repo and create a virtual environment
2. Run `pip install -r requirements.txt`
3. Create a `data` folder and save the dataset in it as `spotify_tracks.csv`
4. Open the notebook in `notebooks/`
