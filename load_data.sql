-- Run from the project root in psql, after nfl.sql.
-- Temporary tables preserve original CSV columns for SQL cleaning.
\set ON_ERROR_STOP on
SET ROLE group3;
SET search_path TO group3;
BEGIN;

CREATE TEMP TABLE staging_teams (
    "team_abbr" TEXT,
    "team_name" TEXT,
    "team_id" TEXT,
    "team_nick" TEXT,
    "team_conf" TEXT,
    "team_division" TEXT,
    "team_color" TEXT,
    "team_color2" TEXT,
    "team_color3" TEXT,
    "team_color4" TEXT,
    "team_logo_wikipedia" TEXT,
    "team_logo_espn" TEXT,
    "team_wordmark" TEXT,
    "team_conference_logo" TEXT,
    "team_league_logo" TEXT,
    "team_logo_squared" TEXT
) ON COMMIT DROP;

\copy staging_teams FROM 'data/teams_colors_logos.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TEMP TABLE staging_players (
    "gsis_id" TEXT,
    "display_name" TEXT,
    "common_first_name" TEXT,
    "first_name" TEXT,
    "last_name" TEXT,
    "short_name" TEXT,
    "football_name" TEXT,
    "suffix" TEXT,
    "esb_id" TEXT,
    "nfl_id" TEXT,
    "pfr_id" TEXT,
    "pff_id" TEXT,
    "otc_id" TEXT,
    "espn_id" TEXT,
    "smart_id" TEXT,
    "birth_date" TEXT,
    "position_group" TEXT,
    "position" TEXT,
    "ngs_position_group" TEXT,
    "ngs_position" TEXT,
    "height" TEXT,
    "weight" TEXT,
    "headshot" TEXT,
    "college_name" TEXT,
    "college_conference" TEXT,
    "jersey_number" TEXT,
    "rookie_season" TEXT,
    "last_season" TEXT,
    "latest_team" TEXT,
    "status" TEXT,
    "ngs_status" TEXT,
    "ngs_status_short_description" TEXT,
    "years_of_experience" TEXT,
    "pff_position" TEXT,
    "pff_status" TEXT,
    "draft_year" TEXT,
    "draft_round" TEXT,
    "draft_pick" TEXT,
    "draft_team" TEXT
) ON COMMIT DROP;

\copy staging_players FROM 'data/players.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TEMP TABLE staging_games (
    "game_id" TEXT,
    "season" TEXT,
    "game_type" TEXT,
    "week" TEXT,
    "gameday" TEXT,
    "weekday" TEXT,
    "gametime" TEXT,
    "away_team" TEXT,
    "away_score" TEXT,
    "home_team" TEXT,
    "home_score" TEXT,
    "location" TEXT,
    "result" TEXT,
    "total" TEXT,
    "overtime" TEXT,
    "old_game_id" TEXT,
    "gsis" TEXT,
    "nfl_detail_id" TEXT,
    "pfr" TEXT,
    "pff" TEXT,
    "espn" TEXT,
    "ftn" TEXT,
    "away_rest" TEXT,
    "home_rest" TEXT,
    "away_moneyline" TEXT,
    "home_moneyline" TEXT,
    "spread_line" TEXT,
    "away_spread_odds" TEXT,
    "home_spread_odds" TEXT,
    "total_line" TEXT,
    "under_odds" TEXT,
    "over_odds" TEXT,
    "div_game" TEXT,
    "roof" TEXT,
    "surface" TEXT,
    "temp" TEXT,
    "wind" TEXT,
    "away_qb_id" TEXT,
    "home_qb_id" TEXT,
    "away_qb_name" TEXT,
    "home_qb_name" TEXT,
    "away_coach" TEXT,
    "home_coach" TEXT,
    "referee" TEXT,
    "stadium_id" TEXT,
    "stadium" TEXT
) ON COMMIT DROP;

