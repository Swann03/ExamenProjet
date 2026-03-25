CREATE PROCEDURE [dbo].[sp_Project_CheckMember]
    @EmployeeId UNIQUEIDENTIFIER,
    @ProjectId UNIQUEIDENTIFIER
AS
BEGIN
    IF EXISTS (SELECT 1 FROM [dbo].[Project] WHERE ProjectId = @ProjectId AND ManagerId = @EmployeeId)
       OR EXISTS (SELECT 1 FROM [dbo].[TakePart] WHERE ProjectId = @ProjectId AND EmployeeId = @EmployeeId AND (EndDate IS NULL OR EndDate > GETDATE()))
    BEGIN
        SELECT 1 AS IsMember; 
    END
    ELSE
    BEGIN
        SELECT 0 AS IsMember;
    END
END