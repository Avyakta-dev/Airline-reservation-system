CREATE OR ALTER TRIGGER trg_CheckCapacity
ON TICKETS
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @total INT;
    DECLARE @max_capacity INT;
    DECLARE @flight_no CHAR(10);

    
    SELECT @flight_no = FlightNo FROM inserted;

    
    SELECT @total = COUNT(*) 
    FROM TICKETS 
    WHERE FlightNo = @flight_no;

    
    SELECT @max_capacity = a.Capacity 
    FROM AIRCRAFT a
    JOIN FLIGHTS f ON a.AircraftID = f.AircraftID
    WHERE f.FlightNo = @flight_no;

    
    IF @total >= @max_capacity
    BEGIN
        -- Block the insert and show error
        RAISERROR('Booking Failed: This flight is already at full capacity.', 16, 1);
    END
    ELSE
    BEGIN
        
        INSERT INTO TICKETS (TicketNo, SeatNo, FlightNo, PassengerID, BookingDate)
        SELECT TicketNo, SeatNo, FlightNo, PassengerID, BookingDate FROM inserted;
    END
END;
GO

/* TESTING THE TRIGGER

INSERT INTO AIRCRAFT (AircraftID, Model, Capacity, Airline) 
VALUES (999, 'Test Drone', 2, 'Test Air');

INSERT INTO FLIGHTS (FlightNo, Source, Destination, DepTime, ArrTime, Price, AircraftID) 
VALUES ('TEST101', 'BLR', 'BOM', '2026-05-01', '2026-05-01', 500.00, 999);


INSERT INTO TICKETS (TicketNo, SeatNo, FlightNo, PassengerID, BookingDate) 
VALUES (9001, '1A', 'TEST101', 1, '2026-04-20');


INSERT INTO TICKETS (TicketNo, SeatNo, FlightNo, PassengerID, BookingDate) 
VALUES (9002, '1B', 'TEST101', 2, '2026-04-20');


INSERT INTO TICKETS (TicketNo, SeatNo, FlightNo, PassengerID, BookingDate) 
VALUES (9003, '1C', 'TEST101', 3, '2026-04-20');

*/