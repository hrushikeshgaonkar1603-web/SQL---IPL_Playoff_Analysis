create database IPL_Playoffs_Analysis;
use IPL_playoffs_analysis;

CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100),
    team_short_name VARCHAR(10),
    home_city VARCHAR(50)
);

CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    player_name VARCHAR(100),
    nationality VARCHAR(50),
    player_role VARCHAR(30)
);

CREATE TABLE Seasons (
    season_id INT PRIMARY KEY,
    season_year INT,
    champion_team_id INT,
    runner_up_team_id INT,

    FOREIGN KEY (champion_team_id)
        REFERENCES Teams(team_id),

    FOREIGN KEY (runner_up_team_id)
        REFERENCES Teams(team_id)
);

CREATE TABLE Playoff_Matches (
    match_id INT PRIMARY KEY,
    season_id INT,
    match_date DATE,
    match_type VARCHAR(30),
    team1_id INT,
    team2_id INT,
    winner_team_id INT,
    venue VARCHAR(100),

    FOREIGN KEY (season_id)
        REFERENCES Seasons(season_id),

    FOREIGN KEY (team1_id)
        REFERENCES Teams(team_id),

    FOREIGN KEY (team2_id)
        REFERENCES Teams(team_id),

    FOREIGN KEY (winner_team_id)
        REFERENCES Teams(team_id)
);

CREATE TABLE Season_Awards (
    award_id INT PRIMARY KEY,
    season_id INT,
    player_id INT,
    team_id INT,
    award_type VARCHAR(20),
    runs_scored INT,
    wickets_taken INT,

    FOREIGN KEY (season_id)
        REFERENCES Seasons(season_id),

    FOREIGN KEY (player_id)
        REFERENCES Players(player_id),

    FOREIGN KEY (team_id)
        REFERENCES Teams(team_id)
);




insert into teams values (1, 'Chennai Super Kings', 'CSK', 'Chennai'),
(2, 'Delhi Capitals', 'DC', 'Delhi'),
(3, 'Gujarat Lions', 'GL', 'Rajkot'),
(4, 'Gujarat Titans', 'GT', 'Ahmedabad'),
(5, 'Kolkata Knight Riders', 'KKR', 'Kolkata'),
(6, 'Lucknow Super Giants', 'LSG', 'Lucknow'),
(7, 'Mumbai Indians', 'MI', 'Mumbai'),
(8, 'Punjab Kings', 'PBKS', 'Mohali'),
(9, 'Rajasthan Royals', 'RR', 'Jaipur'),
(10, 'Royal Challengers Bengaluru', 'RCB', 'Bengaluru'),
(11, 'Sunrisers Hyderabad', 'SRH', 'Hyderabad'),
(12, 'Rising Pune Supergiant', 'RPS', 'Pune');

select* from teams;

insert into seasons values (1, 2015, 7, 1),
(2, 2016, 11, 10),
(3, 2017, 7, 12),
(4, 2018, 1, 11),
(5, 2019, 7, 1),
(6, 2020, 7, 2),
(7, 2021, 1, 5),
(8, 2022, 4, 9),
(9, 2023, 1, 4),
(10, 2024, 5, 11),
(11, 2025, 10, 8);

select* from seasons;

insert into players values (1, 'David Warner', 'Australia', 'Batter'),
(2, 'Virat Kohli', 'India', 'Batter'),
(3, 'Kane Williamson', 'New Zealand', 'Batter'),
(4, 'KL Rahul', 'India', 'Wicketkeeper'),
(5, 'Ruturaj Gaikwad', 'India', 'Batter'),
(6, 'Jos Buttler', 'England', 'Wicketkeeper'),
(7, 'Shubman Gill', 'India', 'Batter'),
(8, 'Sai Sudharsan', 'India', 'Batter'),
(9, 'Dwayne Bravo', 'West Indies', 'All-rounder'),
(10, 'Bhuvneshwar Kumar', 'India', 'Bowler'),
(11, 'Andrew Tye', 'Australia', 'Bowler'),
(12, 'Imran Tahir', 'South Africa', 'Bowler'),
(13, 'Kagiso Rabada', 'South Africa', 'Bowler'),
(14, 'Harshal Patel', 'India', 'Bowler'),
(15, 'Yuzvendra Chahal', 'India', 'Bowler'),
(16, 'Mohammed Shami', 'India', 'Bowler'),
(17, 'Prasidh Krishna', 'India', 'Bowler');

