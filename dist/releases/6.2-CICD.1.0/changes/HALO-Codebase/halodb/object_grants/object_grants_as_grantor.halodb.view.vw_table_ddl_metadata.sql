-- liquibase formatted sql
-- changeset HALODB:1764246600212 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_table_ddl_metadata.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_table_ddl_metadata.sql:null:aeb98d1c1e95c3c34a4fc912bbed55b0fc4b463d:create

grant delete on halodb.vw_table_ddl_metadata to halo;

grant insert on halodb.vw_table_ddl_metadata to halo;

grant select on halodb.vw_table_ddl_metadata to halo with grant option;

grant select on halodb.vw_table_ddl_metadata to interface_datamart with grant option;

grant update on halodb.vw_table_ddl_metadata to halo;

