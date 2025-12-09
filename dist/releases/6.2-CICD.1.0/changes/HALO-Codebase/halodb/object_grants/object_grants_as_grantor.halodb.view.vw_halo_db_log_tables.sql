-- liquibase formatted sql
-- changeset HALODB:1764329317908 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_halo_db_log_tables.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_halo_db_log_tables.sql:null:a986517ae5dc5cb66296282e40f43b5e1d7b8162:create

grant select on halodb.vw_halo_db_log_tables to halo;

grant select on halodb.vw_halo_db_log_tables to interface_datamart;

