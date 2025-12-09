-- liquibase formatted sql
-- changeset HALODB:1764246579191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_e2br3_icsr_json_import_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_e2br3_icsr_json_import_log.sql:null:5a314c2ce50f4b04eff5081daaf31b331121d655:create

grant delete on halodb.vw_gom_e2br3_icsr_json_import_log to halo;

grant insert on halodb.vw_gom_e2br3_icsr_json_import_log to halo;

grant select on halodb.vw_gom_e2br3_icsr_json_import_log to halo with grant option;

grant select on halodb.vw_gom_e2br3_icsr_json_import_log to interface_datamart with grant option;

grant update on halodb.vw_gom_e2br3_icsr_json_import_log to halo;

