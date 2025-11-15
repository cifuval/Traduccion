CREATE OR ALTER FUNCTION TraducirFrase
(
    @IdFrase INT,
    @IdIdiomaDestino INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT  
        Frase.Texto AS PalabraOriginal,
        Traduccion.Texto AS PalabraTraducida,
        @IdIdiomaDestino AS IdiomaDestino
    FROM Frase
    LEFT JOIN Traduccion 
        ON Traduccion.IdFrase = Frase.Id 
       AND Traduccion.IdIdioma = @IdIdiomaDestino
    WHERE Frase.Id = @IdFrase
);


