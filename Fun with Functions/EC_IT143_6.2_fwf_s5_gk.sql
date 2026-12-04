USE EC_IT143_DA;
GO

DROP FUNCTION IF EXISTS dbo.fn_FirstName;
GO

CREATE FUNCTION dbo.fn_FirstName
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN

    DECLARE @FirstName VARCHAR(100);

    SET @FirstName =
        CASE
            WHEN CHARINDEX(' ', @ContactName) > 0
                THEN LEFT(@ContactName, CHARINDEX(' ', @ContactName) - 1)
            ELSE @ContactName
        END;

    RETURN @FirstName;

END;
GO