\copy staging_games FROM 'data/games.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TEMP TABLE staging_stats (
    "player_id" TEXT,
    "player_name" TEXT,
    "player_display_name" TEXT,
    "position" TEXT,
    "position_group" TEXT,
    "headshot_url" TEXT,
    "season" TEXT,
    "week" TEXT,
    "season_type" TEXT,
    "game_id" TEXT,
    "team" TEXT,
    "opponent_team" TEXT,
    "completions" TEXT,
    "attempts" TEXT,
    "passing_yards" TEXT,
    "passing_tds" TEXT,
    "passing_interceptions" TEXT,
    "sacks_suffered" TEXT,
    "sack_yards_lost" TEXT,
    "sack_fumbles" TEXT,
    "sack_fumbles_lost" TEXT,
    "passing_air_yards" TEXT,
    "passing_yards_after_catch" TEXT,
    "passing_first_downs" TEXT,
    "passing_epa" TEXT,
    "passing_cpoe" TEXT,
    "passing_2pt_conversions" TEXT,
    "pacr" TEXT,
    "passing_10" TEXT,
    "passing_16" TEXT,
    "passing_20" TEXT,
    "passing_40" TEXT,
    "carries" TEXT,
    "rushing_yards" TEXT,
    "rushing_tds" TEXT,
    "rushing_fumbles" TEXT,
    "rushing_fumbles_lost" TEXT,
    "rushing_first_downs" TEXT,
    "rushing_epa" TEXT,
    "rushing_2pt_conversions" TEXT,
    "rushing_10" TEXT,
    "rushing_12" TEXT,
    "rushing_20" TEXT,
    "rushing_40" TEXT,
    "receptions" TEXT,
    "targets" TEXT,
    "receiving_yards" TEXT,
    "receiving_tds" TEXT,
    "receiving_fumbles" TEXT,
    "receiving_fumbles_lost" TEXT,
    "receiving_air_yards" TEXT,
    "receiving_yards_after_catch" TEXT,
    "receiving_first_downs" TEXT,
    "receiving_epa" TEXT,
    "receiving_2pt_conversions" TEXT,
    "receiving_10" TEXT,
    "receiving_16" TEXT,
    "receiving_20" TEXT,
    "receiving_40" TEXT,
    "racr" TEXT,
    "target_share" TEXT,
    "air_yards_share" TEXT,
    "wopr" TEXT,
    "special_teams_tds" TEXT,
    "def_tackles_solo" TEXT,
    "def_tackles_with_assist" TEXT,
    "def_tackle_assists" TEXT,
    "def_tackles_for_loss" TEXT,
    "def_tackles_for_loss_yards" TEXT,
    "def_fumbles_forced" TEXT,
    "def_sacks" TEXT,
    "def_sack_yards" TEXT,
    "def_qb_hits" TEXT,
    "def_interceptions" TEXT,
    "def_interception_yards" TEXT,
    "def_pass_defended" TEXT,
    "def_tds" TEXT,
    "def_fumbles" TEXT,
    "def_safeties" TEXT,
    "def_punt_blocks" TEXT,
    "def_pat_blocks" TEXT,
    "def_fg_blocks" TEXT,
    "def_2pt_atts" TEXT,
    "def_2pt_made" TEXT,
    "misc_yards" TEXT,
    "fumble_recovery_own" TEXT,
    "fumble_recovery_yards_own" TEXT,
    "fumble_recovery_opp" TEXT,
    "fumble_recovery_yards_opp" TEXT,
    "fumble_recovery_tds" TEXT,
    "penalties" TEXT,
    "penalty_yards" TEXT,
    "fumbles_forced_by_opp" TEXT,
    "fumbles_not_forced" TEXT,
    "fumbles_out_of_bounds" TEXT,
    "fumbles_total" TEXT,
    "fumbles_lost_total" TEXT,
    "punt_returns" TEXT,
    "punt_return_yards" TEXT,
    "kickoff_returns" TEXT,
    "kickoff_return_yards" TEXT,
    "fg_made" TEXT,
    "fg_att" TEXT,
    "fg_missed" TEXT,
    "fg_blocked" TEXT,
    "fg_long" TEXT,
    "fg_pct" TEXT,
    "fg_made_0_19" TEXT,
    "fg_made_20_29" TEXT,
    "fg_made_30_39" TEXT,
    "fg_made_40_49" TEXT,
    "fg_made_50_59" TEXT,
    "fg_made_60_" TEXT,
    "fg_missed_0_19" TEXT,
    "fg_missed_20_29" TEXT,
    "fg_missed_30_39" TEXT,
    "fg_missed_40_49" TEXT,
    "fg_missed_50_59" TEXT,
    "fg_missed_60_" TEXT,
    "fg_made_list" TEXT,
    "fg_missed_list" TEXT,
    "fg_blocked_list" TEXT,
    "fg_made_distance" TEXT,
    "fg_missed_distance" TEXT,
    "fg_blocked_distance" TEXT,
    "pat_made" TEXT,
    "pat_att" TEXT,
    "pat_missed" TEXT,
    "pat_blocked" TEXT,
    "pat_pct" TEXT,
    "gwfg_made" TEXT,
    "gwfg_att" TEXT,
    "gwfg_missed" TEXT,
    "gwfg_blocked" TEXT,
    "gwfg_distance" TEXT,
    "pt_att" TEXT,
    "pt_blocked" TEXT,
    "pt_long" TEXT,
    "pt_yards" TEXT,
    "pt_inside_20" TEXT,
    "pt_out_of_bounds" TEXT,
    "pt_downed" TEXT,
    "pt_touchback" TEXT,
    "pt_fair_caught" TEXT,
    "pt_returned" TEXT,
    "pt_return_yards" TEXT,
    "pt_return_tds" TEXT,
    "pt_net_yards" TEXT,
    "fantasy_points" TEXT,
    "fantasy_points_ppr" TEXT
) ON COMMIT DROP;

