-- liquibase formatted sql
-- changeset  SqlCl:1764160596051 stripComments:false logicalFilePath:HALO-Codebase\_custom\sys_grant_dbms_session_to_halo.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\sys_grant_dbms_session_to_halo.sql:null:null:custom

alter session set current_schema = sys
/

GRANT EXECUTE ON "SYS"."DBMS_SESSION" TO "HALO"
/