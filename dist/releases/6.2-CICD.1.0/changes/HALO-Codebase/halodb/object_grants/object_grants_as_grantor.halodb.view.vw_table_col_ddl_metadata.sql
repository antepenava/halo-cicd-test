-- liquibase formatted sql
-- changeset HALODB:1764246600175 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_table_col_ddl_metadata.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_table_col_ddl_metadata.sql:null:5bd7cfe24288c4ad0bd8ecfd628a1c39b0d1c139:create

grant delete on halodb.vw_table_col_ddl_metadata to halo;

grant insert on halodb.vw_table_col_ddl_metadata to halo;

grant select on halodb.vw_table_col_ddl_metadata to halo with grant option;

grant select on halodb.vw_table_col_ddl_metadata to interface_datamart with grant option;

grant update on halodb.vw_table_col_ddl_metadata to halo;

