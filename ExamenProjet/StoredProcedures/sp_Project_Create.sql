CREATE PROCEDURE [dbo].[sp_Project_Create]
    @Name VARCHAR(256),
    @Description NVARCHAR(MAX),
    @ManagerId UNIQUEIDENTIFIER
AS
BEGIN
    IF EXISTS (SELECT 1 FROM [dbo].[Employee] WHERE [EmployeeId] = @ManagerId AND [IsProjectManager] = 1)
    BEGIN
        INSERT INTO [dbo].[Project] ([Name], [Description], [ManagerId])
        VALUES (@Name, @Description, @ManagerId);
    END
    ELSE
    BEGIN
        RAISERROR('Erreur', 16, 1);
    END
END