select* from players;

insert into playoff_matches values (1, 1, '2015-05-19', 'Qualifier 1', 1, 7, 7, 'Wankhede Stadium, Mumbai'),
(2, 1, '2015-05-20', 'Eliminator', 10, 9, 10, 'MCA Stadium, Pune'),
(3, 1, '2015-05-22', 'Qualifier 2', 10, 1, 1, 'JSCA Stadium, Ranchi'),
(4, 1, '2015-05-24', 'Final', 7, 1, 7, 'Eden Gardens, Kolkata'),

(5, 2, '2016-05-24', 'Qualifier 1', 3, 10, 10, 'M. Chinnaswamy Stadium, Bengaluru'),
(6, 2, '2016-05-25', 'Eliminator', 11, 5, 11, 'Feroz Shah Kotla, Delhi'),
(7, 2, '2016-05-27', 'Qualifier 2', 3, 11, 11, 'MCA Stadium, Pune'),
(8, 2, '2016-05-29', 'Final', 10, 11, 11, 'M. Chinnaswamy Stadium, Bengaluru'),

(9, 3, '2017-05-16', 'Qualifier 1', 7, 12, 12, 'Wankhede Stadium, Mumbai'),
(10, 3, '2017-05-17', 'Eliminator', 11, 5, 5, 'M. Chinnaswamy Stadium, Bengaluru'),
(11, 3, '2017-05-19', 'Qualifier 2', 7, 5, 7, 'M. Chinnaswamy Stadium, Bengaluru'),
(12, 3, '2017-05-21', 'Final', 12, 7, 7, 'Rajiv Gandhi International Stadium, Hyderabad');

insert into playoff_matches values(13, 4, '2018-05-22', 'Qualifier 1', 11, 1, 1, 'Wankhede Stadium, Mumbai'),
(14, 4, '2018-05-23', 'Eliminator', 5, 9, 5, 'Eden Gardens, Kolkata'),
(15, 4, '2018-05-25', 'Qualifier 2', 11, 5, 11, 'Eden Gardens, Kolkata'),
(16, 4, '2018-05-27', 'Final', 11, 1, 1, 'Wankhede Stadium, Mumbai'),

(17, 5, '2019-05-07', 'Qualifier 1', 7, 1, 7, 'M. A. Chidambaram Stadium, Chennai'),
(18, 5, '2019-05-08', 'Eliminator', 2, 11, 2, 'ACA-VDCA Stadium, Visakhapatnam'),
(19, 5, '2019-05-10', 'Qualifier 2', 1, 2, 1, 'ACA-VDCA Stadium, Visakhapatnam'),
(20, 5, '2019-05-12', 'Final', 7, 1, 7, 'Rajiv Gandhi International Cricket Stadium, Hyderabad'),

(21, 6, '2020-11-05', 'Qualifier 1', 7, 2, 7, 'Dubai International Cricket Stadium, Dubai'),
(22, 6, '2020-11-06', 'Eliminator', 11, 10, 11, 'Sheikh Zayed Stadium, Abu Dhabi'),
(23, 6, '2020-11-08', 'Qualifier 2', 2, 11, 2, 'Sheikh Zayed Stadium, Abu Dhabi'),
(24, 6, '2020-11-10', 'Final', 7, 2, 7, 'Dubai International Cricket Stadium, Dubai');

