CREATE OR ALTER PROCEDURE GetFlightsByRoute
    @src CHAR(3), 
    @dest CHAR(3)
AS
BEGIN
    SELECT FlightNo, Source, Destination, DepTime, ArrTime, Price
    FROM FLIGHTS
    WHERE Source = @src
      AND Destination = @dest;
END;
GO


EXEC GetFlightsByRoute 'BLR', 'BOM';