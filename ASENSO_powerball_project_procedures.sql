USE powerball_project;

DROP PROCEDURE IF EXISTS sp_get_drawings_by_min_jackpot;
DELIMITER $$

CREATE PROCEDURE sp_get_drawings_by_min_jackpot(IN min_jackpot DECIMAL(16,2))
BEGIN
    SELECT
        drawing_id,
        draw_date,
        jackpot
    FROM drawing
    WHERE jackpot >= min_jackpot;
END $$

DELIMITER ;

CALL sp_get_drawings_by_min_jackpot(120000000);



DROP PROCEDURE IF EXISTS sp_get_winners_by_state;
DELIMITER $$

CREATE PROCEDURE sp_get_winners_by_state(IN stateName VARCHAR(50))
BEGIN
    SELECT
        w.winner_id,
        s.state_name,
        w.num_winner_statewide,
        w.prize_share
    FROM winner w
    JOIN state s ON w.state_id = s.state_id
    WHERE s.state_name = stateName;
END $$

DELIMITER ;

CALL sp_get_winners_by_state('Maryland');
