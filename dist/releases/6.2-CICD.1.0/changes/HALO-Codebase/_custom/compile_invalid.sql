-- liquibase formatted sql
-- changeset  SqlCl:1764173160391 stripComments:false logicalFilePath:HALO-Codebase\_custom\compile_invalid.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\compile_invalid.sql:null:null:custom

EXEC DBMS_UTILITY.compile_schema(schema => 'HALODB');

EXEC DBMS_UTILITY.compile_schema(schema => 'HALO');

EXEC DBMS_UTILITY.compile_schema(schema => 'HALODB');

EXEC DBMS_UTILITY.compile_schema(schema => 'HALO');

