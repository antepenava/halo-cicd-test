-- liquibase formatted sql
-- changeset HALODB:1764246585463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_halo_db_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_halo_db_log.sql:null:dcdc06d12d9193997bf1fdd76df3cf49ee5b1932:create

grant delete on halodb.vw_halo_db_log to interface_datamart with grant option;

grant insert on halodb.vw_halo_db_log to halo;

grant insert on halodb.vw_halo_db_log to interface_datamart with grant option;

grant select on halodb.vw_halo_db_log to halo;

grant select on halodb.vw_halo_db_log to interface_datamart with grant option;

grant update on halodb.vw_halo_db_log to interface_datamart with grant option;

