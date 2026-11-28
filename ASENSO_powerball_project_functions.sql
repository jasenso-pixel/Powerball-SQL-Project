USE powerball_project;

DROP FUNCTION IF EXISTS fn_adjust_jackpot;
DELIMITER $$

CREATE FUNCTION fn_adjust_jackpot(
    base_jackpot DECIMAL(16,2),
    multiplier INT
)
RETURNS DECIMAL(16,2)
DETERMINISTIC
BEGIN
    RETURN base_jackpot * multiplier;
END $$

DELIMITER ;

SELECT fn_adjust_jackpot(100000000, 3);



DROP FUNCTION IF EXISTS fn_jackpot_level;
DELIMITER $$

CREATE FUNCTION fn_jackpot_level(jackpot DECIMAL(16,2))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF jackpot >= 120000000 THEN
        RETURN 'Very High';
    ELSEIF jackpot >= 100000000 THEN
        RETURN 'High';
    ELSE
        RETURN 'Normal';
    END IF;
END $$

DELIMITER ;

SELECT draw_date, fn_jackpot_level(jackpot) FROM drawing;
