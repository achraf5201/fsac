CREATE TABLE employes (
    empno NUMBER PRIMARY KEY,
    nom VARCHAR2(30),
    poste VARCHAR2(30),
    salaire NUMBER,
    embauche DATE,
    deptno NUMBER
);

INSERT INTO employes
VALUES (7788, 'SCOTT', 'ANALYST', 3000,
        TO_DATE('09/12/1982', 'DD/MM/YYYY'), 20);
INSERT INTO employes
VALUES (7369, 'SMITH', 'CLERK', 800,
        TO_DATE('17/12/1980', 'DD/MM/YYYY'), 20);
INSERT INTO employes
VALUES (7839, 'ALLEN', 'SALESMAN', 1600,
        TO_DATE('20/02/1981', 'DD/MM/YYYY'), 30);
COMMIT;

DECLARE
  v_message VARCHAR2(100);
  v_nom employes.nom%TYPE;
  v_embauche employes.embauche%TYPE;

BEGIN
  select nom, embauche INTO v_nom, v_embauche
  from employes
  where empno = 7839;
  v_message := 'Nom: ' || LOWER(v_nom) || ', date: ' || TO_CHAR(v_embauche, 'DD/MM/YYYY');
  DBMS_OUTPUT.PUT_LINE(v_message);

END;
/
