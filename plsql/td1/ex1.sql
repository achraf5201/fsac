DECLARE
    v_name VARCHAR2(30) := 'DUPONT';
    v_salaire NUMBER := 8500;
    c_taux NUMBER := 0.10;
    v_prime NUMBER;
    v_total NUMBER;

BEGIN
  v_prime := v_salaire * c_taux;
  v_total := v_prime + v_salaire;
  DBMS_OUTPUT.PUT_LINE(v_prime);
  DBMS_OUTPUT.PUT_LINE(v_total);

END;
/
