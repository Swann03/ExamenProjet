CREATE PROCEDURE [dbo].[sp_User_GetAvailable]
AS
BEGIN
    SELECT E.* FROM [dbo].[Employee] AS E
    WHERE E.EmployeeId NOT IN (
        SELECT EmployeeId 
        FROM [dbo].[TakePart] 
        WHERE EndDate IS NULL OR EndDate > GETDATE()
    );
END