\copy staging_stats FROM 'data/stats_player_week_2024.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy staging_stats FROM 'data/stats_player_week_2025.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Record the missing IDs for the cleaning report.
SELECT COUNT(*) AS stats_missing_player_id
FROM staging_stats
WHERE player_id IS NULL OR TRIM(player_id) = '';

-- Keep only teams participating in the selected seasons.
INSERT INTO teams (team_id, team_name, conference, division)
SELECT team_abbr, team_name, team_conf, team_division
FROM staging_teams
WHERE team_abbr IN (
    SELECT home_team FROM staging_games WHERE season IN ('2024', '2025')
    UNION
    SELECT away_team FROM staging_games WHERE season IN ('2024', '2025')
);

-- Keep only identifiable players appearing in the selected seasons.
INSERT INTO players (player_id, player_name, position, college)
SELECT gsis_id, display_name, position, college_name
FROM staging_players
WHERE gsis_id IN (
    SELECT player_id FROM staging_stats
    WHERE season IN ('2024', '2025')
      AND player_id IS NOT NULL AND TRIM(player_id) <> ''
);

-- Filter historical schedules and convert text to appropriate types.
INSERT INTO games (game_id, season, week, game_type, game_date,
                   home_team_id, away_team_id, home_score, away_score)
SELECT game_id, CAST(season AS INTEGER), CAST(week AS INTEGER), game_type,
       CAST(gameday AS DATE), home_team, away_team,
       CAST(home_score AS INTEGER), CAST(away_score AS INTEGER)
FROM staging_games
WHERE season IN ('2024', '2025');

-- Exclude unidentified players and retain only relevant statistics.
INSERT INTO weekly_player_stats (
    player_id, game_id, team_id, passing_yards, rushing_yards,
    receiving_yards, passing_tds, rushing_tds, receiving_tds,
    receptions, attempts, completions, carries, targets
)
SELECT player_id, game_id, team,
       CAST(passing_yards AS INTEGER), CAST(rushing_yards AS INTEGER),
       CAST(receiving_yards AS INTEGER), CAST(passing_tds AS INTEGER),
       CAST(rushing_tds AS INTEGER), CAST(receiving_tds AS INTEGER),
       CAST(receptions AS INTEGER), CAST(attempts AS INTEGER),
       CAST(completions AS INTEGER), CAST(carries AS INTEGER),
       CAST(targets AS INTEGER)
FROM staging_stats
WHERE season IN ('2024', '2025')
  AND player_id IS NOT NULL AND TRIM(player_id) <> '';

COMMIT;
