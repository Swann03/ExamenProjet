CREATE TABLE [dbo].[User] (
    [UserId] UNIQUEIDENTIFIER NOT NULL DEFAULT NEWID(),
    [Email] VARCHAR (320) NOT NULL,
    [Password] VARBINARY (32) NOT NULL,
    [Salt] UNIQUEIDENTIFIER NOT NULL,
    CONSTRAINT [PK_User] PRIMARY KEY ([UserId]),
    CONSTRAINT [UK_User_Email] UNIQUE ([Email]),
    CONSTRAINT [FK_User_Employee] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Employee] ([EmployeeId])
);