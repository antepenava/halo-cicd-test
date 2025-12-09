-- liquibase formatted sql
-- changeset HALODB:1764329317954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_halodb_db_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_halodb_db_log.sql:null:65d582eb50d59ade90ab3dea64ba69b7dbddc3b0:create

grant delete on halodb.vw_halodb_db_log to interface_datamart with grant option;

grant insert on halodb.vw_halodb_db_log to halo;

grant insert on halodb.vw_halodb_db_log to interface_datamart with grant option;

grant select on halodb.vw_halodb_db_log to halo;

grant select on halodb.vw_halodb_db_log to interface_datamart with grant option;

grant update on halodb.vw_halodb_db_log to interface_datamart with grant option;

