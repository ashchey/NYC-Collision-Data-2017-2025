USE SideProjects;

Select
    Count(distinct(ContributingFactorVehicle1)),
    Count(*) As TotalCollisions,
    Sum(PedesInjuries + CycInjured + MotorInjured) As TotalInjuries,
    Sum(PedesFatalities + CycFatalities + MotorFatalities) AS TotalFatalities
From NYCCollisions;

select distinct(ContributingFactorVehicle1)
from NYCCollisions
Order By ContributingFactorVehicle1;

SELECT zipcode, count(*) as ZipCount
FROM NYCCollisions
GROUP BY ZipCode
Order By ZipCount desc;

SELECT TOP 20
	borough, StreetName, CrossStreet, COUNT(*) AS CollisionIntersect
FROM nyccollisions
WHERE Borough = 'Brooklyn'
  AND StreetName IS NOT NULL
  AND CrossStreet IS NOT NULL
GROUP BY borough, streetname, CrossStreet
ORDER BY CollisionIntersect DESC;

select borough, count(*) CrashCount
from nyccollisions
Where borough IS NOT NULL
group by borough
Order by CrashCount desc;

SELECT top 20
borough,
StreetName,
CrossStreet,
COUNT(*) AS CollisionIntersect
FROM nyccollisions
WHERE Borough = 'Brooklyn'
  AND StreetName IS NOT NULL
  AND CrossStreet IS NOT NULL
GROUP BY borough, streetname, CrossStreet
ORDER BY CollisionIntersect DESC;

SELECT ContributingFactorVehicle1, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle1
ORDER BY ReasonCount DESC;

SELECT YEAR(CrashDate) AS CrashYear,
       COUNT(*) AS NumCrashes
FROM nyccollisions
GROUP BY YEAR(CrashDate)
ORDER BY CrashYear;

SELECT borough, StreetName, COUNT(streetname) AS DistinctStreets
FROM nyccollisions
GROUP BY borough, streetname
ORDER BY DistinctStreets DESC;

SELECT ContributingFactorVehicle1, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle1
ORDER BY ReasonCount DESC;

SELECT TOP 20 ContributingFactorVehicle1, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle1
ORDER BY ReasonCount DESC;

SELECT ContributingFactorVehicle1, COUNT(*) AS BrooklynReasonCount
FROM NYCCollisions
WHERE borough = 'Brooklyn'
GROUP BY ContributingFactorVehicle1
ORDER BY BrooklynReasonCount DESC;

SELECT COUNT(*) AS HumanFactorReasonTotal
FROM NYCCollisions
WHERE ContributingFactorVehicle1 IN ('Driver Inattention/Distraction', 'Following Too Closely', 'Failure to Yield Right-of-Way', 'Passing or Lane Usage Improper', 
'Backing Unsafely', 'Passing Too Closely', 'Unsafe Lane Changing', 'Unsafe Speed', 'Turning Improperly', 'Driver Inexperience', 'Reaction to Uninvolved Vehicle', 'Alcohol Involvement','View Obstructed/Limited','Pedestrian/Bicyclist/Other Pedestrian Error/Confusion', 'Aggressive Driving/Road Rage', 'Fell Asleep', 'Passenger Distraction', 'Lost Consciousness', 'Illness', 'Failure to keep right', 'Fatigue/Drowsy', 'Drugs', 'Cell Phone (hand-Held)', 'Physical Disability', 'Using On Board Navigation Device', 'Eating or Drinking', 'Cell Phone (hands-free)', 'Texting', 'Listening/Using Headphones');

SELECT COUNT(*) AS BrooklynHumanFactorReasonTotal
FROM NYCCollisions
WHERE ContributingFactorVehicle1 IN ('Driver Inattention/Distraction', 'Following Too Closely', 'Failure to Yield Right-of-Way', 'Passing or Lane Usage Improper', 
'Backing Unsafely', 'Passing Too Closely', 'Unsafe Lane Changing', 'Unsafe Speed', 'Turning Improperly', 'Driver Inexperience', 'Reaction to Uninvolved Vehicle', 'Alcohol Involvement','View Obstructed/Limited','Pedestrian/Bicyclist/Other Pedestrian Error/Confusion', 'Aggressive Driving/Road Rage', 'Fell Asleep', 'Passenger Distraction', 'Lost Consciousness', 'Illness', 'Failure to keep right', 'Fatigue/Drowsy', 'Drugs', 'Cell Phone (hand-Held)', 'Physical Disability', 'Using On Board Navigation Device', 'Eating or Drinking', 'Cell Phone (hands-free)', 'Texting', 'Listening/Using Headphones')
    AND Borough = 'Brooklyn';

SELECT ContributingFactorVehicle2, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle2
ORDER BY ReasonCount DESC;

SELECT ContributingFactorVehicle3, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle3
ORDER BY ReasonCount DESC;

SELECT ContributingFactorVehicle4, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle4
ORDER BY ReasonCount DESC;

SELECT ContributingFactorVehicle5, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle5
ORDER BY ReasonCount DESC;