insert into playoff_matches values (25, 7, '2021-10-10', 'Qualifier 1', 2, 1, 1, 'Dubai International Cricket Stadium, Dubai'),
(26, 7, '2021-10-11', 'Eliminator', 10, 5, 5, 'Sharjah Cricket Stadium, Sharjah'),
(27, 7, '2021-10-13', 'Qualifier 2', 2, 5, 5, 'Sharjah Cricket Stadium, Sharjah'),
(28, 7, '2021-10-15', 'Final', 1, 5, 1, 'Dubai International Cricket Stadium, Dubai'),

(29, 8, '2022-05-24', 'Qualifier 1', 4, 9, 4, 'Eden Gardens, Kolkata'),
(30, 8, '2022-05-25', 'Eliminator', 6, 10, 10, 'Eden Gardens, Kolkata'),
(31, 8, '2022-05-27', 'Qualifier 2', 9, 10, 9, 'Narendra Modi Stadium, Ahmedabad'),
(32, 8, '2022-05-29', 'Final', 4, 9, 4, 'Narendra Modi Stadium, Ahmedabad'),

(33, 9, '2023-05-23', 'Qualifier 1', 4, 1, 1, 'M. A. Chidambaram Stadium, Chennai'),
(34, 9, '2023-05-24', 'Eliminator', 6, 7, 7, 'M. A. Chidambaram Stadium, Chennai'),
(35, 9, '2023-05-26', 'Qualifier 2', 4, 7, 4, 'Narendra Modi Stadium, Ahmedabad'),
(36, 9, '2023-05-29', 'Final', 1, 4, 1, 'Narendra Modi Stadium, Ahmedabad');

insert into playoff_matches values (37, 10, '2024-05-21', 'Qualifier 1', 5, 11, 5, 'Narendra Modi Stadium, Ahmedabad'),
(38, 10, '2024-05-22', 'Eliminator', 9, 10, 10, 'Narendra Modi Stadium, Ahmedabad'),
(39, 10, '2024-05-24', 'Qualifier 2', 11, 9, 11, 'M. A. Chidambaram Stadium, Chennai'),
(40, 10, '2024-05-26', 'Final', 5, 11, 5, 'M. A. Chidambaram Stadium, Chennai'),

(41, 11, '2025-05-29', 'Qualifier 1', 8, 10, 10, 'New PCA Stadium, Mullanpur'),
(42, 11, '2025-05-30', 'Eliminator', 4, 7, 7, 'New PCA Stadium, Mullanpur'),
(43, 11, '2025-06-01', 'Qualifier 2', 7, 8, 8, 'Narendra Modi Stadium, Ahmedabad'),
(44, 11, '2025-06-03', 'Final', 10, 8, 10, 'Narendra Modi Stadium, Ahmedabad');

select * from playoff_matches;


insert into season_awards values (1, 1, 1, 11, 'Orange Cap', 562, null),
(2, 1, 9, 1, 'Purple Cap', null, 26),

(3, 2, 2, 10, 'Orange Cap', 973, null),
(4, 2, 10, 11, 'Purple Cap', null, 23),

(5, 3, 1, 11, 'Orange Cap', 641, null),
(6, 3, 10, 11, 'Purple Cap', null, 26),

(7, 4, 3, 11, 'Orange Cap', 735, null),
(8, 4, 11, 8, 'Purple Cap', null, 24),

(9, 5, 1, 11, 'Orange Cap', 692, null),
(10, 5, 12, 1, 'Purple Cap', null, 26),

(11, 6, 4, 8, 'Orange Cap', 670, null),
(12, 6, 13, 2, 'Purple Cap', null, 30),

(13, 7, 5, 1, 'Orange Cap', 635, null),
(14, 7, 14, 10, 'Purple Cap', null, 32),

(15, 8, 6, 9, 'Orange Cap', 863, null),
(16, 8, 15, 9, 'Purple Cap', null, 27),

