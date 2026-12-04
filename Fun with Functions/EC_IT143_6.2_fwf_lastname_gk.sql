USE EC_IT143_DA;
GO

DROP FUNCTION IF EXISTS dbo.fn_LastName;
GO

CREATE FUNCTION dbo.fn_LastName
(
    @ContactName VARCHAR(100)
)
RETURNS VARCHAR(100)
AS
BEGIN

    DECLARE @LastName VARCHAR(100);

    SET @LastName =
        CASE
            WHEN CHARINDEX(' ', @ContactName) > 0
                THEN RIGHT(
                        @ContactName,
                        LEN(@ContactName) - CHARINDEX(' ', @ContactName)
                     )
            ELSE @ContactName
        END;

    RETURN @LastName;

END;
GO