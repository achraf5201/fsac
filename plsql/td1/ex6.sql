CREATE TABLE departements (
    deptno NUMBER PRIMARY KEY,
    nom VARCHAR2(30),
    localisation VARCHAR2(50)
);

INSERT INTO departements
VALUES (10, 'COMPTABILITE', 'PARIS');
INSERT INTO departements
VALUES (20, 'RECHERCHE', 'LYON');
INSERT INTO departements
VALUES (30, 'VENTES', 'MARSEILLE');
INSERT INTO departements
VALUES (40, 'PRODUCTION', 'RABAT');
COMMIT;

DECLARE
  v_deptno departements.deptno%TYPE;
  v_nom departements.nom%TYPE;
  v_localisation departements.localisation%TYPE;

BEGIN
  select deptno, nom, localisation
  into v_deptno, v_nom, v_localisation
  from departements
  where deptno = 20;

  DBMS_OUTPUT.PUT_LINE('Département: ' || v_nom);
  DBMS_OUTPUT.PUT_LINE('Localisation: ' || v_localisation);

END;
/
