CREATE TABLE employes (
    empno NUMBER PRIMARY KEY,
    nom VARCHAR2(30),
    poste VARCHAR2(30),
    salaire NUMBER,
    embauche DATE,
    deptno NUMBER
);

INSERT INTO employes VALUES
(7788, 'SCOTT', 'ANALYST', 3000, TO_DATE('09/12/1982','DD/MM/YYYY'), 20);
INSERT INTO employes VALUES
(7369, 'SMITH', 'CLERK', 800, TO_DATE('17/12/1980','DD/MM/YYYY'), 20);
INSERT INTO employes VALUES
(7499, 'ALLEN', 'SALESMAN', 1600, TO_DATE('20/02/1981','DD/MM/YYYY'), 30);
INSERT INTO employes VALUES
(7521, 'WARD', 'SALESMAN', 1250, TO_DATE('22/02/1981','DD/MM/YYYY'), 30);
INSERT INTO employes VALUES
(7654, 'MARTIN', 'SALESMAN', 1250, TO_DATE('28/09/1981','DD/MM/YYYY'), 30);
INSERT INTO employes VALUES
(7698, 'BLAKE', 'MANAGER', 2850, TO_DATE('01/05/1981','DD/MM/YYYY'), 30);
INSERT INTO employes VALUES
(7839, 'KING', 'PRESIDENT', 5000, TO_DATE('17/11/1981','DD/MM/YYYY'), 10);
COMMIT;

DECLARE
  v_max NUMBER := 0;
  v_sum NUMBER := 0;
  v_moyen NUMBER;
  v_counter NUMBER := 0;


BEGIN
  FOR dep in (select salaire from employes where deptno = 30)
  LOOP
    v_sum := v_sum + dep.salaire;
    IF v_max < dep.salaire THEN
      v_max := dep.salaire;
    END IF;
    v_counter := v_counter + 1;
  END LOOP;

  v_moyen := v_sum / v_counter;

  DBMS_OUTPUT.PUT_LINE('sum: ' || v_sum);
  DBMS_OUTPUT.PUT_LINE('moyen: ' || v_moyen);
  DBMS_OUTPUT.PUT_LINE('max: ' || v_max);

END;
/
