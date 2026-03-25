CREATE PROCEDURE [dbo].[sp_User_Register]
    @Firstname VARCHAR(64),
    @Lastname VARCHAR(64),
    @Hiredate DATE,
    @Email VARCHAR(320),
    @PlainPassword NVARCHAR(64),
    @IsProjectManager BIT = 0    
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @NewId UNIQUEIDENTIFIER = NEWID();

    DECLARE @NewSalt UNIQUEIDENTIFIER = NEWID();

    DECLARE @HashedPassword VARBINARY(32);
    SET @HashedPassword = [dbo].[SF_SaltAndHash](@PlainPassword, @NewSalt);

    BEGIN TRANSACTION;
    BEGIN TRY

        INSERT INTO [dbo].[Employee] ([EmployeeId], [Firstname], [Lastname], [Hiredate], [IsProjectManager])
        VALUES (@NewId, @Firstname, @Lastname, @Hiredate, @IsProjectManager);

        INSERT INTO [dbo].[User] ([UserId], [Email], [Password], [Salt])
        VALUES (@NewId, @Email, @HashedPassword, @NewSalt);

        COMMIT TRANSACTION;

    END TRY
    BEGIN CATCH
       
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END