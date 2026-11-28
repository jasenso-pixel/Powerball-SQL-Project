USE powerball_project;

DROP VIEW IF EXISTS vw_draws_above_avg_jackpot;
CREATE VIEW vw_draws_above_avg_jackpot AS
SELECT
    d.drawing_id,
    d.draw_date,
    d.jackpot,
    d.num_winners
FROM drawing d
WHERE d.jackpot >
    (SELECT AVG(jackpot) FROM drawing);



DROP VIEW IF EXISTS vw_winner_state_details;

CREATE VIEW vw_winner_state_details AS
SELECT
    w.winner_id,
    s.state_name,
    w.num_winner_statewide,
    w.prize_share
FROM winner w
JOIN state s ON w.state_id = s.state_id
WHERE w.prize_share > 0;



DROP VIEW IF EXISTS vw_total_winners_by_state;

CREATE VIEW vw_total_winners_by_state AS
SELECT
    s.state_name,
    COUNT(w.winner_id) AS total_winners
FROM state s
JOIN winner w ON s.state_id = w.state_id
GROUP BY s.state_name
HAVING COUNT(w.winner_id) >= 1;



DROP VIEW IF EXISTS vw_drawings_with_winners;
CREATE VIEW vw_drawings_with_winners AS
SELECT
    d.drawing_id,
    d.draw_date,
    d.jackpot
FROM drawing d
JOIN winner w ON d.drawing_id = w.drawing_id;





