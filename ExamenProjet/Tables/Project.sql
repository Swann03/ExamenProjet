CREATE TABLE dbo.Project
(
    ProjectId  UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID(),
    [Name]  VARCHAR(256) NOT NULL,
    [Description] NVARCHAR(MAX) NOT NULL,
    CreationDate DATETIME NOT NULL DEFAULT GETDATE(),
    [ManagerId] UNIQUEIDENTIFIER NOT NULL,
    CONSTRAINT PK_Project PRIMARY KEY (ProjectId),
    CONSTRAINT [FK_Project_Manager] FOREIGN KEY ([ManagerId]) REFERENCES [dbo].[Employee] ([EmployeeId])

);