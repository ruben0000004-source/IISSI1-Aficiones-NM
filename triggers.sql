USE hobbies_nm_db;

-- RA03

DELIMITER //

CREATE OR REPLACE TRIGGER t_ra03
BEFORE INSERT OR UPDATE ON users_hobbies
FOR EACH ROW
BEGIN
	DECLARE v_horas_totales INT;
	
	SELECT COALESCE(SUM(horas_semanales),0) INTO v_horas_totales
	FROM users_hobbies uh
	WHERE uh.user_id = NEW.user_id AND NOT (uh.hobby_id <=> OLD.hobby_id);
	
	IF (v_horas_totales + NEW.horas_semanales) > 30 THEN
		SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'RA03: No puede dedicar más de 30 horas semanales a sus aficiones';
	END IF;
	
END //
DELIMITER ;

-- RA04

DELIMITER //

CREATE OR REPLACE TRIGGER t_ra_04
BEFORE INSERT OR UPDATE ON users_hobbies
FOR EACH ROW
BEGIN
	DECLARE v_contador_expertos INT;
	
	SELECT COUNT(hobby_id) INTO v_contador_expertos
	FROM users_hobbies uh
	WHERE uh.user_id = NEW.user_id AND NOT (uh.hobby_id <=> OLD.hobby_id) AND uh.nivel = 'EXPERTO';
	
	IF(v_contador_expertos) >= 2 AND NEW.nivel = 'EXPERTO' THEN
		SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'RA04: No se puede ser experto en más de 2 aficiones';
	END IF;

END //
DELIMITER ;


































