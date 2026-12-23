CREATE TABLE employes (
    empno NUMBER PRIMARY KEY,
    nom VARCHAR2(30),
    poste VARCHAR2(30),
    salaire NUMBER,
    deptno NUMBER
);

INSERT INTO employes VALUES (7788, 'SCOTT', 'ANALYST', 3000, 20);
INSERT INTO employes VALUES (7369, 'SMITH', 'CLERK', 800, 20);
INSERT INTO employes VALUES (7839, 'ALLEN', 'SALESMAN', 1600, 30);
COMMIT;

DECLARE
  v_prime NUMBER;
  v_revenu NUMBER;
  c_taux NUMBER := 0.08;
  v_salaire employes.salaire%TYPE;

BEGIN
  select salaire into v_salaire
  from employes
  where empno = 7788;

  v_prime := v_salaire * c_taux;
  v_revenu := v_salaire + v_prime;

  DBMS_OUTPUT.PUT_LINE('Salaire: ' || v_salaire);
  DBMS_OUTPUT.PUT_LINE('Prime annuelle: ' || v_prime);
  DBMS_OUTPUT.PUT_LINE('Revenu: ' || v_revenu);

END;
/
