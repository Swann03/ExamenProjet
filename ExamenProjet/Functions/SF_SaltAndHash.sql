CREATE FUNCTION [dbo].[SF_SaltAndHash]
(
    @password NVARCHAR(64),
    @salt UNIQUEIDENTIFIER
)
RETURNS VARBINARY(32)
AS
BEGIN
    DECLARE @saltedPassword NVARCHAR(128); 
    SET @saltedPassword = CONCAT(CAST(@salt AS NVARCHAR(36)), @password);
    RETURN HASHBYTES('SHA2_256', @saltedPassword);
END