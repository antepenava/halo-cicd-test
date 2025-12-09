-- liquibase formatted sql
-- changeset  SqlCl:1764159485006 stripComments:false logicalFilePath:HALO-Codebase\_custom\halo_ctx_halo_entity_id_1.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\halo_ctx_halo_entity_id_1.sql:null:null:custom


alter session set current_schema = halo
/

--exec DBMS_SESSION.SET_CONTEXT ('halo_ctx', 'halo_entity_id', 1)
exec halo_ctx.SET_CONTEXT ('halo_entity_id', 1)
/

commit
/