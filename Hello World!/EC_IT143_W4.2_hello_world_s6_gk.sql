TRUNCATE TABLE dbo.t_hello_world;

INSERT INTO dbo.t_hello_world
(
    greeting
)
SELECT
    greeting
FROM dbo.v_hello_world;
GO