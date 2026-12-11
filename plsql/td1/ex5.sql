SET SERVEROUTPUT ON;

DECLARE
    v_nombre NUMBER := 10;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Avant le bloc interne: ' || v_nombre);

    DECLARE
        v_nombre NUMBER := 20;
        v_resultat NUMBER;
    BEGIN
        v_resultat := v_nombre * 2;

        DBMS_OUTPUT.PUT_LINE('Dans le bloc interne: ' || v_nombre);
        DBMS_OUTPUT.PUT_LINE('Resultat: ' || v_resultat);
    END;

    DBMS_OUTPUT.PUT_LINE('Apres le bloc interne: ' || v_nombre);
END;
/