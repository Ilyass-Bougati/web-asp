CREATE PROCEDURE ps_insert_formulaire
    @Nom     AS VARCHAR(30),
    @Prenom  AS VARCHAR(30),
    @Email   AS VARCHAR(50),
    @Gsm     AS VARCHAR(30),
    @Message AS VARCHAR(100)
AS
BEGIN
    INSERT INTO
        FORMULAIRES
    VALUES
        (
            @Nom,
            @Prenom,
            @Email,
            @Gsm,
            @Message
        )
END

CREATE PROCEDURE ps_getbyid
    @Id AS INT
AS
BEGIN
    SELECT
        *
    FROM
        FORMULAIRES
    WHERE
        id = @Id
END

CREATE PROCEDURE ps_getAll
AS
BEGIN
    SELECT
        *
    FROM
        FORMULAIRES
END

-- Form2025
-- Form.2025