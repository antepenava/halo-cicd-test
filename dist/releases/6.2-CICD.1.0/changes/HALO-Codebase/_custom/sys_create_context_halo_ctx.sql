-- liquibase formatted sql
-- changeset  SqlCl:1764161023407 stripComments:false logicalFilePath:HALO-Codebase\_custom\sys_create_context_halo_ctx.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\sys_create_context_halo_ctx.sql:null:null:custom



alter session set current_schema = sys
/

create or replace context halo_ctx using halo.halo_ctx;
/