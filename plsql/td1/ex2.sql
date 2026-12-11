CREATE TABLE employes (
    empno NUMBER PRIMARY KEY,
    nom VARCHAR2(30),
    poste VARCHAR2(30),
    salaire NUMBER,
    deptno NUMBER
);

INSERT INTO employes VALUES (7788, 'SCOTT', 'ANALYST', 3000, 20);
INSERT INTO employes VALUES (7369, 'SMITH', 'CLERK', 800, 20);
INSERT INTO employes VALUES (7499, 'ALLEN', 'SALESMAN', 1600, 30);
COMMIT;

DECLARE
  v_nom employes.nom%TYPE;
  v_post employes.poste%TYPE;
  v_salaire employes.salaire%TYPE;
  v_nr employes.deptno%TYPE;

BEGIN
  select nom, poste, salaire, deptno
  into v_nom, v_post, v_salaire, v_nr
  from employes
  where empno = 7788;
  DBMS_OUTPUT.PUT_LINE(v_nom);
  DBMS_OUTPUT.PUT_LINE(v_post);
  DBMS_OUTPUT.PUT_LINE(v_salaire);
  DBMS_OUTPUT.PUT_LINE(v_nr);
END;
/
