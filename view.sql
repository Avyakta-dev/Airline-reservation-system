CREATE VIEW FlightBoardingDetails AS
SELECT T.TicketNo, P.FName, P.LName, F.FlightNo, F.Source, F.Destination, F.DepTime, T.SeatNo
FROM TICKETS T
JOIN PASSENGERS P ON T.PassengerID = P.PassengerID
JOIN FLIGHTS F ON T.FlightNo = F.FlightNo;

select * from FlightBoardingDetails;