(17, 9, 7, 4, 'Orange Cap', 890, null),
(18, 9, 16, 4, 'Purple Cap', null, 28),

(19, 10, 2, 10, 'Orange Cap', 741, null),
(20, 10, 14, 8, 'Purple Cap', null, 24),

(21, 11, 8, 4, 'Orange Cap', 759, null),
(22, 11, 17, 4, 'Purple Cap', null, 25);

select* from season_awards;

select count(*) from teams;

select count(*) from players;

select count(*) from seasons;

select count(*) from playoff_matches;

select count(*) from season_awards;





-- SUBQUERIES QUESTIONS

-- 1. Find Orange Cap winners who scored more than the average Orange Cap runs

select player_id, runs_scored
from season_awards
where award_type = 'Orange Cap'
and runs_scored> (select avg(runs_scored)
from season_awards
where award_type = 'Orange Cap');

-- 2. Display players who won the Orange Cap more than once.

select player_name
from players
where player_id in (select player_id
from season_awards
where award_type = 'Orange Cap'
group by player_id
having count(*) > 1);


-- 3. Display Orange Cap winners from seasons when Mumbai Indians were champions.

select player_id, runs_scored, season_id
from season_awards
where award_type ='Orange Cap'
and season_id in (select season_id
from seasons
where champion_team_id = 7);


-- 4. Display the Purple Cap winner(s) with the highest number of wickets across 2015–2025.

select player_id, wickets_taken, season_id
from season_awards
where award_type = 'Purple Cap' and wickets_taken = 
(select max(wickets_taken)
from season_awards
where award_type = 'Purple Cap');



-- joins Questions

-- 1. Display the player names and award types for all Orange Cap winners.

select players.player_name, season_awards.award_type from players
join season_awards on players.player_id = season_awards.player_id
where season_awards.award_type = 'Orange Cap';


-- 2. Display each playoff match’s season year, match type, and winning team name.

select seasons.season_year,
	playoff_matches.match_type,
	teams.team_name from playoff_matches
join seasons
on playoff_matches.season_id = seasons.season_id
join teams
on playoff_matches.winner_team_id = teams.team_id;


-- Display the season year, player name, and runs scored by each Orange Cap winner.

select seasons.season_year, players.player_name, season_awards.runs_scored 
from season_awards
join seasons
on season_awards.season_id = seasons.season_id
join players
on season_awards.player_id = players.player_id
where season_awards.award_type = 'Orange Cap';


--  View questions.

-- 1. Create a view showing the season year, player name, and runs scored by each Orange Cap winner.

create view orange_cap_winners as
select seasons.season_year,
players.player_name,
season_awards.runs_scored from season_awards
join seasons
on season_awards.season_id = seasons.season_id
join players
on season_awards.player_id = players.player_id
where season_awards.award_type = 'Orange Cap';

select* from orange_cap_winners;



-- 2. Create a view showing each playoff match’s season year, match type, and winning team name.

create view playoff_match_winners as
select seasons.season_year, playoff_matches.match_type, teams.team_name
from playoff_matches
join seasons
on playoff_matches.season_id = seasons.season_id
join teams
on playoff_matches.winner_team_id = teams.team_id;

select* from playoff_match_winners;


-- 3. Create a view showing the season year, player name, and wickets taken by each Purple Cap winner.

create view purple_cap_winners as
select seasons.season_year, players.player_name, season_awards.wickets_taken
from season_awards
join seasons
on season_awards.season_id = seasons.season_id
join players
on season_awards.player_id = players.player_id
where season_awards.award_type = 'Purple Cap';

select * from purple_cap_winners;


-- 4. Create a view showing the season year, match type, and venue of each playoff match.

create view playoff_match_details as
select seasons.season_year, playoff_matches.match_type, playoff_matches.venue
from playoff_matches
join seasons
on playoff_matches.season_id = seasons.season_id;

select * from playoff_match_details;
