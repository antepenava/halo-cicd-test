-- liquibase formatted sql
-- changeset  SqlCl:1764175527158 stripComments:false logicalFilePath:HALO-Codebase\_custom\CONFIG_LOAD_DO_ALL_execution.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\CONFIG_LOAD_DO_ALL_execution.sql:null:null:custom

alter session set current_schema = halodb;

EXEC DBMS_SESSION.RESET_PACKAGE;

BEGIN
	CONFIG_LOAD.DO_ALL;
END;
