
SET ROLE group3;
SET search_path TO group3;

BEGIN;

CREATE TABLE teams (
    team_id TEXT PRIMARY KEY,
    team_name TEXT NOT NULL,
    conference TEXT,
    division TEXT
);

CREATE TABLE players (
    player_id TEXT PRIMARY KEY,
    player_name TEXT NOT NULL,
    position TEXT,
    college TEXT
);

CREATE TABLE games (
    game_id TEXT PRIMARY KEY,
    season INTEGER NOT NULL,
    week INTEGER NOT NULL,
    game_type TEXT NOT NULL,
    game_date DATE,
    home_team_id TEXT NOT NULL REFERENCES teams(team_id),
    away_team_id TEXT NOT NULL REFERENCES teams(team_id),
    home_score INTEGER,
    away_score INTEGER,

    CHECK (home_team_id <> away_team_id)
);

CREATE TABLE weekly_player_stats (
    player_id TEXT REFERENCES players(player_id),
    game_id TEXT REFERENCES games(game_id),
    team_id TEXT NOT NULL REFERENCES teams(team_id),

    passing_yards INTEGER,
    rushing_yards INTEGER,
    receiving_yards INTEGER,

    passing_tds INTEGER,
    rushing_tds INTEGER,
    receiving_tds INTEGER,

    receptions INTEGER,
    attempts INTEGER,
    completions INTEGER,
    carries INTEGER,
    targets INTEGER,

    PRIMARY KEY (player_id, game_id)
);

CREATE TABLE saved_comparisons (
    comparison_id SERIAL PRIMARY KEY,
    comparison_name TEXT NOT NULL,

    player1_id TEXT NOT NULL REFERENCES players(player_id),
    player2_id TEXT NOT NULL REFERENCES players(player_id),

    season INTEGER NOT NULL,
    statistic TEXT NOT NULL,

    CHECK (player1_id <> player2_id),

    CHECK (statistic IN (
        'passing_yards',
        'rushing_yards',
        'receiving_yards'
    ))
);

COMMIT;
