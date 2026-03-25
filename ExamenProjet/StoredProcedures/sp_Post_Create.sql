CREATE PROCEDURE [dbo].[sp_Post_Create]
    @Subject VARCHAR(256),
    @Content NVARCHAR(MAX),
    @EmployeeId UNIQUEIDENTIFIER,
    @ProjectId UNIQUEIDENTIFIER
AS
BEGIN
    IF EXISTS (SELECT 1 FROM [dbo].[Project] WHERE [ProjectId] = @ProjectId AND [ManagerId] = @EmployeeId)
       OR EXISTS (SELECT 1 FROM [dbo].[TakePart] WHERE [ProjectId] = @ProjectId AND [EmployeeId] = @EmployeeId AND ([EndDate] IS NULL OR [EndDate] > GETDATE()))
    BEGIN
        INSERT INTO [dbo].[Post] ([Subject], [Content], [EmployeeId], [ProjectId])
        VALUES (@Subject, @Content, @EmployeeId, @ProjectId);
    END
    ELSE
    BEGIN
        RAISERROR('Erreur', 16, 1);
    END
END