select 
	sum(NumberOfInjuries) AS TotalInj,
	SUM(NumberOfFatalities) AS TotalFatal,
	sum(PedesInjuries) AS PedesInjuries,
	sum(PedesFatalities) AS PedesFatalities,
	sum(CycInjured) AS CycInjured,
	SUm(cycfatalities) AS CycFatal,
	sum(motorinjured) AS MotInjured,
	Sum(motorfatalities) AS MotFatal
from nyccollisions;

SELECT TOP 20
	StreetName, CrossStreet, COUNT(*) AS CollisionIntersectCount, 
	ContributingFactorVehicle1, COUNT(*) AS ReasonCount1,
	ContributingFactorVehicle2, COUNT(*) AS ReasonCount2,
	ContributingFactorVehicle3, COUNT(*) AS ReasonCount3,
	ContributingFactorVehicle4, COUNT(*) AS ReasonCount4,
	ContributingFactorVehicle5, COUNT(*) AS ReasonCount5
FROM nyccollisions
WHERE Borough = 'Brooklyn'
  AND StreetName IS NOT NULL
  AND CrossStreet IS NOT NULL

GROUP BY borough, streetname, CrossStreet
ORDER BY CollisionIntersect DESC;


SELECT TOP 20 ContributingFactorVehicle1, COUNT(*) AS ReasonCount
FROM NYCcollisions
GROUP BY ContributingFactorVehicle1
ORDER BY ReasonCount DESC;

;WITH IntersectionList AS (
    SELECT * FROM (VALUES
        ('FLATBUSH AVENUE EXTENSION', 'TILLARY STREET'),
        ('ATLANTIC AVENUE', 'LOGAN STREET'),
        ('PENNSYLVANIA AVENUE', 'ATLANTIC AVENUE'),
        ('FLATBUSH AVENUE', 'AVENUE U'),
        ('ATLANTIC AVENUE', 'EASTERN PARKWAY'),
        ('PENNSYLVANIA AVENUE', 'LINDEN BOULEVARD'),
        ('WILLIAMSBURG STREET WEST', 'WYTHE AVENUE'),
        ('EASTERN PARKWAY', 'HOWARD AVENUE'),
        ('FLATBUSH AVENUE', 'AVENUE V'),
        ('ATLANTIC AVENUE', 'FLATBUSH AVENUE'),
        ('ADAMS STREET', 'TILLARY STREET'),
        ('PENNSYLVANIA AVENUE', 'JAMAICA AVENUE'),
        ('ATLANTIC AVENUE', 'GEORGIA AVENUE'),
        ('FLATBUSH AVENUE EXTENSION', 'MYRTLE AVENUE'),
        ('ATLANTIC AVENUE', 'ROCKAWAY AVENUE'),
        ('65 STREET', '7 AVENUE'),
        ('ATLANTIC AVENUE', 'BOERUM PLACE')
    ) v(StreetA, StreetB)
),
CrashesAtThoseIntersections AS (
    SELECT
        c.*,
        CASE WHEN c.StreetName <= c.CrossStreet THEN c.StreetName ELSE c.CrossStreet END AS KeyStreet1,
        CASE WHEN c.StreetName <= c.CrossStreet THEN c.CrossStreet ELSE c.StreetName END AS KeyStreet2
    FROM NYCCollisions c
    WHERE c.Borough = 'BROOKLYN'
      AND c.StreetName IS NOT NULL
      AND c.CrossStreet IS NOT NULL
),
KeysToMatch AS (
    SELECT
        CASE WHEN StreetA <= StreetB THEN StreetA ELSE StreetB END AS KeyStreet1,
        CASE WHEN StreetA <= StreetB THEN StreetB ELSE StreetA END AS KeyStreet2
    FROM IntersectionList
),
AllFactors AS (
    SELECT
        ca.KeyStreet1 AS Street1,
        ca.KeyStreet2 AS Street2,
        v.Factor
    FROM CrashesAtThoseIntersections ca
    INNER JOIN KeysToMatch k
        ON ca.KeyStreet1 = k.KeyStreet1
       AND ca.KeyStreet2 = k.KeyStreet2
    CROSS APPLY (VALUES
        (ca.ContributingFactorVehicle1),
        (ca.ContributingFactorVehicle2),
        (ca.ContributingFactorVehicle3),
        (ca.ContributingFactorVehicle4),
        (ca.ContributingFactorVehicle5)
    ) v(Factor)
    WHERE v.Factor IS NOT NULL
      AND v.Factor <> 'Unspecified'
),
Counts AS (
    SELECT
        Street1,
        Street2,
        Factor,
        COUNT(*) AS FactorCount
    FROM AllFactors
    GROUP BY Street1, Street2, Factor
),
Ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY Street1, Street2
            ORDER BY FactorCount DESC
        ) AS rn
    FROM Counts
)
SELECT
    Street1,
    Street2,
    Factor AS ContributingFactor,
    FactorCount
FROM Ranked
WHERE rn <= 5
ORDER BY FactorCount DESC;


