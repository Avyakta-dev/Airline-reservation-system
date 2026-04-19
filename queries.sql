SELECT FName, LName, 'Has Ticket' AS Status
FROM PASSENGERS p
WHERE EXISTS (
    SELECT *
    FROM TICKETS t
    WHERE t.PassengerID = p.PassengerID
)
UNION
SELECT FName, LName, 'No Ticket' AS Status
FROM PASSENGERS p
WHERE NOT EXISTS (
    SELECT *
    FROM TICKETS t
    WHERE t.PassengerID = p.PassengerID
);



SELECT P.FName, P.LName, F.FlightNo, F.Source, F.Destination
FROM PASSENGERS P
JOIN TICKETS T ON P.PassengerID = T.PassengerID
JOIN FLIGHTS F ON T.FlightNo = F.FlightNo;



UPDATE TICKETS SET PassengerID = 10 WHERE TicketNo = 5003;
UPDATE TICKETS SET PassengerID = 2 WHERE TicketNo IN (5004, 5005, 5006);

SELECT PassengerID
FROM TICKETS
GROUP BY PassengerID
HAVING COUNT(*) > ANY
(
   SELECT COUNT(*)
   FROM TICKETS
   WHERE PassengerID = 1
);



SELECT T.PassengerID,
       SUM(P.Amount) AS TotalSpent
FROM TICKETS T
JOIN PAYMENT P ON T.TicketNo = P.TicketNo
GROUP BY T.PassengerID
HAVING SUM(P.Amount) >
(
  SELECT AVG(TotalAmount)
  FROM (
      SELECT SUM(P2.Amount) AS TotalAmount
      FROM TICKETS T2
      JOIN PAYMENT P2 ON T2.TicketNo=P2.TicketNo
      GROUP BY T2.PassengerID
  ) X
);



SELECT F.FlightNo,
       SUM(P.Amount) AS Revenue
FROM FLIGHTS F
JOIN TICKETS T ON F.FlightNo=T.FlightNo
JOIN PAYMENT P ON T.TicketNo=P.TicketNo
GROUP BY F.FlightNo
ORDER BY Revenue DESC;



SELECT FName, LName
FROM PASSENGERS
WHERE PassengerID IN (
    SELECT PassengerID
    FROM TICKETS
    WHERE FlightNo IN (
        SELECT FlightNo
        FROM FLIGHTS
        WHERE Source = (
            SELECT AirportCode
            FROM AIRPORT
            WHERE City = 'Bangalore'
        )
    )
);
