# Streaming Popularity Analysis

**Status:** In progress

## Question

Which track traits go with higher popularity on Spotify, and does the answer change by genre?

## Findings

_To be added when the analysis is complete._

- Strongest link to popularity:
- Weakest link to popularity:
- Main caveat:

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

_To be added._

## How to run

1. Clone this repo and create a virtual environment
2. Run `pip install -r requirements.txt`
3. Create a `data` folder and save the dataset in it as `spotify_tracks.csv`
4. Open the notebook in `notebooks/`
