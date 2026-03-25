CREATE PROCEDURE [dbo].[sp_Employee_IsManager]
    @EmployeeId UNIQUEIDENTIFIER
AS
BEGIN
    SELECT [IsProjectManager] 
    FROM [dbo].[Employee] 
    WHERE [EmployeeId] = @EmployeeId;
END