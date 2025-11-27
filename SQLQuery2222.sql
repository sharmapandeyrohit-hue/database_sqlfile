--begin grant
CREATE LOGIN rohitsharma WITH PASSWORD = 'rohit@123';
CREATE USER rohitsharma FOR LOGIN rohitsharma;

USE film;
GRANT SELECT ON MOVIE_Table TO rohitsharma;
--end grant

--begin revoke 
REVOKE SELECT ON dbo.MOVIE_Table FROM rohitsharma;
--end revoke

--permission check
SELECT 
    dp.name AS UserName,
    dp.type_desc AS UserType,
    o.name AS ObjectName,
    p.permission_name AS Permission,
    p.state_desc AS PermissionState
FROM sys.database_permissions p
JOIN sys.objects o ON p.major_id = o.object_id
JOIN sys.database_principals dp ON p.grantee_principal_id = dp.principal_id
WHERE dp.name = 'rohitsharma';
REVOKE SELECT ON dbo.MOVIE_Table FROM rohitsharma;



