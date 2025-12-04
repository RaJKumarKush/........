CREATE TABLE State (
    StateId INT PRIMARY KEY IDENTITY(1,1),
    StateName VARCHAR(50) NOT NULL
);

CREATE TABLE City (
    CityId INT PRIMARY KEY IDENTITY(1,1),
    CityName VARCHAR(50) NOT NULL,
    StateId INT NOT NULL FOREIGN KEY REFERENCES State(StateId)
);


INSERT INTO State (StateName)
VALUES ('Telangana'), ('Andhra Pradesh'), ('Madhya Pradesh'), ('Maharashtra');


INSERT INTO City (CityName, StateId)
VALUES ('Hyderabad', 1), ('Warangal', 1), ('Karimnagar', 1);

INSERT INTO City (CityName, StateId)
VALUES ('Vijayawada', 2), ('Visakhapatnam', 2), ('Guntur', 2);

INSERT INTO City (CityName, StateId)
VALUES ('Bhopal', 3), ('Indore', 3), ('Jabalpur', 3);

INSERT INTO City (CityName, StateId)
VALUES ('Mumbai', 4), ('Pune', 4), ('Nagpur', 4);



select s.StateName, c.CityName from State s inner join city c on s.StateId=c.StateId