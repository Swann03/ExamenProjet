CREATE TABLE dbo.TakePart
(
    EmployeeId UNIQUEIDENTIFIER NOT NULL,
    ProjectId UNIQUEIDENTIFIER NOT NULL,
    StartDate DATETIME NOT NULL DEFAULT GETDATE(),
    EndDate DATETIME NULL,

    CONSTRAINT PK_TakePart PRIMARY KEY (EmployeeId, ProjectId),
    CONSTRAINT FK_TakePart_Employee FOREIGN KEY (EmployeeId)
        REFERENCES dbo.Employee(EmployeeId),
    CONSTRAINT FK_TakePart_Project  FOREIGN KEY (ProjectId)
        REFERENCES dbo.Project(ProjectId)
);